
--
-- TOC entry 216 (class 1259 OID 425877)
-- Name: CollectedPoints; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."CollectedPoints" (
    "Id" uuid NOT NULL,
    "SenderID" text,
    "RecepiantID" text,
    "Points" uuid,
    "PointId" uuid,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);




--
-- TOC entry 213 (class 1259 OID 425828)
-- Name: CommentaireObjectifs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."CommentaireObjectifs" (
    "Id" uuid NOT NULL,
    "Description" text,
    "ObjectfId" uuid,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);



--
-- TOC entry 201 (class 1259 OID 425692)
-- Name: EventTypes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."EventTypes" (
    "Id" uuid NOT NULL,
    "Code" text,
    "Libelle" text,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);




--
-- TOC entry 218 (class 1259 OID 425903)
-- Name: Files; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Files" (
    "Id" uuid NOT NULL,
    "FilePath" text,
    "RecognitionId" uuid,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);



--
-- TOC entry 217 (class 1259 OID 425890)
-- Name: GiftedPoints; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."GiftedPoints" (
    "Id" uuid NOT NULL,
    "SenderID" uuid NOT NULL,
    "RecepientID" uuid NOT NULL,
    "PointsNumber" integer NOT NULL,
    "PointId" uuid,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);



--
-- TOC entry 202 (class 1259 OID 425700)
-- Name: GivebalePoints; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."GivebalePoints" (
    "Id" uuid NOT NULL,
    "NumberPoint" integer NOT NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);



--
-- TOC entry 208 (class 1259 OID 425758)
-- Name: Notifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Notifications" (
    "Id" uuid NOT NULL,
    "Libelle" text,
    "UserId" uuid,
    "Seen" boolean NOT NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);



--
-- TOC entry 209 (class 1259 OID 425771)
-- Name: Objectfs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Objectfs" (
    "Id" uuid NOT NULL,
    "Description" text,
    "Note" text,
    "Points" text,
    "Comment" text,
    "DeadLine" text,
    "Badge" boolean NOT NULL,
    "UserId" uuid,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);



--
-- TOC entry 210 (class 1259 OID 425784)
-- Name: Points; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Points" (
    "Id" uuid NOT NULL,
    "UserId" uuid NOT NULL,
    "CollectedPointsSum" integer NOT NULL,
    "GiftedPointsSum" integer NOT NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);



--
-- TOC entry 219 (class 1259 OID 425916)
-- Name: RecognitionEvents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."RecognitionEvents" (
    "Id" uuid NOT NULL,
    "RecognitionId" uuid,
    "CommentMessage" text,
    "EventTypeId" uuid NOT NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);




--
-- TOC entry 203 (class 1259 OID 425708)
-- Name: RecognitionTypes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."RecognitionTypes" (
    "Id" uuid NOT NULL,
    "Code" text,
    "Libelle" text,
    "IconPath" text,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);



--
-- TOC entry 211 (class 1259 OID 425797)
-- Name: Recognitions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Recognitions" (
    "Id" uuid NOT NULL,
    "Visible" boolean NOT NULL,
    "PointsNumber" integer NOT NULL,
    "Message" text,
    "UserId" uuid,
    "RecognitionTypeId" uuid NOT NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);



--
-- TOC entry 204 (class 1259 OID 425716)
-- Name: Skills; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Skills" (
    "Id" uuid NOT NULL,
    "Icon" text,
    "Description" text,
    "Titre" text,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);



--
-- TOC entry 205 (class 1259 OID 425724)
-- Name: Stauts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Stauts" (
    "Id" uuid NOT NULL,
    "Code" text,
    "Name" text,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);



--
-- TOC entry 214 (class 1259 OID 425841)
-- Name: TaskObjectifs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."TaskObjectifs" (
    "Id" uuid NOT NULL,
    "TaskId" uuid NOT NULL,
    "ObjectifId" uuid NOT NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text,
    "Done" boolean DEFAULT false NOT NULL
);



--
-- TOC entry 207 (class 1259 OID 425745)
-- Name: Tasks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Tasks" (
    "Id" uuid NOT NULL,
    "Description" text,
    "Points" text,
    "SkillId" uuid NOT NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);



--
-- TOC entry 212 (class 1259 OID 425815)
-- Name: UserForgetPasswords; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."UserForgetPasswords" (
    "Id" uuid NOT NULL,
    "GenCode" text,
    "Expired_At" timestamp with time zone NOT NULL,
    "UserId" uuid NOT NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);



