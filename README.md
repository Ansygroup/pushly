# Pushly

Free web push and email notifications for blogs and small sites. One Cloudflare Worker plus a D1 database. Arabic (RTL) and English.

## Features
Web push (VAPID), consent-gated email subscribe with double opt-in, RSS auto-drafts with capped auto-send and quiet hours, templates, feed health, analytics, REST API, OpenAPI, llms.txt, MCP endpoint.

## Free plan limits (as enforced)
5 sites per account, 2,000 push and 2,000 email subscribers per site, 60 push sends per hour.

## Deploy
1. Create a D1 database and put its id in `wrangler.toml`.
2. Replace `YOUR_GOOGLE_CLIENT_ID` in `src/worker.js` with your Google OAuth web client id.
3. `wrangler secret put ADMIN_TOKEN`
4. `wrangler deploy`
Tables are created on first request.

## Notes
No secrets live in this repo. Email relays (Brevo, Resend, Mailjet) are configured at runtime through the admin page and stored in D1.
