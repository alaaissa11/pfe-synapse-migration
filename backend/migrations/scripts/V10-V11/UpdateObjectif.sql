ALTER TABLE public."Objectfs"
	Drop COLUMN  "Libelle" ;

ALTER TABLE public."Objectfs"
    Add Column "Libelle" text NULL;