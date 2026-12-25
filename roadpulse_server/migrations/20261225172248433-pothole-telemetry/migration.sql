BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "pothole_event" (
    "id" bigserial PRIMARY KEY,
    "latitude" double precision,
    "longitude" double precision,
    "peakGForce" double precision NOT NULL,
    "severity" text NOT NULL,
    "speedKmh" double precision,
    "roadLabel" text NOT NULL,
    "vehicleLabel" text NOT NULL,
    "status" text NOT NULL DEFAULT 'reported'::text,
    "hitCount" bigint NOT NULL DEFAULT 1,
    "journeyId" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastHitAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "pothole_created_idx" ON "pothole_event" USING btree ("createdAt");
CREATE INDEX "pothole_severity_status_idx" ON "pothole_event" USING btree ("severity", "status");


--
-- MIGRATION VERSION FOR roadpulse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('roadpulse', '20261225172248433-pothole-telemetry', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225172248433-pothole-telemetry', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
