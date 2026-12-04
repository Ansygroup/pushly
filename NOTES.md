# Source of truth
This repo is NOT the source of truth. src/worker.js here is a copy of the LIVE worker "pushkit"
(pulled from the Cloudflare API on 2026-12-04, 435,992 bytes). The previous repo version was 206,677 bytes.
Bindings live: DB (D1 pushkit-db), AI (Workers AI), ADMIN_TOKEN (secret). Custom domain: pushly.cc.cd.
Not verified: cron triggers (the old file had */5 * * * *). Check the dashboard before any deploy; a deploy replaces them.
