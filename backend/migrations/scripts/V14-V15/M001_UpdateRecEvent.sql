Alter Table public."RecognitionEvents" 
  Drop Column "SenderId ";


ALTER TABLE IF EXISTS public."RecognitionEvents"
    ADD COLUMN "Sender" uuid;