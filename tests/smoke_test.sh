#!/usr/bin/env bash
# End-to-end smoke test: starts the site with a throw-away SQLite database and
# walks through public pages, sign-up, login, orders, the admin area and the
# security blocks.   Usage:  bash tests/smoke_test.sh
set -u
cd "$(dirname "$0")/.."

PORT="${PORT:-8765}"
BASE="http://127.0.0.1:${PORT}"
TMP="$(mktemp -d)"
export NPS_SQLITE_PATH="$TMP/test.sqlite"
export NPS_DB_DRIVER=sqlite
ADMIN_EMAIL="admin@nationalprintsolution.local"
ADMIN_PASS="Admin@12345"
CUSTOMER_EMAIL="smoke$RANDOM@example.com"

php -S "127.0.0.1:${PORT}" router.php >"$TMP/server.log" 2>&1 &
SERVER_PID=$!
cleanup() { kill "$SERVER_PID" 2>/dev/null; rm -rf "$TMP"; }
trap cleanup EXIT
for _ in $(seq 1 50); do curl -s -o /dev/null "$BASE/" && break; sleep 0.1; done

PASS=0; FAIL=0
ok()   { PASS=$((PASS+1)); printf '  PASS  %s\n' "$1"; }
bad()  { FAIL=$((FAIL+1)); printf '  FAIL  %s\n' "$1"; }
status() { curl -s -o /dev/null -w '%{http_code}' "$@"; }
expect_status() { local want="$1" name="$2"; shift 2; local got; got="$(status "$@")"; [ "$got" = "$want" ] && ok "$name ($got)" || bad "$name (wanted $want, got $got)"; }
expect_body()   { local needle="$1" name="$2"; shift 2; curl -s "$@" | grep -q -- "$needle" && ok "$name" || bad "$name (missing '$needle')"; }
json_post() { curl -s -X POST -H 'Content-Type: application/json' "${@:2}" -d "$1"; }

echo "== Public pages"
for p in index about products clients faq contact login register; do
  expect_status 200 "GET /$p.php" "$BASE/$p.php"
done
expect_body "Pouch Printing" "products come from the database" "$BASE/products.php"
expect_body "Agro One" "clients come from the database" "$BASE/clients.php"
expect_body "minimum order" "FAQs come from the database" "$BASE/faq.php"

echo "== Private files are blocked"
expect_status 403 "database file"   "$BASE/data/test.sqlite"
expect_status 403 "config folder"   "$BASE/config/database.php"
expect_status 403 "SQL schema"      "$BASE/database/schema_sqlite.sql"
expect_status 403 "legacy code"     "$BASE/legacy/flask_prototype/app.py"
expect_status 302 "account page redirects when signed out" "$BASE/account.php"
expect_status 401 "API rejects anonymous order list" "$BASE/api/orders/list.php"

