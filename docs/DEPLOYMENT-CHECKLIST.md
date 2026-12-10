# Medindia Healthcare staging acceptance checklist

## Existing resources (do not recreate)
- Cloudflare Pages: `medindia-healthcare-v2-staging`
- GitHub repository: `medindia247-svg/medindia-healthcare-v2-staging`
- D1 database: `medindia-healthcare-staging`
- D1 database ID: `e3061577-1fee-4926-b955-c2a6bec4cca9`

## Pages bindings and secrets
- D1 binding `DB` points to `medindia-healthcare-staging`.
- Secret `ADMIN_SETUP_KEY` exists in Pages project settings.
- Never put the setup key or admin password in source files or GitHub.

## First admin login
- Open `/admin/`.
- If first setup is needed, create the owner account using the server-side setup key.
- Use a unique password of at least 12 characters.
- Verify logout and login again.

## Verify functions
- `/api/setup-status` returns setup state.
- `/api/categories` returns a JSON array.
- `/api/products` returns a JSON array.
- Admin dashboard, product create/edit/delete, categories, enquiries, settings and backup download work.

## Launch safety
- Enquiry-only is the default.
- Online ordering stays disabled until payment, fulfilment, legal and pharmacy workflows are ready.
- AI remains disabled until encryption and provider credentials are configured.
- Do not run SQL migrations from this package; the existing staging D1 schema has already been migrated.
- Keep the old Worker `medindia-healthcare` and all existing backups untouched.
