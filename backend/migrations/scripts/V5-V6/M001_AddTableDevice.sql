CREATE TABLE public."Devices"
(
    "Id" uuid NOT NULL,
    "UserAuthId" uuid NOT NULL,
    "Token" text ,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text COLLATE pg_catalog."default",
    "CreatedById" text COLLATE pg_catalog."default",
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text COLLATE pg_catalog."default",
    "ModifiedById" text COLLATE pg_catalog."default",
    CONSTRAINT "PK_Devices" PRIMARY KEY ("Id"),
    CONSTRAINT "FK_Devices_UsersAuth_UsersAuthId" FOREIGN KEY ("UserAuthId")
        REFERENCES public."UsersAuth" ("Id") 
);

ALTER TABLE IF EXISTS public."Notifications"
    ADD COLUMN "Type" text;