echo "== Customer: register, login, order"
r="$(json_post "{\"name\":\"Smoke Tester\",\"email\":\"$CUSTOMER_EMAIL\",\"password\":\"Passw0rd!123\"}" "$BASE/api/auth/register.php")"
echo "$r" | grep -q '"ok":true' && ok "register" || bad "register: $r"
r="$(json_post "{\"name\":\"Dup\",\"email\":\"$CUSTOMER_EMAIL\",\"password\":\"Passw0rd!123\"}" "$BASE/api/auth/register.php")"
echo "$r" | grep -q 'already registered' && ok "duplicate email rejected" || bad "duplicate email: $r"
expect_status 401 "wrong password rejected" -X POST -H 'Content-Type: application/json' -d "{\"email\":\"$CUSTOMER_EMAIL\",\"password\":\"wrong-password\"}" "$BASE/api/auth/login.php"
CJ="$TMP/customer.jar"
r="$(json_post "{\"email\":\"$CUSTOMER_EMAIL\",\"password\":\"Passw0rd!123\"}" "$BASE/api/auth/login.php" -c "$CJ")"
echo "$r" | grep -q '"role":"customer"' && ok "customer login" || bad "customer login: $r"
expect_status 200 "account page when signed in" -b "$CJ" "$BASE/account.php"
expect_status 200 "new order page when signed in" -b "$CJ" "$BASE/order_new.php"
r="$(json_post '{"items":[{"product_name":"Stand-up pouch 250g","sku":"POUCH-250","quantity":500,"unit_price":6.5}],"notes":"smoke test"}' "$BASE/api/orders/create.php" -b "$CJ")"
echo "$r" | grep -q '"order_no"' && ok "create order" || bad "create order: $r"
ORDER_ID="$(echo "$r" | sed -n 's/.*"id":\([0-9]*\).*/\1/p')"
expect_body "\"total_amount\":3250" "order listed via API (total 500 x 6.5)" -b "$CJ" "$BASE/api/orders/list.php"
expect_body "EP2" "order visible on account page" -b "$CJ" "$BASE/account.php"
expect_status 403 "customer blocked from admin" -b "$CJ" "$BASE/admin/index.php"
expect_status 403 "customer blocked from admin API" -b "$CJ" "$BASE/api/admin/orders/list.php"

echo "== Contact form"
r="$(json_post '{"name":"Visitor","email":"visitor@example.com","phone":"9999999999","message":"Need a quote for 5000 pouches","page":"contact.php"}' "$BASE/api/contact/create.php")"
echo "$r" | grep -q '"ok":true' && ok "contact enquiry saved" || bad "contact enquiry: $r"

echo "== Admin"
AJ="$TMP/admin.jar"
r="$(json_post "{\"email\":\"$ADMIN_EMAIL\",\"password\":\"$ADMIN_PASS\"}" "$BASE/api/auth/login.php" -c "$AJ")"
echo "$r" | grep -q '"role":"admin"' && ok "admin login (auto-created account)" || bad "admin login: $r"
for p in index.php orders.php payments.php products.php categories.php clients.php enquiries.php; do
  expect_status 200 "admin/$p" -b "$AJ" "$BASE/admin/$p"
done
expect_body "Need a quote" "enquiry visible in admin" -b "$AJ" "$BASE/admin/enquiries.php"
expect_body "$CUSTOMER_EMAIL" "order visible in admin API" -b "$AJ" "$BASE/api/admin/orders/list.php"
r="$(json_post "{\"order_id\":$ORDER_ID,\"status\":\"printing\",\"note\":\"started\"}" "$BASE/api/admin/orders/update_status.php" -b "$AJ")"
echo "$r" | grep -q '"ok":true' && ok "admin API: update order status" || bad "update status: $r"
expect_status 302 "admin form: update order status" -b "$AJ" -X POST -d "id=$ORDER_ID&status=ready&note=done" "$BASE/admin/orders.php"
expect_body "ready" "status change shown in admin" -b "$AJ" "$BASE/admin/orders.php"
r="$(json_post "{\"order_id\":$ORDER_ID,\"amount\":1500,\"method\":\"upi\",\"reference\":\"SMOKE-1\",\"note\":\"advance\"}" "$BASE/api/admin/payments/create.php" -b "$AJ")"
echo "$r" | grep -q '"ok":true' && ok "admin API: record payment" || bad "record payment: $r"
expect_body "SMOKE-1" "payment shown in admin" -b "$AJ" "$BASE/admin/payments.php"

echo "== Logout"
expect_status 302 "customer logout" -b "$CJ" -c "$CJ" -X POST "$BASE/logout.php"
expect_status 302 "session no longer valid after logout" -b "$CJ" "$BASE/account.php"

echo
echo "Result: $PASS passed, $FAIL failed"
if [ "$FAIL" -ne 0 ]; then echo "--- server log ---"; tail -20 "$TMP/server.log"; exit 1; fi