--
-- TOC entry 206 (class 1259 OID 425732)
-- Name: Users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Users" (
    "Id" uuid NOT NULL,
    "Nom" text,
    "Prenom" text,
    "PhotoProfile" text,
    "Bio" text,
    "Function" text,
    "Department" text,
    "PhoneNumber" text,
    "UserId" uuid,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);



--
-- TOC entry 220 (class 1259 OID 425934)
-- Name: UsersAuth; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."UsersAuth" (
    "Id" uuid NOT NULL,
    "Email" text,
    "Password" text,
    "Role" text,
    "UserId" uuid NOT NULL,
    "DefaultPassword" text,
    "UserForgetPasswordId" uuid,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);



--
-- TOC entry 215 (class 1259 OID 425859)
-- Name: WorkFlows; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."WorkFlows" (
    "Id" uuid NOT NULL,
    "ObjectfId" uuid NOT NULL,
    "StautId" uuid,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);



--
-- TOC entry 200 (class 1259 OID 425687)
-- Name: __EFMigrationsHistory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."__EFMigrationsHistory" (
    "MigrationId" character varying(150) NOT NULL,
    "ProductVersion" character varying(32) NOT NULL
);





--
-- TOC entry 2996 (class 2606 OID 425884)
-- Name: CollectedPoints PK_CollectedPoints; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CollectedPoints"
    ADD CONSTRAINT "PK_CollectedPoints" PRIMARY KEY ("Id");


--
-- TOC entry 2985 (class 2606 OID 425835)
-- Name: CommentaireObjectifs PK_CommentaireObjectifs; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CommentaireObjectifs"
    ADD CONSTRAINT "PK_CommentaireObjectifs" PRIMARY KEY ("Id");


--
-- TOC entry 2952 (class 2606 OID 425699)
-- Name: EventTypes PK_EventTypes; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."EventTypes"
    ADD CONSTRAINT "PK_EventTypes" PRIMARY KEY ("Id");


--
-- TOC entry 3002 (class 2606 OID 425910)
-- Name: Files PK_Files; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Files"
    ADD CONSTRAINT "PK_Files" PRIMARY KEY ("Id");


--
-- TOC entry 2999 (class 2606 OID 425897)
-- Name: GiftedPoints PK_GiftedPoints; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."GiftedPoints"
    ADD CONSTRAINT "PK_GiftedPoints" PRIMARY KEY ("Id");


--
-- TOC entry 2954 (class 2606 OID 425707)
-- Name: GivebalePoints PK_GivebalePoints; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."GivebalePoints"
    ADD CONSTRAINT "PK_GivebalePoints" PRIMARY KEY ("Id");


--
-- TOC entry 2969 (class 2606 OID 425765)
-- Name: Notifications PK_Notifications; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Notifications"
    ADD CONSTRAINT "PK_Notifications" PRIMARY KEY ("Id");


--
-- TOC entry 2972 (class 2606 OID 425778)
-- Name: Objectfs PK_Objectfs; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Objectfs"
    ADD CONSTRAINT "PK_Objectfs" PRIMARY KEY ("Id");


--
-- TOC entry 2975 (class 2606 OID 425791)
-- Name: Points PK_Points; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Points"
    ADD CONSTRAINT "PK_Points" PRIMARY KEY ("Id");


--
-- TOC entry 3006 (class 2606 OID 425923)
-- Name: RecognitionEvents PK_RecognitionEvents; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."RecognitionEvents"
    ADD CONSTRAINT "PK_RecognitionEvents" PRIMARY KEY ("Id");


--
-- TOC entry 2956 (class 2606 OID 425715)
-- Name: RecognitionTypes PK_RecognitionTypes; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."RecognitionTypes"
    ADD CONSTRAINT "PK_RecognitionTypes" PRIMARY KEY ("Id");


--
-- TOC entry 2979 (class 2606 OID 425804)
-- Name: Recognitions PK_Recognitions; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Recognitions"
    ADD CONSTRAINT "PK_Recognitions" PRIMARY KEY ("Id");


--
-- TOC entry 2958 (class 2606 OID 425723)
-- Name: Skills PK_Skills; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Skills"
    ADD CONSTRAINT "PK_Skills" PRIMARY KEY ("Id");


