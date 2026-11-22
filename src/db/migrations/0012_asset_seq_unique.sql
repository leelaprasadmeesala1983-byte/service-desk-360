CREATE UNIQUE INDEX "asset_seq_unique_idx" ON "asset" USING btree ("seq");--> statement-breakpoint
-- Asset display ids moved from AST-XXXX to RP-XXXX; rewrite the copies stored in JSON.
UPDATE "send_to_vendor" SET "items" = regexp_replace("items"::text, '("trackId":\s*")AST-', '\1RP-', 'g')::jsonb WHERE "items"::text LIKE '%"AST-%';--> statement-breakpoint
UPDATE "asset_status_history" SET "metadata" = regexp_replace("metadata"::text, '("trackId":\s*")AST-', '\1RP-', 'g')::jsonb WHERE "metadata"::text LIKE '%"AST-%';
