# Medindia Healthcare 2.0 — development build

A fresh Cloudflare-based website/CMS project. The catalogue is stored independently in D1 and is not tied to the storefront design.

## Included in this build
- Fresh responsive public catalogue with no demo products and no Google Sheets/Apps Script dependency.
- D1 schema for products, categories, enquiries, orders, site settings, AI provider configuration and activity log.
- Cloudflare Worker API for public catalogue/enquiry access and authenticated owner operations.
- Owner sign-in using Cloudflare Worker secrets, HttpOnly session cookie and D1 session records.
- Admin UI for products, categories, enquiries, website/order settings, AI provider configuration, database JSON backup/restore and activity history.
- Server-side encrypted storage for AI provider keys (requires `SECRETS_ENCRYPTION_KEY`). Gemini and Groq text-generation adapters are included; Cloudflare Workers AI binding is not wired in this build.

## Not yet production complete
This is an early functional development build, not a finished/production-ready CMS. Employee accounts/role permissions, R2 image upload and image conversion, automatic scheduled backups including media, full email delivery, complete SEO publishing/sitemap generation, AdSense placements, blog editor, customer/order workflow and security hardening still need development and staging tests. The current restore feature restores database tables only; it does not restore R2 media files. AI provider secrets are encrypted in D1 using a Worker master key, so protect and back up that key separately.

## Cloudflare setup
1. Create D1 database `medindia-healthcare`.
2. Create R2 bucket `medindia-healthcare-media`.
3. Put the actual D1 database ID in `worker/wrangler.toml`.
4. From the `worker` folder, run `npx wrangler d1 migrations apply medindia-healthcare --remote`.
5. Set Worker secrets (never commit these):
   - `ADMIN_EMAIL` — owner login email
   - `ADMIN_PASSWORD` — strong owner password
   - `SESSION_SECRET` — long random secret
   - `SECRETS_ENCRYPTION_KEY` — base64-encoded 32-byte random key
6. Deploy the Worker with `npx wrangler deploy`.
7. Deploy `public/` as the public Pages project and `admin/` as a separate Pages project or route it under `/admin`.
8. Configure same-origin `/api/*` routing/proxy to the Worker. The admin session cookie is designed for same-origin deployment.

## Important deployment note
The Worker and Pages frontends must share the same site origin for cookie-based admin login. For separate Pages projects, configure a same-origin reverse proxy/Worker route before using the admin UI. Keep the existing Medindia live site unchanged until staging acceptance tests pass.

## Local preview
The public page can be opened as a static file, but catalogue/enquiry features require the deployed API. Admin requires the deployed Worker and configured secrets.
