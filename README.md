# National Print Solution

[![CI](../../actions/workflows/ci.yml/badge.svg)](../../actions/workflows/ci.yml)

Website and order system for a digital packaging-print business (pouches, mono cartons, labels, HDPE and BOPP bags).

**Public site:** Home, About, Products, Clients, FAQ, Contact (enquiry form), English / Hindi / Gujarati switcher.
**Customers:** create an account, place print orders, track order status.
**Admin panel (`/admin/`):** dashboard, orders (status workflow: new, processing, printing, ready, dispatched, delivered, cancelled), payments, enquiries, clients, categories, products.

Built with plain **PHP** (no framework) + **SQLite** (default, zero setup) or **MySQL / MariaDB** (optional).

---

## Quick start (about 30 seconds)

You need **PHP 8.1 or newer** with the `pdo_sqlite` extension (included in almost every PHP install). Nothing else, no database server and no `composer install`.

```bash
git clone <your-repo-url>
cd <repo-folder>
php -S localhost:8000 router.php
```

Open <http://localhost:8000>.

The first time a page needs the database (for example Products, or a login) the app creates `data/national_print_solution.sqlite`, loads the sample products, clients and FAQs, and creates the admin account.

| | |
|---|---|
| Admin panel | <http://localhost:8000/admin/> |
| Admin email | `admin@nationalprintsolution.local` |
| Admin password | `Admin@12345` |

> **Change the admin password before putting this on the internet**, or set your own with the
> `NPS_ADMIN_EMAIL` / `NPS_ADMIN_PASSWORD` environment variables *before the first run*.
> Also delete `quick_setup.php` and `admin/setup.php` on a public server (they display the admin login).

Reset everything: stop the server and delete `data/national_print_solution.sqlite`.

---

## Running it "on GitHub"

GitHub itself only hosts static files (GitHub Pages cannot run PHP). You have two good options:

### 1. GitHub Codespaces (live site in your browser)
1. Push this project to a GitHub repository.
2. Click **Code**, then **Codespaces**, then **Create codespace on main**.
3. The included `.devcontainer` installs PHP and starts the server automatically. A browser tab opens on port 8000 with the site.
   If it doesn't, run `php -S 0.0.0.0:8000 router.php` in the terminal and open the forwarded port.

### 2. GitHub Actions (automatic tests on every push)
`.github/workflows/ci.yml` checks the syntax of every PHP file and runs `tests/smoke_test.sh` on PHP 8.1 and 8.3. Open the **Actions** tab to see it. The green badge at the top of this README shows the result.

For permanent public hosting use any PHP host (shared hosting, a VPS, Render, Railway, etc.).

---

## Run the tests yourself

```bash
bash tests/smoke_test.sh
```

It starts the site with a temporary database and checks 46 things: every public page, products/clients/FAQs loading from the database, sign-up, duplicate email and wrong-password handling, login, placing an order, the contact form, the admin pages, order status changes, recording payments, that customers cannot open admin pages, that private files (database, config, SQL) cannot be downloaded, and logout.
Requires `php` and `curl`.

---

## Using MySQL / MariaDB instead (XAMPP)

1. Start Apache and MySQL in XAMPP and copy this folder to `htdocs/national-print-solution`.
2. In `config/database.php` change `'driver'` to `'mysql'` (and the host, user and password if yours differ), **or** set `NPS_DB_DRIVER=mysql` as an environment variable.
3. Open `http://localhost/national-print-solution/admin/setup.php` once. It imports `database/national_print_solution.sql` and creates the admin account.

Apache is protected by the `.htaccess` files (database, config and SQL files are not downloadable).

> The MySQL mode keeps the project's original queries, but the automated tests run against SQLite only.

---

## Project layout

```
index.php, about.php, products.php, clients.php, faq.php, contact.php   public pages
login.php, register.php, account.php, order_new.php, logout.php         customer area
admin/                  admin panel (orders, payments, enquiries, clients, categories, products)
api/                    JSON endpoints used by the pages (auth, orders, contact, admin)
api/_bootstrap.php      database connection + sessions (SQLite auto-setup lives here)
config/database.php     database settings (SQLite by default, MySQL optional)
database/               schema_sqlite.sql (default) and national_print_solution.sql (MySQL)
assets/                 CSS, JavaScript, logos
router.php              router for `php -S`, blocks private files
data/                   SQLite database is created here (git-ignored)
tests/smoke_test.sh     end-to-end test
.github/, .devcontainer/  GitHub Actions and Codespaces setup
legacy/                 old, unused files kept for reference (see below)
```

### `legacy/`
Your original zip also contained a small Flask prototype (`app.py`, `detail/`), an older copy of the SQL file and an `eliteprint.db` file. The Flask prototype looks for HTML templates that do not exist in the project (the real site is the PHP one above), so it cannot serve the site. It is kept in `legacy/` and is not used. The stray `eliteprint.db` was removed.

## Environment variables (all optional)

| Variable | Default | Meaning |
|---|---|---|
| `NPS_DB_DRIVER` | `sqlite` | `sqlite` or `mysql` |
| `NPS_SQLITE_PATH` | `data/national_print_solution.sqlite` | where the SQLite file lives |
| `NPS_DB_HOST` / `NPS_DB_PORT` / `NPS_DB_NAME` / `NPS_DB_USER` / `NPS_DB_PASS` | `127.0.0.1` / `3306` / `national_print_solution` / `root` / empty | MySQL connection |
| `NPS_ADMIN_EMAIL` / `NPS_ADMIN_PASSWORD` | `admin@nationalprintsolution.local` / `Admin@12345` | first-run admin account |
