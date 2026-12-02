-- The register is per user per day, so "date" alone must not be unique.
-- 0010 left this drop commented out; only the (user_id, date) unique index should remain.
ALTER TABLE "daily_cash_register" DROP CONSTRAINT IF EXISTS "daily_cash_register_pkey";
