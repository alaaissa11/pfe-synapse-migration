 -- Table: public.GiftShops

-- DROP TABLE public."GiftShops";

CREATE TABLE public."GiftShops"
(
    "Id" uuid NOT NULL,
    "Libelle" text COLLATE pg_catalog."default",
    "Icon" text COLLATE pg_catalog."default",
	"Point" int ,
	"Deadline" timestamp with time zone  NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text COLLATE pg_catalog."default",
    "CreatedById" text COLLATE pg_catalog."default",
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text COLLATE pg_catalog."default",
    "ModifiedById" text COLLATE pg_catalog."default",
    CONSTRAINT "PK_GiftShops" PRIMARY KEY ("Id")

);

