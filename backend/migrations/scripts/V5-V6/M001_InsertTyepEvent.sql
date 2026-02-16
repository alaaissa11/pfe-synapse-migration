INSERT INTO  public."EventTypes" (
	"Id", "Code", "Libelle", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById")
	VALUES ('7b43fc2e-f74a-4239-b9d2-cd382238982b', 'C', 'Comment', Now(), 'Amira', NULL,NULL, NULL, NULL),
	  ('7f6fc409-3472-46dc-aa43-a2e18b1886df', 'L', 'Like', Now(), 'Amira', NULL,NULL, NULL, NULL);

Alter table public."GiftShops" 
ADD COLUMN "Quantity" text COLLATE pg_catalog."default";
