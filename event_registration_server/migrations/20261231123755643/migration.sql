BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_user_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "fullName" text NOT NULL,
    "email" text NOT NULL,
    "role" text NOT NULL,
    "phone" text,
    "organization" text,
    "bio" text,
    "avatarUrl" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "app_user_profile_auth_user_idx" ON "app_user_profile" USING btree ("authUserId");
CREATE UNIQUE INDEX "app_user_profile_email_idx" ON "app_user_profile" USING btree ("email");
CREATE INDEX "app_user_profile_role_idx" ON "app_user_profile" USING btree ("role");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "event" (
    "id" bigserial PRIMARY KEY,
    "organizerId" bigint NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "category" text NOT NULL,
    "bannerUrl" text,
    "bannerStoragePath" text,
    "venue" text NOT NULL,
    "location" text NOT NULL,
    "meetingUrl" text,
    "eventType" text NOT NULL,
    "startTime" timestamp without time zone NOT NULL,
    "endTime" timestamp without time zone NOT NULL,
    "registrationDeadline" timestamp without time zone NOT NULL,
    "capacity" bigint NOT NULL,
    "registeredCount" bigint NOT NULL DEFAULT 0,
    "status" text NOT NULL DEFAULT 'draft'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "event_organizer_idx" ON "event" USING btree ("organizerId");
CREATE INDEX "event_status_start_idx" ON "event" USING btree ("status", "startTime");
CREATE INDEX "event_category_idx" ON "event" USING btree ("category");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "event_registration" (
    "id" bigserial PRIMARY KEY,
    "eventId" bigint NOT NULL,
    "participantId" bigint NOT NULL,
    "registrationCode" text NOT NULL,
    "status" text NOT NULL,
    "notes" text,
    "registeredAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "cancelledAt" timestamp without time zone,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "event_reg_code_idx" ON "event_registration" USING btree ("registrationCode");
CREATE UNIQUE INDEX "event_reg_event_participant_idx" ON "event_registration" USING btree ("eventId", "participantId");
CREATE INDEX "event_reg_participant_idx" ON "event_registration" USING btree ("participantId");
CREATE INDEX "event_reg_event_status_idx" ON "event_registration" USING btree ("eventId", "status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "event_ticket" (
    "id" bigserial PRIMARY KEY,
    "registrationId" bigint NOT NULL,
    "eventId" bigint NOT NULL,
    "participantId" bigint NOT NULL,
    "ticketCode" text NOT NULL,
    "qrPayload" text NOT NULL,
    "status" text NOT NULL,
    "issuedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "usedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "event_ticket_code_idx" ON "event_ticket" USING btree ("ticketCode");
CREATE INDEX "event_ticket_reg_idx" ON "event_ticket" USING btree ("registrationId");
CREATE INDEX "event_ticket_event_idx" ON "event_ticket" USING btree ("eventId");
CREATE INDEX "event_ticket_participant_idx" ON "event_ticket" USING btree ("participantId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ticket_check_in" (
    "id" bigserial PRIMARY KEY,
    "ticketId" bigint NOT NULL,
    "eventId" bigint NOT NULL,
    "checkedInById" bigint NOT NULL,
    "checkedInAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "method" text NOT NULL,
    "notes" text
);

-- Indexes
CREATE UNIQUE INDEX "ticket_checkin_ticket_idx" ON "ticket_check_in" USING btree ("ticketId");
CREATE INDEX "ticket_checkin_event_idx" ON "ticket_check_in" USING btree ("eventId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "event"
    ADD CONSTRAINT "event_fk_0"
    FOREIGN KEY("organizerId")
    REFERENCES "app_user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "event_registration"
    ADD CONSTRAINT "event_registration_fk_0"
    FOREIGN KEY("eventId")
    REFERENCES "event"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "event_registration"
    ADD CONSTRAINT "event_registration_fk_1"
    FOREIGN KEY("participantId")
    REFERENCES "app_user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "event_ticket"
    ADD CONSTRAINT "event_ticket_fk_0"
    FOREIGN KEY("registrationId")
    REFERENCES "event_registration"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "event_ticket"
    ADD CONSTRAINT "event_ticket_fk_1"
    FOREIGN KEY("eventId")
    REFERENCES "event"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "event_ticket"
    ADD CONSTRAINT "event_ticket_fk_2"
    FOREIGN KEY("participantId")
    REFERENCES "app_user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ticket_check_in"
    ADD CONSTRAINT "ticket_check_in_fk_0"
    FOREIGN KEY("ticketId")
    REFERENCES "event_ticket"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ticket_check_in"
    ADD CONSTRAINT "ticket_check_in_fk_1"
    FOREIGN KEY("eventId")
    REFERENCES "event"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ticket_check_in"
    ADD CONSTRAINT "ticket_check_in_fk_2"
    FOREIGN KEY("checkedInById")
    REFERENCES "app_user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR event_registration
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('event_registration', '20261231123755643', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261231123755643', "timestamp" = now();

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
