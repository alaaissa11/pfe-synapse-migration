ALTER TABLE
    IF EXISTS public."Users"
ADD
    COLUMN "IsDeleted" boolean DEFAULT false,
ADD
    COLUMN "DeletedDate" timestamp with time zone;

