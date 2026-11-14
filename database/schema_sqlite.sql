-- National Print Solution database schema for SQLite (zero-setup default).
-- Same tables, columns and seed data as national_print_solution.sql (MySQL).
-- It is applied automatically the first time the app runs (see api/_bootstrap.php).

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  email TEXT NOT NULL UNIQUE,
  password_hash TEXT NOT NULL,
  name TEXT NULL,
  role TEXT NOT NULL DEFAULT 'customer' CHECK (role IN ('admin','staff','customer')),
  is_active INTEGER NOT NULL DEFAULT 1,
  last_login_at TEXT NULL,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS auth_sessions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  token_hash TEXT NOT NULL UNIQUE,
  ip TEXT NULL,
  user_agent TEXT NULL,
  expires_at TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  revoked_at TEXT NULL
);
CREATE INDEX IF NOT EXISTS idx_sessions_user_id ON auth_sessions (user_id);

CREATE TABLE IF NOT EXISTS clients (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL UNIQUE,
  website TEXT NULL,
  logo_url TEXT NULL,
  sort_order INTEGER NOT NULL DEFAULT 0,
  is_active INTEGER NOT NULL DEFAULT 1,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS faqs (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  question TEXT NOT NULL,
  answer TEXT NOT NULL,
  sort_order INTEGER NOT NULL DEFAULT 0,
  is_active INTEGER NOT NULL DEFAULT 1,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS product_categories (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL UNIQUE,
  description TEXT NULL,
  image_url TEXT NULL,
  sort_order INTEGER NOT NULL DEFAULT 0,
  is_active INTEGER NOT NULL DEFAULT 1,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS product_items (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  category_id INTEGER NOT NULL REFERENCES product_categories(id) ON DELETE RESTRICT,
  name TEXT NOT NULL,
  description TEXT NULL,
  image_url TEXT NULL,
  sku TEXT NULL UNIQUE,
  is_active INTEGER NOT NULL DEFAULT 1,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_product_items_category ON product_items (category_id, is_active);

CREATE TABLE IF NOT EXISTS enquiries (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  source TEXT NOT NULL DEFAULT 'contact_form' CHECK (source IN ('contact_form','whatsapp','other')),
  name TEXT NOT NULL,
  email TEXT NOT NULL,
  phone TEXT NULL,
  message TEXT NULL,
  page TEXT NULL,
  ip TEXT NULL,
  user_agent TEXT NULL,
  status TEXT NOT NULL DEFAULT 'new' CHECK (status IN ('new','in_progress','closed','spam')),
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_enquiries_status_created ON enquiries (status, created_at);

CREATE TABLE IF NOT EXISTS orders (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  customer_id INTEGER NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
  order_no TEXT NOT NULL UNIQUE,
  status TEXT NOT NULL DEFAULT 'new' CHECK (status IN ('new','processing','printing','ready','dispatched','delivered','cancelled')),
  notes TEXT NULL,
  subtotal_amount NUMERIC NOT NULL DEFAULT 0,
  tax_amount NUMERIC NOT NULL DEFAULT 0,
  total_amount NUMERIC NOT NULL DEFAULT 0,
  currency TEXT NOT NULL DEFAULT 'INR',
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_orders_customer ON orders (customer_id, created_at);
CREATE INDEX IF NOT EXISTS idx_orders_status ON orders (status, updated_at);

-- MySQL does "ON UPDATE CURRENT_TIMESTAMP"; SQLite needs a trigger for that.
CREATE TRIGGER IF NOT EXISTS trg_orders_updated_at
AFTER UPDATE ON orders
FOR EACH ROW WHEN NEW.updated_at = OLD.updated_at
BEGIN
  UPDATE orders SET updated_at = CURRENT_TIMESTAMP WHERE id = NEW.id;
END;

CREATE TABLE IF NOT EXISTS order_items (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  order_id INTEGER NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
  product_name TEXT NOT NULL,
  sku TEXT NULL,
  quantity INTEGER NOT NULL DEFAULT 1,
  unit_price NUMERIC NOT NULL DEFAULT 0,
  line_total NUMERIC NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_order_items_order ON order_items (order_id);

CREATE TABLE IF NOT EXISTS order_status_history (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  order_id INTEGER NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
  old_status TEXT NULL,
  new_status TEXT NOT NULL,
  changed_by INTEGER NULL REFERENCES users(id) ON DELETE SET NULL,
  note TEXT NULL,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_status_history_order ON order_status_history (order_id, created_at);

CREATE TABLE IF NOT EXISTS payments (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  order_id INTEGER NULL REFERENCES orders(id) ON DELETE SET NULL,
  customer_id INTEGER NULL REFERENCES users(id) ON DELETE SET NULL,
  amount NUMERIC NOT NULL,
  currency TEXT NOT NULL DEFAULT 'INR',
  method TEXT NOT NULL DEFAULT 'cash' CHECK (method IN ('cash','upi','bank_transfer','cheque','other')),
  reference TEXT NULL,
  note TEXT NULL,
  received_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_payments_received ON payments (received_at);
CREATE INDEX IF NOT EXISTS idx_payments_order ON payments (order_id);
CREATE INDEX IF NOT EXISTS idx_payments_customer ON payments (customer_id);

-- =========================
-- SEED DATA (matches your current HTML)
-- =========================
INSERT OR IGNORE INTO clients (name, sort_order, is_active) VALUES
('Agro One', 10, 1),
('Farmline', 20, 1),
('SpiceCo', 30, 1),
('NutriPack', 40, 1),
('GreenHarvest', 50, 1),
('SnackWorks', 60, 1),
('PureGrain', 70, 1),
('FreshMart', 80, 1),
('Urban Basket', 90, 1),
('Harvest Plus', 100, 1),
('Fresh Valley Foods', 110, 1),
('NatureNest Retail', 120, 1),
('Prime Agro Inputs', 130, 1),
('Golden Crop Care', 140, 1),
('PackRight Industries', 150, 1),
('Daily Needs Mart', 160, 1),
('Royal Spice House', 170, 1),
('SuperSave Wholesale', 180, 1);

INSERT OR IGNORE INTO faqs (question, answer, sort_order, is_active) VALUES
('What is the minimum order quantity?', 'Thanks to cylinder-free digital printing, we can support smaller MOQs than conventional gravure setups. Exact minimums depend on size, material, and finishing — share your brief and we will confirm feasibility.', 10, 1),
('Which file formats do you accept?', 'We prefer vector artwork (AI, PDF, EPS) with outlined fonts and embedded images at print resolution. Our pre-press team can guide you to a print-ready file if your design needs minor adjustments.', 20, 1),
('How long does delivery take?', 'Typical production and dispatch fall in the range of roughly twenty to twenty-five working days after artwork approval, depending on quantity and complexity. Rush options may be available — ask when you place your enquiry.', 30, 1),
('Why choose National Print Solution?', 'You avoid heavy cylinder costs, gain flexibility on quantities, and receive crisp digital output with vibrant colour. We combine technical know-how with responsive service — from agriculture inputs to FMCG launches.', 40, 1);

INSERT OR IGNORE INTO product_categories (name, description, image_url, sort_order, is_active) VALUES
('Pouch Printing', 'Pillow, stand-up, zipper, window, and gusset formats — ideal for food, snacks, spices, and dry goods with shelf-ready appeal.', 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?auto=format&fit=crop&w=800&q=80', 10, 1),
('Mono Carton Boxes', 'Structural cartons with sharp folds and accurate registration — built for retail shelves, e-commerce, and bulk distribution.', 'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?auto=format&fit=crop&w=800&q=80', 20, 1),
('Stickers & Labels', 'Roll labels and sheet stickers with durable adhesives — perfect for bottles, jars, outer cartons, and promotional packs.', 'https://images.unsplash.com/photo-1560472354-b33ff0c44a43?auto=format&fit=crop&w=800&q=80', 30, 1),
('HDPE Non-Woven Bags', 'Lightweight, reusable carry bags with bold branding — suited for retail, exhibitions, and everyday promotions.', 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?auto=format&fit=crop&w=800&q=80', 40, 1),
('BOPP Woven Bags', 'High-strength woven sacks with laminated BOPP graphics — trusted for grains, fertilisers, seeds, and industrial goods.', 'https://images.unsplash.com/photo-1625246333195-78d9c38ad449?auto=format&fit=crop&w=800&q=80', 50, 1);

-- Sample purchase/payment records (10 entries)
INSERT INTO payments (order_id, customer_id, amount, currency, method, reference, note, received_at)
SELECT NULL, NULL, 18500.00, 'INR', 'upi', 'NPS-PAY-001', 'Advance payment for pouch printing', '2026-01-05 10:15:00'
WHERE NOT EXISTS (SELECT 1 FROM payments WHERE reference = 'NPS-PAY-001');
INSERT INTO payments (order_id, customer_id, amount, currency, method, reference, note, received_at)
SELECT NULL, NULL, 27600.00, 'INR', 'bank_transfer', 'NPS-PAY-002', 'Mono carton order payment', '2026-01-12 15:35:00'
WHERE NOT EXISTS (SELECT 1 FROM payments WHERE reference = 'NPS-PAY-002');
INSERT INTO payments (order_id, customer_id, amount, currency, method, reference, note, received_at)
SELECT NULL, NULL, 9400.00, 'INR', 'cash', 'NPS-PAY-003', 'Label printing batch payment', '2026-01-19 12:05:00'
WHERE NOT EXISTS (SELECT 1 FROM payments WHERE reference = 'NPS-PAY-003');
INSERT INTO payments (order_id, customer_id, amount, currency, method, reference, note, received_at)
SELECT NULL, NULL, 22100.00, 'INR', 'upi', 'NPS-PAY-004', 'HDPE bag order payment', '2026-01-26 16:20:00'
WHERE NOT EXISTS (SELECT 1 FROM payments WHERE reference = 'NPS-PAY-004');
INSERT INTO payments (order_id, customer_id, amount, currency, method, reference, note, received_at)
SELECT NULL, NULL, 32750.00, 'INR', 'bank_transfer', 'NPS-PAY-005', 'BOPP woven bag full payment', '2026-02-03 11:40:00'
WHERE NOT EXISTS (SELECT 1 FROM payments WHERE reference = 'NPS-PAY-005');
INSERT INTO payments (order_id, customer_id, amount, currency, method, reference, note, received_at)
SELECT NULL, NULL, 11800.00, 'INR', 'upi', 'NPS-PAY-006', 'Repeat label purchase', '2026-02-08 14:25:00'
WHERE NOT EXISTS (SELECT 1 FROM payments WHERE reference = 'NPS-PAY-006');
INSERT INTO payments (order_id, customer_id, amount, currency, method, reference, note, received_at)
SELECT NULL, NULL, 40900.00, 'INR', 'bank_transfer', 'NPS-PAY-007', 'Bulk pouch printing purchase', '2026-02-14 09:55:00'
WHERE NOT EXISTS (SELECT 1 FROM payments WHERE reference = 'NPS-PAY-007');
INSERT INTO payments (order_id, customer_id, amount, currency, method, reference, note, received_at)
SELECT NULL, NULL, 7600.00, 'INR', 'cash', 'NPS-PAY-008', 'Sticker and sample print purchase', '2026-02-21 13:10:00'
WHERE NOT EXISTS (SELECT 1 FROM payments WHERE reference = 'NPS-PAY-008');
INSERT INTO payments (order_id, customer_id, amount, currency, method, reference, note, received_at)
SELECT NULL, NULL, 15450.00, 'INR', 'upi', 'NPS-PAY-009', 'Carton reorder payment', '2026-03-02 17:00:00'
WHERE NOT EXISTS (SELECT 1 FROM payments WHERE reference = 'NPS-PAY-009');
INSERT INTO payments (order_id, customer_id, amount, currency, method, reference, note, received_at)
SELECT NULL, NULL, 28900.00, 'INR', 'bank_transfer', 'NPS-PAY-010', 'Festival season packaging purchase', '2026-03-10 10:45:00'
WHERE NOT EXISTS (SELECT 1 FROM payments WHERE reference = 'NPS-PAY-010');

