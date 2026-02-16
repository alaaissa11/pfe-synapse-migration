ALTER TABLE
    IF EXISTS public."Users"
ADD
    COLUMN "StartMute" timestamp with time zone,
ADD
    COLUMN "EndMute" timestamp with time zone;

ALTER TABLE
    IF EXISTS public."Notifications"
ADD
    COLUMN "Title" text ,
ADD
    COLUMN "IsPushed" boolean;