-- Table: public.Departments
ALTER TABLE  public."Users"
drop column     "Function" ,
drop column     "Department" ;

CREATE TABLE IF NOT EXISTS public."Departments"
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
    CONSTRAINT "PK_Departments" PRIMARY KEY ("Id")
);
-- Table: public.Function
CREATE TABLE  public."Functions"
(
    "Id" uuid NOT NULL,
    "Description" text COLLATE pg_catalog."default",
    "ResponsabiltyLevel" integer,
    "DepartmentId" uuid,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text COLLATE pg_catalog."default",
    "CreatedById" text COLLATE pg_catalog."default",
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text COLLATE pg_catalog."default",
    "ModifiedById" text COLLATE pg_catalog."default",
    CONSTRAINT "PK_Functions" PRIMARY KEY ("Id"),
    CONSTRAINT "DepartementId" FOREIGN KEY ("DepartmentId")
        REFERENCES public."Departments" ("Id")
);


ALTER TABLE public."Users" 
ADD Column "FunctionId" uuid ;
ALTER TABLE public."Users" 
ADD CONSTRAINT "FK_Users_Functions_FunctionId" FOREIGN KEY ("FunctionId")
REFERENCES public."Functions" ("Id");