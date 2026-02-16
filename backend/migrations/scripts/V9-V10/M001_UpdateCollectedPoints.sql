
ALTER TABLE public."CollectedPoints" 
	Drop COLUMN  "SenderID" ,
	Drop COLUMN "RecepiantID",
    Drop COLUMN "Points";

ALTER TABLE public."CollectedPoints"
    Add Column "RecepiantId" uuid NULL,
	Add Column "SenderId" uuid NULL,
    Add Column "PointsNumber" integer NULL;
