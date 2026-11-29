-- Pushly (D1: pushkit-db)
-- Schema read from the live D1 database on 2026-11-29 (structure only, no data).

CREATE TABLE IF NOT EXISTS authlog (ts INTEGER, ok INTEGER, email TEXT, reason TEXT, ip TEXT, ua TEXT);

CREATE TABLE IF NOT EXISTS autos (id TEXT PRIMARY KEY, site_id TEXT, cid TEXT, title TEXT, body TEXT, url TEXT, last TEXT DEFAULT '', done INTEGER DEFAULT 0, created INTEGER, run_at INTEGER DEFAULT 0, seg TEXT DEFAULT '');

CREATE TABLE IF NOT EXISTS campaigns (id TEXT PRIMARY KEY, site_id TEXT, title TEXT, body TEXT, url TEXT, created INTEGER, sent INTEGER DEFAULT 0, failed INTEGER DEFAULT 0, clicks INTEGER DEFAULT 0, image TEXT DEFAULT '');

CREATE TABLE IF NOT EXISTS cfg (k TEXT PRIMARY KEY, v TEXT);

CREATE TABLE IF NOT EXISTS drafts (id TEXT PRIMARY KEY, site_id TEXT, kind TEXT, title TEXT, body TEXT, url TEXT, image TEXT DEFAULT '', status TEXT DEFAULT 'pending', created INTEGER);

CREATE TABLE IF NOT EXISTS email_subs (id TEXT PRIMARY KEY, site_id TEXT, email TEXT, token TEXT, status TEXT DEFAULT 'active', created INTEGER, consent_at INTEGER DEFAULT 0, consent_page TEXT DEFAULT '', UNIQUE(site_id,email));

CREATE TABLE IF NOT EXISTS hrs (site_id TEXT, hour INTEGER, n INTEGER DEFAULT 0, PRIMARY KEY(site_id,hour));

CREATE TABLE IF NOT EXISTS pev (site_id TEXT, variant TEXT, type TEXT, n INTEGER DEFAULT 0, PRIMARY KEY(site_id,variant,type));

CREATE TABLE IF NOT EXISTS rl (k TEXT PRIMARY KEY, n INTEGER, w INTEGER);

CREATE TABLE IF NOT EXISTS sites (id TEXT PRIMARY KEY, name TEXT, origin TEXT, site_key TEXT UNIQUE, secret TEXT, vapid_pub TEXT, vapid_priv TEXT, created INTEGER, feed_url TEXT DEFAULT '', auto INTEGER DEFAULT 0, last_guid TEXT DEFAULT '', welcome_title TEXT DEFAULT '', welcome_body TEXT DEFAULT '', reengage INTEGER DEFAULT 0, re_title TEXT DEFAULT '', re_body TEXT DEFAULT '', owner_id TEXT DEFAULT '', brevo_key TEXT DEFAULT '', mail_from TEXT DEFAULT '', mail_name TEXT DEFAULT '', icon TEXT DEFAULT '', dp_title TEXT DEFAULT '', dp_body TEXT DEFAULT '', dp_days INTEGER DEFAULT 0, auto_approve INTEGER DEFAULT 0, last_digest INTEGER DEFAULT 0, manual_review INTEGER DEFAULT 0, feed_ok INTEGER DEFAULT 0, feed_err TEXT DEFAULT '', feed_at INTEGER DEFAULT 0);

CREATE TABLE IF NOT EXISTS subscribers (id TEXT PRIMARY KEY, site_id TEXT, endpoint TEXT UNIQUE, p256dh TEXT, auth TEXT, ua TEXT, created INTEGER, last_sent INTEGER, status TEXT DEFAULT 'active', country TEXT DEFAULT '', device TEXT DEFAULT '', lang TEXT DEFAULT '', page TEXT DEFAULT '', last_click INTEGER DEFAULT 0, reengaged INTEGER DEFAULT 0, tags TEXT DEFAULT '', dripped INTEGER DEFAULT 0);

CREATE TABLE IF NOT EXISTS users (id TEXT PRIMARY KEY, email TEXT UNIQUE, name TEXT, google_sub TEXT, invited INTEGER DEFAULT 0, created INTEGER);

CREATE INDEX IF NOT EXISTS idx_sub_site ON subscribers(site_id, status);