--
-- TOC entry 2960 (class 2606 OID 425731)
-- Name: Stauts PK_Stauts; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Stauts"
    ADD CONSTRAINT "PK_Stauts" PRIMARY KEY ("Id");


--
-- TOC entry 2989 (class 2606 OID 425848)
-- Name: TaskObjectifs PK_TaskObjectifs; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."TaskObjectifs"
    ADD CONSTRAINT "PK_TaskObjectifs" PRIMARY KEY ("Id");


--
-- TOC entry 2966 (class 2606 OID 425752)
-- Name: Tasks PK_Tasks; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Tasks"
    ADD CONSTRAINT "PK_Tasks" PRIMARY KEY ("Id");


--
-- TOC entry 2982 (class 2606 OID 425822)
-- Name: UserForgetPasswords PK_UserForgetPasswords; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."UserForgetPasswords"
    ADD CONSTRAINT "PK_UserForgetPasswords" PRIMARY KEY ("Id");


--
-- TOC entry 2963 (class 2606 OID 425739)
-- Name: Users PK_Users; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "PK_Users" PRIMARY KEY ("Id");


--
-- TOC entry 3010 (class 2606 OID 425941)
-- Name: UsersAuth PK_UsersAuth; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."UsersAuth"
    ADD CONSTRAINT "PK_UsersAuth" PRIMARY KEY ("Id");


--
-- TOC entry 2993 (class 2606 OID 425866)
-- Name: WorkFlows PK_WorkFlows; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."WorkFlows"
    ADD CONSTRAINT "PK_WorkFlows" PRIMARY KEY ("Id");


--
-- TOC entry 2950 (class 2606 OID 425691)
-- Name: __EFMigrationsHistory PK___EFMigrationsHistory; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."__EFMigrationsHistory"
    ADD CONSTRAINT "PK___EFMigrationsHistory" PRIMARY KEY ("MigrationId");


--
-- TOC entry 2994 (class 1259 OID 425952)
-- Name: IX_CollectedPoints_PointId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_CollectedPoints_PointId" ON public."CollectedPoints" USING btree ("PointId");


--
-- TOC entry 2983 (class 1259 OID 425953)
-- Name: IX_CommentaireObjectifs_ObjectfId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_CommentaireObjectifs_ObjectfId" ON public."CommentaireObjectifs" USING btree ("ObjectfId");


--
-- TOC entry 3000 (class 1259 OID 425954)
-- Name: IX_Files_RecognitionId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Files_RecognitionId" ON public."Files" USING btree ("RecognitionId");


--
-- TOC entry 2997 (class 1259 OID 425955)
-- Name: IX_GiftedPoints_PointId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_GiftedPoints_PointId" ON public."GiftedPoints" USING btree ("PointId");


--
-- TOC entry 2967 (class 1259 OID 425956)
-- Name: IX_Notifications_UserId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Notifications_UserId" ON public."Notifications" USING btree ("UserId");


--
-- TOC entry 2970 (class 1259 OID 425957)
-- Name: IX_Objectfs_UserId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Objectfs_UserId" ON public."Objectfs" USING btree ("UserId");


--
-- TOC entry 2973 (class 1259 OID 425958)
-- Name: IX_Points_UserId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IX_Points_UserId" ON public."Points" USING btree ("UserId");


--
-- TOC entry 3003 (class 1259 OID 425959)
-- Name: IX_RecognitionEvents_EventTypeId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_RecognitionEvents_EventTypeId" ON public."RecognitionEvents" USING btree ("EventTypeId");


--
-- TOC entry 3004 (class 1259 OID 425960)
-- Name: IX_RecognitionEvents_RecognitionId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_RecognitionEvents_RecognitionId" ON public."RecognitionEvents" USING btree ("RecognitionId");


--
-- TOC entry 2976 (class 1259 OID 425961)
-- Name: IX_Recognitions_RecognitionTypeId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IX_Recognitions_RecognitionTypeId" ON public."Recognitions" USING btree ("RecognitionTypeId");


--
-- TOC entry 2977 (class 1259 OID 425962)
-- Name: IX_Recognitions_UserId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Recognitions_UserId" ON public."Recognitions" USING btree ("UserId");


--
-- TOC entry 2986 (class 1259 OID 425963)
-- Name: IX_TaskObjectifs_ObjectifId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_TaskObjectifs_ObjectifId" ON public."TaskObjectifs" USING btree ("ObjectifId");


