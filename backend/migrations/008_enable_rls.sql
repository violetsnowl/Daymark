-- 008_enable_rls.sql — Row level security on every public table
-- Forward-only. Does not modify historical migrations. Idempotent: enabling RLS
-- on a table that already has it is a no-op.
--
-- Why: Supabase exposes the public schema through its Data API (PostgREST) to the
-- anon / authenticated roles. Daymark never reads data that way: the browser uses
-- supabase-js for Auth only, and all data goes through apps/api over DATABASE_URL
-- as the table owner, which bypasses RLS. So RLS is enabled with NO policies:
-- the Data API sees zero rows, and the API keeps full access.
--
-- Production (xaqmzjhvewkrpnqaunwd) already received this change on 2026-12-16
-- (Supabase migration 20261216023418 enable_rls_on_public_tables); this file
-- records it in the repo so fresh databases match production.
--
-- If a future feature reads tables from the browser through the Data API, add
-- owner-scoped policies (owner_id = auth.uid()) in a new migration first.

ALTER TABLE semesters ENABLE ROW LEVEL SECURITY;
ALTER TABLE semester_weeks ENABLE ROW LEVEL SECURITY;
ALTER TABLE courses ENABLE ROW LEVEL SECURITY;
ALTER TABLE course_information ENABLE ROW LEVEL SECURITY;
ALTER TABLE course_schedules ENABLE ROW LEVEL SECURITY;
ALTER TABLE items ENABLE ROW LEVEL SECURITY;
ALTER TABLE item_associations ENABLE ROW LEVEL SECURITY;
ALTER TABLE raw_captures ENABLE ROW LEVEL SECURITY;
ALTER TABLE raw_capture_decisions ENABLE ROW LEVEL SECURITY;
ALTER TABLE raw_capture_outputs ENABLE ROW LEVEL SECURITY;
ALTER TABLE change_log ENABLE ROW LEVEL SECURITY;
ALTER TABLE delete_undo_tokens ENABLE ROW LEVEL SECURITY;
ALTER TABLE devices ENABLE ROW LEVEL SECURITY;
ALTER TABLE idempotency_keys ENABLE ROW LEVEL SECURITY;
ALTER TABLE sync_conflicts ENABLE ROW LEVEL SECURITY;
ALTER TABLE sync_collection_revisions ENABLE ROW LEVEL SECURITY;
ALTER TABLE course_import_jobs ENABLE ROW LEVEL SECURITY;
ALTER TABLE course_import_commits ENABLE ROW LEVEL SECURITY;
ALTER TABLE course_import_parse_cache ENABLE ROW LEVEL SECURITY;
ALTER TABLE notification_deliveries ENABLE ROW LEVEL SECURITY;

-- Created by apps/api/src/db/migrate.ts, not by a migration file, so it may be
-- absent where these files are applied directly (e.g. the PGlite schema test).
ALTER TABLE IF EXISTS schema_migrations ENABLE ROW LEVEL SECURITY;
