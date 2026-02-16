Alter table public."UsersAuth" 
Drop Column "Role" ;

ALTER TABLE IF EXISTS public."GiftShops"
    ADD COLUMN "IsDeleted" boolean NOT NULL DEFAULT False;