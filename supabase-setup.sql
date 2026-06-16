-- ============================================================
--  CQC Compliance Hub — Supabase setup
--  Run this in: Supabase Dashboard → SQL Editor → New Query
-- ============================================================

-- 1. Create the evidence_links table
CREATE TABLE IF NOT EXISTS evidence_links (
  id          UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  domain      TEXT NOT NULL CHECK (domain IN ('Safe','Effective','Caring','Responsive','Well-led')),
  category    TEXT NOT NULL,
  title       TEXT NOT NULL,
  url         TEXT NOT NULL,
  notes       TEXT,
  created_at  TIMESTAMPTZ DEFAULT now()
);

-- 2. Enable Row Level Security (good practice even for MVP)
ALTER TABLE evidence_links ENABLE ROW LEVEL SECURITY;

-- 3. Allow all operations for now (tighten later with user auth)
CREATE POLICY "Allow all" ON evidence_links
  FOR ALL USING (true) WITH CHECK (true);

-- 4. Optional: index on domain for fast filtering
CREATE INDEX IF NOT EXISTS idx_evidence_domain ON evidence_links (domain);

-- ============================================================
--  That's it! Your table is ready.
--  Go back to the app and enter your Supabase URL + anon key.
-- ============================================================

-- To find your keys:
--   Supabase Dashboard → Settings → API
--   Copy "Project URL" and "anon public" key
