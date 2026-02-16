DROP INDEX "IX_Points_UserId" ;

CREATE TABLE public."Badges"
(
    "Id" uuid NOT NULL,
    "IdSkill" uuid,
	"IdUser" uuid,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text COLLATE pg_catalog."default",
    "CreatedById" text COLLATE pg_catalog."default",
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text COLLATE pg_catalog."default",
    "ModifiedById" text COLLATE pg_catalog."default",
    CONSTRAINT "PK_Badge" PRIMARY KEY ("Id")
);