--
-- TOC entry 2987 (class 1259 OID 425964)
-- Name: IX_TaskObjectifs_TaskId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_TaskObjectifs_TaskId" ON public."TaskObjectifs" USING btree ("TaskId");


--
-- TOC entry 2964 (class 1259 OID 425965)
-- Name: IX_Tasks_SkillId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Tasks_SkillId" ON public."Tasks" USING btree ("SkillId");


--
-- TOC entry 2980 (class 1259 OID 425966)
-- Name: IX_UserForgetPasswords_UserId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_UserForgetPasswords_UserId" ON public."UserForgetPasswords" USING btree ("UserId");


--
-- TOC entry 3007 (class 1259 OID 425968)
-- Name: IX_UsersAuth_UserForgetPasswordId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_UsersAuth_UserForgetPasswordId" ON public."UsersAuth" USING btree ("UserForgetPasswordId");


--
-- TOC entry 3008 (class 1259 OID 425969)
-- Name: IX_UsersAuth_UserId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IX_UsersAuth_UserId" ON public."UsersAuth" USING btree ("UserId");


--
-- TOC entry 2961 (class 1259 OID 425967)
-- Name: IX_Users_UserId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Users_UserId" ON public."Users" USING btree ("UserId");


--
-- TOC entry 2990 (class 1259 OID 425970)
-- Name: IX_WorkFlows_ObjectfId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_WorkFlows_ObjectfId" ON public."WorkFlows" USING btree ("ObjectfId");


--
-- TOC entry 2991 (class 1259 OID 425971)
-- Name: IX_WorkFlows_StautId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_WorkFlows_StautId" ON public."WorkFlows" USING btree ("StautId");


--
-- TOC entry 3024 (class 2606 OID 425885)
-- Name: CollectedPoints FK_CollectedPoints_Points_PointId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CollectedPoints"
    ADD CONSTRAINT "FK_CollectedPoints_Points_PointId" FOREIGN KEY ("PointId") REFERENCES public."Points"("Id") ON DELETE RESTRICT;


--
-- TOC entry 3019 (class 2606 OID 425836)
-- Name: CommentaireObjectifs FK_CommentaireObjectifs_Objectfs_ObjectfId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CommentaireObjectifs"
    ADD CONSTRAINT "FK_CommentaireObjectifs_Objectfs_ObjectfId" FOREIGN KEY ("ObjectfId") REFERENCES public."Objectfs"("Id") ON DELETE RESTRICT;


--
-- TOC entry 3026 (class 2606 OID 425911)
-- Name: Files FK_Files_Recognitions_RecognitionId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Files"
    ADD CONSTRAINT "FK_Files_Recognitions_RecognitionId" FOREIGN KEY ("RecognitionId") REFERENCES public."Recognitions"("Id") ON DELETE RESTRICT;


--
-- TOC entry 3025 (class 2606 OID 425898)
-- Name: GiftedPoints FK_GiftedPoints_Points_PointId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."GiftedPoints"
    ADD CONSTRAINT "FK_GiftedPoints_Points_PointId" FOREIGN KEY ("PointId") REFERENCES public."Points"("Id") ON DELETE RESTRICT;


--
-- TOC entry 3013 (class 2606 OID 425766)
-- Name: Notifications FK_Notifications_Users_UserId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Notifications"
    ADD CONSTRAINT "FK_Notifications_Users_UserId" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") ON DELETE RESTRICT;


--
-- TOC entry 3014 (class 2606 OID 425779)
-- Name: Objectfs FK_Objectfs_Users_UserId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Objectfs"
    ADD CONSTRAINT "FK_Objectfs_Users_UserId" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") ON DELETE RESTRICT;


--
-- TOC entry 3015 (class 2606 OID 425792)
-- Name: Points FK_Points_Users_UserId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Points"
    ADD CONSTRAINT "FK_Points_Users_UserId" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") ON DELETE CASCADE;


--
-- TOC entry 3027 (class 2606 OID 425924)
-- Name: RecognitionEvents FK_RecognitionEvents_EventTypes_EventTypeId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."RecognitionEvents"
    ADD CONSTRAINT "FK_RecognitionEvents_EventTypes_EventTypeId" FOREIGN KEY ("EventTypeId") REFERENCES public."EventTypes"("Id") ON DELETE CASCADE;


