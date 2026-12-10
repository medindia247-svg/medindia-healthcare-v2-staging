MEDINDIA HEALTHCARE — READY-TO-UPLOAD STAGING BUILD

IMPORTANT
- This is a single Cloudflare Pages project using Pages Functions and the existing D1 database.
- It does NOT require a separate Worker project, Node.js, npm, R2, or Google Sheets.
- It is configured for the existing Pages project: medindia-healthcare-v2-staging.
- It is configured for the existing D1 database: medindia-healthcare-staging.
- Do not run database migrations from this package. The required schema is already present in the staging D1 database.
- Do not delete the old Worker named medindia-healthcare or the existing Pages project.

CONTENTS
- public/: website and admin interface
- functions/api/[[path]].js: same-origin API for website, admin login and catalogue
- wrangler.toml: Pages output directory and existing D1 binding
- docs/: deployment and verification notes

ADMIN LOGIN
1. First visit /admin/ on the staging website.
2. If no owner account exists, the page shows a one-time Create Owner Account screen.
3. Enter the existing ADMIN_SETUP_KEY secret value in the setup key field. Do not share it with anyone.
4. Create an admin email and password (minimum 12 characters).
5. After creation, sign in with those credentials.
6. If an admin account already exists, the setup screen will not appear; use the existing admin email and password.

CLOUDFLARE PAGES SETTINGS
The project must have a Pages Functions D1 binding:
  Variable name: DB
  Database: medindia-healthcare-staging

The Pages project must also have this secret:
  ADMIN_SETUP_KEY

The D1 binding and secret are server-side only. Never put secret values in public files or GitHub.

DEPLOYMENT MODEL
This build is intended for the EXISTING GitHub repository connected to the existing Cloudflare Pages project. Upload/replace the package files at the repository root, commit to the configured production branch, and allow the existing Pages project to deploy. Do not create a new Cloudflare project.

SAFETY
- Enquiry-only mode is the default; online ordering remains off.
- No demo products are included.
- AI integration remains disabled until a future secure configuration step.
- Backup download is enabled. Restore is intentionally disabled to prevent accidental database replacement.
- No R2 bucket is required by this build.
