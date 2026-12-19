BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "intel_cache" (
    "id" bigserial PRIMARY KEY,
    "cacheKey" text NOT NULL,
    "provider" text NOT NULL,
    "payloadJson" text NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "intel_cache__cacheKey__unique_idx" ON "intel_cache" USING btree ("cacheKey");
CREATE INDEX "intel_cache_provider_expires_idx" ON "intel_cache" USING btree ("provider", "expiresAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "scam_report" (
    "id" bigserial PRIMARY KEY,
    "scanId" bigint NOT NULL,
    "campaignId" bigint,
    "exposureLevel" text NOT NULL,
    "reporterHash" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "scam_report_scan_idx" ON "scam_report" USING btree ("scanId");
CREATE INDEX "scam_report_campaign_idx" ON "scam_report" USING btree ("campaignId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "scam_scan" (
    "id" bigserial PRIMARY KEY,
    "userId" text,
    "channel" text NOT NULL,
    "inputType" text NOT NULL,
    "sanitizedPreview" text NOT NULL,
    "rawTextHash" text NOT NULL,
    "riskScore" bigint NOT NULL,
    "riskLevel" text NOT NULL,
    "scamCategory" text NOT NULL,
    "killChainStage" bigint NOT NULL DEFAULT 0,
    "summary" text NOT NULL,
    "confidence" double precision NOT NULL DEFAULT 0.0,
    "tacticsJson" text NOT NULL DEFAULT '[]'::text,
    "evidenceJson" text NOT NULL DEFAULT '[]'::text,
    "layerScoresJson" text NOT NULL DEFAULT '{}'::text,
    "actionsJson" text NOT NULL DEFAULT '[]'::text,
    "matchedCampaignId" bigint,
    "degradedMode" boolean NOT NULL DEFAULT false,
    "processingMs" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "scam_scan_user_created_idx" ON "scam_scan" USING btree ("userId", "createdAt");
CREATE INDEX "scam_scan_raw_hash_idx" ON "scam_scan" USING btree ("rawTextHash");
CREATE INDEX "scam_scan_risk_level_idx" ON "scam_scan" USING btree ("riskLevel");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "threat_campaign" (
    "id" bigserial PRIMARY KEY,
    "fingerprintHash" text NOT NULL,
    "scamCategory" text NOT NULL,
    "title" text NOT NULL,
    "samplePattern" text NOT NULL,
    "senderPattern" text,
    "domainPattern" text,
    "vpaPattern" text,
    "severity" text NOT NULL,
    "isSampleIntel" boolean NOT NULL DEFAULT false,
    "reportCount" bigint NOT NULL DEFAULT 1,
    "firstSeenAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastSeenAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "threat_campaign__fingerprintHash__unique_idx" ON "threat_campaign" USING btree ("fingerprintHash");
CREATE INDEX "threat_campaign_last_seen_idx" ON "threat_campaign" USING btree ("lastSeenAt");
CREATE INDEX "threat_campaign_category_idx" ON "threat_campaign" USING btree ("scamCategory");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "threat_entity" (
    "id" bigserial PRIMARY KEY,
    "entityType" text NOT NULL,
    "maskedValue" text NOT NULL,
    "valueHash" text NOT NULL,
    "campaignId" bigint NOT NULL,
    "riskWeight" bigint NOT NULL DEFAULT 50,
    "hitCount" bigint NOT NULL DEFAULT 1,
    "lastSeenAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "threat_entity__valueHash__unique_idx" ON "threat_entity" USING btree ("valueHash");
CREATE INDEX "threat_entity_campaign_idx" ON "threat_entity" USING btree ("campaignId");
CREATE INDEX "threat_entity_type_idx" ON "threat_entity" USING btree ("entityType");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "scam_report"
    ADD CONSTRAINT "scam_report_fk_0"
    FOREIGN KEY("scanId")
    REFERENCES "scam_scan"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "scam_report"
    ADD CONSTRAINT "scam_report_fk_1"
    FOREIGN KEY("campaignId")
    REFERENCES "threat_campaign"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "threat_entity"
    ADD CONSTRAINT "threat_entity_fk_0"
    FOREIGN KEY("campaignId")
    REFERENCES "threat_campaign"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR satark
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('satark', '20261219190112754-satark-step1-foundation', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219190112754-satark-step1-foundation', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
