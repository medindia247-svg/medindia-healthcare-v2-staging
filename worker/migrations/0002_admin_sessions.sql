CREATE TABLE IF NOT EXISTS admin_sessions (
  token_hash TEXT PRIMARY KEY,
  admin_email TEXT NOT NULL,
  expires_at TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_sessions_expiry ON admin_sessions(expires_at);
INSERT OR IGNORE INTO site_settings(setting_key,setting_value) VALUES
 ('site_name','Medindia Healthcare'),('phone','8100620066'),('email','medindia247@gmail.com'),
 ('order_mode','enquiry_only'),('whatsapp_enabled','1'),('contact_form_enabled','1'),
 ('online_ordering_enabled','0'),('site_description','Medindia Healthcare product catalogue and enquiries');
