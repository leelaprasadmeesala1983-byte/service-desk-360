-- Drops the legacy single-column PRIMARY KEY ("date") on daily_cash_register
-- left behind when 0010_young_namora.sql commented out DROP CONSTRAINT, and
-- ensures the per-user composite unique index (user_id, date) is present.
-- Idempotent and preserves all existing production rows.

DO $$
DECLARE
  pk_name text;
BEGIN
  SELECT constraint_name INTO pk_name
  FROM information_schema.table_constraints
  WHERE table_schema = 'public'
    AND table_name = 'daily_cash_register'
    AND constraint_type = 'PRIMARY KEY'
  LIMIT 1;

  IF pk_name IS NOT NULL THEN
    EXECUTE format('ALTER TABLE public.daily_cash_register DROP CONSTRAINT %I', pk_name);
  END IF;
END $$;--> statement-breakpoint
CREATE UNIQUE INDEX IF NOT EXISTS "daily_cash_register_user_date_idx" ON "daily_cash_register" USING btree ("user_id","date");--> statement-breakpoint
CREATE INDEX IF NOT EXISTS "daily_cash_register_user_idx" ON "daily_cash_register" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX IF NOT EXISTS "daily_cash_register_date_idx" ON "daily_cash_register" USING btree ("date");
