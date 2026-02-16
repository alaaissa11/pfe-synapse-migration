
drop index "IX_Recognitions_RecognitionTypeId";

CREATE   INDEX IF NOT EXISTS "IX_Recognitions_RecognitionTypeId"
    ON public."Recognitions" USING btree
    ("RecognitionTypeId" ASC NULLS LAST)
    TABLESPACE pg_default;