--
-- TOC entry 3028 (class 2606 OID 425929)
-- Name: RecognitionEvents FK_RecognitionEvents_Recognitions_RecognitionId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."RecognitionEvents"
    ADD CONSTRAINT "FK_RecognitionEvents_Recognitions_RecognitionId" FOREIGN KEY ("RecognitionId") REFERENCES public."Recognitions"("Id") ON DELETE RESTRICT;


--
-- TOC entry 3016 (class 2606 OID 425805)
-- Name: Recognitions FK_Recognitions_RecognitionTypes_RecognitionTypeId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Recognitions"
    ADD CONSTRAINT "FK_Recognitions_RecognitionTypes_RecognitionTypeId" FOREIGN KEY ("RecognitionTypeId") REFERENCES public."RecognitionTypes"("Id") ON DELETE CASCADE;


--
-- TOC entry 3017 (class 2606 OID 425810)
-- Name: Recognitions FK_Recognitions_Users_UserId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Recognitions"
    ADD CONSTRAINT "FK_Recognitions_Users_UserId" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") ON DELETE RESTRICT;


--
-- TOC entry 3020 (class 2606 OID 425849)
-- Name: TaskObjectifs FK_TaskObjectifs_Objectfs_ObjectifId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."TaskObjectifs"
    ADD CONSTRAINT "FK_TaskObjectifs_Objectfs_ObjectifId" FOREIGN KEY ("ObjectifId") REFERENCES public."Objectfs"("Id") ON DELETE CASCADE;


--
-- TOC entry 3021 (class 2606 OID 425854)
-- Name: TaskObjectifs FK_TaskObjectifs_Tasks_TaskId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."TaskObjectifs"
    ADD CONSTRAINT "FK_TaskObjectifs_Tasks_TaskId" FOREIGN KEY ("TaskId") REFERENCES public."Tasks"("Id") ON DELETE CASCADE;


--
-- TOC entry 3012 (class 2606 OID 425753)
-- Name: Tasks FK_Tasks_Skills_SkillId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Tasks"
    ADD CONSTRAINT "FK_Tasks_Skills_SkillId" FOREIGN KEY ("SkillId") REFERENCES public."Skills"("Id") ON DELETE CASCADE;


--
-- TOC entry 3018 (class 2606 OID 425823)
-- Name: UserForgetPasswords FK_UserForgetPasswords_Users_UserId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."UserForgetPasswords"
    ADD CONSTRAINT "FK_UserForgetPasswords_Users_UserId" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") ON DELETE CASCADE;


--
-- TOC entry 3029 (class 2606 OID 425942)
-- Name: UsersAuth FK_UsersAuth_UserForgetPasswords_UserForgetPasswordId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."UsersAuth"
    ADD CONSTRAINT "FK_UsersAuth_UserForgetPasswords_UserForgetPasswordId" FOREIGN KEY ("UserForgetPasswordId") REFERENCES public."UserForgetPasswords"("Id") ON DELETE RESTRICT;


--
-- TOC entry 3030 (class 2606 OID 425947)
-- Name: UsersAuth FK_UsersAuth_Users_UserId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."UsersAuth"
    ADD CONSTRAINT "FK_UsersAuth_Users_UserId" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") ON DELETE CASCADE;


--
-- TOC entry 3011 (class 2606 OID 425740)
-- Name: Users FK_Users_Users_UserId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "FK_Users_Users_UserId" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") ON DELETE RESTRICT;


--
-- TOC entry 3022 (class 2606 OID 425867)
-- Name: WorkFlows FK_WorkFlows_Objectfs_ObjectfId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."WorkFlows"
    ADD CONSTRAINT "FK_WorkFlows_Objectfs_ObjectfId" FOREIGN KEY ("ObjectfId") REFERENCES public."Objectfs"("Id") ON DELETE CASCADE;


--
-- TOC entry 3023 (class 2606 OID 425872)
-- Name: WorkFlows FK_WorkFlows_Stauts_StautId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."WorkFlows"
    ADD CONSTRAINT "FK_WorkFlows_Stauts_StautId" FOREIGN KEY ("StautId") REFERENCES public."Stauts"("Id") ON DELETE RESTRICT;


-- Completed on 2022-06-02 15:07:03

--
-- PostgreSQL database dump complete
--
