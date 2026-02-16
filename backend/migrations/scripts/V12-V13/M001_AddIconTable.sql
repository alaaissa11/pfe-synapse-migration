CREATE TABLE public."Icones" (
    "Id" uuid NOT NULL,
	 "IconeName" text,
    "Name" text,
	 "Type" text,
    "Path" text,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);