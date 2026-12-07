# Deployment and acceptance checklist

## Cloudflare resources
- [ ] Create D1 database `medindia-healthcare` and apply migrations 0001 and 0002.
- [ ] Create R2 bucket `medindia-healthcare-media`.
- [ ] Add the actual D1 ID to `worker/wrangler.toml`.
- [ ] Configure `ADMIN_EMAIL`, `ADMIN_PASSWORD`, `SESSION_SECRET`, `SECRETS_ENCRYPTION_KEY` as Worker secrets.
- [ ] Deploy Worker and verify `/api/health`.
- [ ] Deploy public and admin frontends; configure same-origin `/api/*` routing so HttpOnly session cookie works.

## Security before launch
- [ ] Add rate limiting to login and public enquiry endpoints.
- [ ] Add origin/CSRF checks and security headers.
- [ ] Implement employee accounts and granular roles.
- [ ] Test password rotation, session expiry and logout.
- [ ] Test backup restore on a staging database; keep encryption key and media backups separately.
- [ ] Add validation, spam protection and retention rules for customer enquiry data.

## Catalogue and media
- [ ] Verify product/category create, edit, delete and public visibility.
- [ ] Implement R2 uploads, image resizing, WebP/AVIF variants and thumbnails.
- [ ] Verify product image access and alt text.
- [ ] Add bulk CSV/XLSX import/export.

## AI and SEO
- [ ] Generate a 32-byte base64 encryption key and configure `SECRETS_ENCRYPTION_KEY`.
- [ ] Test Gemini/Groq with non-sensitive sample product data and review current free-tier/data terms.
- [ ] Add provider usage controls and AI output review workflow.
- [ ] Add unique product pages, canonical tags, sitemap, robots.txt and structured data.
- [ ] Have a qualified reviewer verify all medicine information and claims.

## Before switching live domain
- [ ] Mobile and desktop acceptance tests.
- [ ] Lighthouse/PageSpeed and Core Web Vitals review.
- [ ] Test enquiry notifications and customer support routing.
- [ ] Confirm legal, pharmacy and privacy disclosures.
- [ ] Create a full pre-launch backup and keep existing site unchanged until approval.
