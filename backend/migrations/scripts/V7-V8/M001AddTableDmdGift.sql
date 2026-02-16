  
CREATE TABLE public."StatusDemandes"
(
    "Id" uuid NOT NULL,
    "Code" text COLLATE pg_catalog."default",
    "Libelle" text COLLATE pg_catalog."default",
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text COLLATE pg_catalog."default",
    "CreatedById" text COLLATE pg_catalog."default",
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text COLLATE pg_catalog."default",
    "ModifiedById" text COLLATE pg_catalog."default",
    CONSTRAINT "PK_StatusDemande" PRIMARY KEY ("Id")
);

INSERT INTO public."StatusDemandes"(
	"Id", "Code", "Libelle", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById")
	VALUES ('a9ba8fde-2c59-42de-875b-d74c342a058b', 'C', 'En cours', Now(), 'Amira', null, null, null, null),
	('eeb7aab9-61e5-4ace-8b4e-554c67cb6183', 'R', 'Refus', Now(), 'Amira', null, null, null, null),
	('cf00f72a-a0f7-451b-9c3f-00b21cfc0f41', 'V', 'Valide', Now(), 'Amira', null, null, null, null);


CREATE TABLE public."DemandeGiftShops"
(
    "Id" uuid NOT NULL,
    "UserId" uuid NOT NULL,
    "GiftShopId" uuid NOT NULL,
    "Quantity" text COLLATE pg_catalog."default",
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text COLLATE pg_catalog."default",
    "CreatedById" text COLLATE pg_catalog."default",
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text COLLATE pg_catalog."default",
    "ModifiedById" text COLLATE pg_catalog."default",
    CONSTRAINT "PK_DemandeGiftShops" PRIMARY KEY ("Id"),
    CONSTRAINT "FK_DemandeGiftShops_Users_UserId" FOREIGN KEY ("UserId")
        REFERENCES public."Users" ("Id") MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE CASCADE,
    CONSTRAINT "FK_DemandeGiftShops_GiftShops_GiftShopId" FOREIGN KEY ("GiftShopId")
        REFERENCES public."GiftShops" ("Id") MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE CASCADE
);

CREATE TABLE public."WorkflowDemandes"
( 
    "Id" uuid NOT NULL,
    "DemandeGiftShopId" uuid NOT NULL,
    "StatusDemandeId" uuid NOT NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text COLLATE pg_catalog."default",
    "CreatedById" text COLLATE pg_catalog."default",
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text COLLATE pg_catalog."default",
    "ModifiedById" text COLLATE pg_catalog."default",
    CONSTRAINT "PK_WorkflowDemandes" PRIMARY KEY ("Id"),
    CONSTRAINT "FK_WorkflowDemandes_DemandeGiftShops_DemandeGiftShopId" FOREIGN KEY ("DemandeGiftShopId")
        REFERENCES public."DemandeGiftShops" ("Id") MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE CASCADE,
    CONSTRAINT "FK_WorkflowDemandes_StatusDemandes_StatusDemandeId" FOREIGN KEY ("StatusDemandeId")
        REFERENCES public."StatusDemandes" ("Id") MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE CASCADE
);
