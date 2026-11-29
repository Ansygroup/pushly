# Pushly

Free web push and email notifications for blogs and small sites. One Cloudflare Worker plus a D1 database. Arabic (RTL) and English.

Live: https://pushly.cc.cd (Cloudflare Worker `pushkit`, D1 `pushkit-db`).

## Features
Web push (VAPID), consent-gated email subscribe with double opt-in, RSS auto-drafts with capped auto-send and quiet hours, templates, feed health, analytics, AI writing helper (Workers AI), REST API, OpenAPI, llms.txt, MCP endpoint.

## Free plan limits (as enforced)
5 sites per account, 2,000 push and 2,000 email subscribers per site, 60 push sends per hour.

## Deploy
`wrangler.toml` matches the live worker (name `pushkit`, D1 `pushkit-db`, Workers AI, custom domain, 5-minute cron).
1. `wrangler secret put ADMIN_TOKEN` (already set on the live worker)
2. `wrangler deploy`

Tables are created on first request; `schema.sql` is a snapshot of the live schema for reference or a fresh database (`wrangler d1 execute pushkit-db --file schema.sql`).

To deploy your own copy, change `name`, the D1 database and the route, and set `GOOGLE_CLIENT_ID` to your Google OAuth web client id.

## Notes
No secrets live in this repo. Email relays (Brevo, Resend, Mailjet) are configured at runtime through the admin page and stored in D1. The live code was edited in the Cloudflare dashboard; this repo was synced from the live deploy on 2026-11-29.

---

## بالعربي
Pushly: إشعارات ويب وبريد مجانية للمدونات والمواقع الصغيرة، على Cloudflare Worker واحد وقاعدة D1. الموقع الحي: https://pushly.cc.cd

النشر: `wrangler secret put ADMIN_TOKEN` ثم `wrangler deploy`. الإعدادات في `wrangler.toml` مطابقة للنسخة الحية (اسم الـWorker لازم يبقى `pushkit`). ما فيه أي أسرار في المستودع.
