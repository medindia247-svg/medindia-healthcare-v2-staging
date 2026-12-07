MEDINDIA HEALTHCARE 2.0 — STAGING DEPLOYMENT
=============================================

IMPORTANT
---------
This is a fresh staging build. It does not connect to your old Google Sheet.
It starts with an empty product catalogue. Do not replace your existing live website
until staging has been tested.

WHAT IS INCLUDED
----------------
- Public responsive website in /public
- Admin panel at /admin/
- Cloudflare Pages Functions API in /functions
- D1 database schema in /migrations
- Enquiry-only default mode
- Product and category management
- Customer enquiry storage
- Website contact settings
- AI provider settings UI (AI generation workflow is not yet implemented)
- JSON database backup and restore (media files are not included)
- No demo products and no Google Sheets connection

DEPLOYMENT: CLOUDFLARE PAGES WITH GITHUB
----------------------------------------
1. In Cloudflare Dashboard, open Workers & Pages.
2. Create application > Pages > Connect to Git (Cloudflare may label this "From Git repository").
3. Select your repository: medindia247-svg/medindia-healthcare-v2-staging
4. Project name: medindia-healthcare-v2-staging
5. Production branch: main (or the branch you uploaded).
6. Framework preset: None.
7. Build command: leave blank.
8. Build output directory: public
9. Root directory: / (repository root).
10. Deploy. This creates the static site and Pages Functions, but API will not work until D1 is attached.

D1 DATABASE
-----------
1. Cloudflare Dashboard > Storage & databases > D1 SQL Database.
2. Create database named: medindia-healthcare-staging
3. Open the database and run the SQL in migrations/0001_initial.sql.
4. Open your Pages project > Settings > Functions > D1 database bindings.
5. Add binding:
   Variable name: DB
   D1 database: medindia-healthcare-staging
6. Save and trigger a new deployment.
7. Also update wrangler.toml database_id with the D1 database ID if using Wrangler CLI later.
   For dashboard Git integration, the Pages dashboard binding is the key requirement.

OWNER SETUP SECRET
------------------
1. Cloudflare Pages project > Settings > Variables and Secrets.
2. Add secret named ADMIN_SETUP_KEY with a long random value you create.
3. Add secret named AI_ENCRYPTION_KEY only if you want to save an AI API key.
   It must be a base64-encoded 32-byte key. Do not use your normal password.
4. Save and redeploy.
5. Open https://YOUR-STAGING.pages.dev/admin/
6. The admin page will detect that no owner exists and display a first-time owner setup form. Enter the setup key, owner email and a strong password. The setup key is used only once; after the owner account exists, setup is blocked.

SECURITY / CURRENT LIMITATIONS
------------------------------
- This is a staging foundation, not a finished production CMS.
- Admin API uses bearer-token sessions stored in D1; do not deploy publicly until HTTPS is active (Cloudflare Pages provides HTTPS).
- Employee account creation/permissions are not implemented yet; current user model is owner-capable only.
- AI provider settings can be saved encrypted, but product SEO generation and provider switching execution are not implemented yet.
- R2 media uploads and automatic image conversion are not implemented yet.
- Backup endpoint exports database tables; it excludes R2/media and user credentials are included in the backup. Store backup files securely.
- Email sending, Cloudflare Email Routing setup, online checkout, payment processing, blog editor, advanced SEO/sitemap generation, and scheduled backups are not implemented yet.
- Product image field currently accepts an image URL. Use compressed WebP images hosted on a trusted HTTPS image host until upload support is built.
- Do not add prescription-only product marketing claims or unverified clinical information.
- Change all default settings and use strong unique passwords before any public launch.

SUPPORT WORKFLOW
----------------
Deploy to a separate staging project first. Test public pages, then database bindings,
then admin functions. Keep the current production website unchanged until all required
features are implemented, security reviewed and tested.
