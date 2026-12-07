PRAGMA foreign_keys = ON;
CREATE TABLE IF NOT EXISTS categories (
 id TEXT PRIMARY KEY, name TEXT NOT NULL, slug TEXT NOT NULL UNIQUE,
 parent_id TEXT REFERENCES categories(id) ON DELETE SET NULL,
 description TEXT DEFAULT '', sort_order INTEGER DEFAULT 0, is_active INTEGER DEFAULT 1,
 created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP, updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS products (
 id TEXT PRIMARY KEY, name TEXT NOT NULL, slug TEXT NOT NULL UNIQUE,
 generic_name TEXT DEFAULT '', brand TEXT DEFAULT '', manufacturer TEXT DEFAULT '',
 category_id TEXT REFERENCES categories(id) ON DELETE SET NULL,
 description TEXT DEFAULT '', composition TEXT DEFAULT '', dosage_form TEXT DEFAULT '', pack_size TEXT DEFAULT '',
 mrp REAL, selling_price REAL, image_key TEXT DEFAULT '', image_alt TEXT DEFAULT '',
 prescription_required INTEGER DEFAULT 0, is_available INTEGER DEFAULT 1, is_featured INTEGER DEFAULT 0,
 seo_title TEXT DEFAULT '', meta_description TEXT DEFAULT '', focus_keyword TEXT DEFAULT '',
 canonical_url TEXT DEFAULT '', faq_json TEXT DEFAULT '[]', status TEXT NOT NULL DEFAULT 'draft',
 created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP, updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_products_status ON products(status);
CREATE INDEX IF NOT EXISTS idx_products_category ON products(category_id);
CREATE INDEX IF NOT EXISTS idx_products_name ON products(name);
CREATE TABLE IF NOT EXISTS enquiries (
 id TEXT PRIMARY KEY, customer_name TEXT DEFAULT '', phone TEXT NOT NULL, email TEXT DEFAULT '',
 message TEXT DEFAULT '', items_json TEXT DEFAULT '[]', status TEXT DEFAULT 'new',
 created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS orders (
 id TEXT PRIMARY KEY, customer_name TEXT NOT NULL, phone TEXT NOT NULL, email TEXT DEFAULT '',
 items_json TEXT NOT NULL DEFAULT '[]', subtotal REAL DEFAULT 0, status TEXT DEFAULT 'pending',
 payment_status TEXT DEFAULT 'unpaid', created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS site_settings (
 setting_key TEXT PRIMARY KEY, setting_value TEXT NOT NULL DEFAULT '', updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS ai_providers (
 provider_id TEXT PRIMARY KEY, display_name TEXT NOT NULL, enabled INTEGER DEFAULT 0,
 model_name TEXT DEFAULT '', secret_binding_name TEXT DEFAULT '', is_default INTEGER DEFAULT 0,
 updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS admin_users (
 id TEXT PRIMARY KEY, email TEXT NOT NULL UNIQUE, display_name TEXT NOT NULL,
 role TEXT NOT NULL DEFAULT 'employee', is_active INTEGER DEFAULT 1,
 created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS activity_log (
 id TEXT PRIMARY KEY, actor_email TEXT DEFAULT '', action TEXT NOT NULL,
 entity_type TEXT DEFAULT '', entity_id TEXT DEFAULT '', details_json TEXT DEFAULT '{}',
 created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
