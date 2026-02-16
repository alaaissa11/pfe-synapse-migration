--
-- PostgreSQL database dump
--

-- Dumped from database version 11.2
-- Dumped by pg_dump version 11.2

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: 
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: 
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA public;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


SET default_tablespace = '';

SET default_with_oids = false;

--
-- Name: Badges; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Badges" (
    "Id" uuid NOT NULL,
    "IdSkill" uuid NOT NULL,
    "IdUser" uuid NOT NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);


ALTER TABLE public."Badges" OWNER TO postgres;

--
-- Name: CollectedPoints; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."CollectedPoints" (
    "Id" uuid NOT NULL,
    "SenderId" uuid NOT NULL,
    "RecepiantId" uuid NOT NULL,
    "PointId" uuid,
    "PointsNumber" integer NOT NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);


ALTER TABLE public."CollectedPoints" OWNER TO postgres;

--
-- Name: CommentaireObjectifs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."CommentaireObjectifs" (
    "Id" uuid NOT NULL,
    "Description" text,
    "ObjectfId" uuid,
    "WriterId" uuid,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);


ALTER TABLE public."CommentaireObjectifs" OWNER TO postgres;

--
-- Name: DemandeGiftShops; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."DemandeGiftShops" (
    "Id" uuid NOT NULL,
    "UserId" uuid NOT NULL,
    "GiftShopId" uuid NOT NULL,
    "Quantity" text,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);


ALTER TABLE public."DemandeGiftShops" OWNER TO postgres;

--
-- Name: Departments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Departments" (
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


ALTER TABLE public."Departments" OWNER TO postgres;

--
-- Name: Devices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Devices" (
    "Id" uuid NOT NULL,
    "Token" text,
    "UserAuthId" uuid NOT NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);


ALTER TABLE public."Devices" OWNER TO postgres;

--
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


ALTER TABLE public."EventTypes" OWNER TO postgres;

--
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


ALTER TABLE public."Files" OWNER TO postgres;

--
-- Name: Functions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Functions" (
    "Id" uuid NOT NULL,
    "Description" text,
    "ResponsabiltyLevel" integer NOT NULL,
    "DepartmentId" uuid,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);


ALTER TABLE public."Functions" OWNER TO postgres;

--
-- Name: GiftShops; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."GiftShops" (
    "Id" uuid NOT NULL,
    "Libelle" text,
    "Icon" text,
    "Point" integer NOT NULL,
    "Deadline" timestamp with time zone,
    "Quantity" text,
    "IsDeleted" boolean NOT NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);


ALTER TABLE public."GiftShops" OWNER TO postgres;

--
-- Name: GiftedPoints; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."GiftedPoints" (
    "Id" uuid NOT NULL,
    "SenderID" uuid,
    "RecepientID" uuid,
    "PointsNumber" integer NOT NULL,
    "PointId" uuid,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);


ALTER TABLE public."GiftedPoints" OWNER TO postgres;

--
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


ALTER TABLE public."GivebalePoints" OWNER TO postgres;

--
-- Name: Icones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Icones" (
    "Id" uuid NOT NULL,
    "Name" text,
    "IconeName" text,
    "Type" text,
    "Path" text,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);


ALTER TABLE public."Icones" OWNER TO postgres;

--
-- Name: Notifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Notifications" (
    "Id" uuid NOT NULL,
    "Title" text,
    "Libelle" text,
    "UserId" uuid,
    "Seen" boolean NOT NULL,
    "IsPushed" boolean NOT NULL,
    "Type" text,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);


ALTER TABLE public."Notifications" OWNER TO postgres;

--
-- Name: Objectfs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Objectfs" (
    "Id" uuid NOT NULL,
    "Description" text,
    "Note" text,
    "Points" text,
    "Comment" text,
    "IsClosed" boolean NOT NULL,
    "DeadLine" text,
    "Badge" boolean NOT NULL,
    "Libelle" text,
    "Nom" text,
    "UserId" uuid,
    "UserSenderId" uuid,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);


ALTER TABLE public."Objectfs" OWNER TO postgres;

--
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


ALTER TABLE public."Points" OWNER TO postgres;

--
-- Name: RecognitionEvents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."RecognitionEvents" (
    "Id" uuid NOT NULL,
    "RecognitionId" uuid,
    "CommentMessage" text,
    "EventTypeId" uuid,
    "Sender" uuid,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);


ALTER TABLE public."RecognitionEvents" OWNER TO postgres;

--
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


ALTER TABLE public."RecognitionTypes" OWNER TO postgres;

--
-- Name: Recognitions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Recognitions" (
    "Id" uuid NOT NULL,
    "CodeRecognition" uuid NOT NULL,
    "Visible" boolean NOT NULL,
    "PointsNumber" integer NOT NULL,
    "Message" text,
    "UserId" uuid,
    "SenderId" uuid,
    "RecognitionTypeId" uuid NOT NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);


ALTER TABLE public."Recognitions" OWNER TO postgres;

--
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


ALTER TABLE public."Skills" OWNER TO postgres;

--
-- Name: StatusDemandes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."StatusDemandes" (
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


ALTER TABLE public."StatusDemandes" OWNER TO postgres;

--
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


ALTER TABLE public."Stauts" OWNER TO postgres;

--
-- Name: TaskObjectifs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."TaskObjectifs" (
    "Id" uuid NOT NULL,
    "TaskId" uuid NOT NULL,
    "ObjectifId" uuid NOT NULL,
    "Done" boolean NOT NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);


ALTER TABLE public."TaskObjectifs" OWNER TO postgres;

--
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


ALTER TABLE public."Tasks" OWNER TO postgres;

--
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


ALTER TABLE public."UserForgetPasswords" OWNER TO postgres;

--
-- Name: Users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Users" (
    "Id" uuid NOT NULL,
    "Nom" text,
    "Prenom" text,
    "PhotoProfile" text,
    "Bio" text,
    "PhoneNumber" text,
    "FunctionId" uuid,
    "UserId" uuid,
    "StartMute" timestamp with time zone,
    "EndMute" timestamp with time zone,
    "IsDeleted" boolean NOT NULL,
    "DeletedDate" timestamp with time zone,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);


ALTER TABLE public."Users" OWNER TO postgres;

--
-- Name: UsersAuth; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."UsersAuth" (
    "Id" uuid NOT NULL,
    "Email" text,
    "Password" text,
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


ALTER TABLE public."UsersAuth" OWNER TO postgres;

--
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


ALTER TABLE public."WorkFlows" OWNER TO postgres;

--
-- Name: WorkflowDemandes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."WorkflowDemandes" (
    "Id" uuid NOT NULL,
    "DemandeGiftShopId" uuid NOT NULL,
    "StatusDemandeId" uuid NOT NULL,
    "CreatedDate" timestamp with time zone NOT NULL,
    "CreatedBy" text,
    "CreatedById" text,
    "ModifiedDate" timestamp with time zone,
    "ModifiedBy" text,
    "ModifiedById" text
);


ALTER TABLE public."WorkflowDemandes" OWNER TO postgres;

--
-- Name: __EFMigrationsHistory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."__EFMigrationsHistory" (
    "MigrationId" character varying(150) NOT NULL,
    "ProductVersion" character varying(32) NOT NULL
);


ALTER TABLE public."__EFMigrationsHistory" OWNER TO postgres;

--
-- Data for Name: Badges; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Badges" ("Id", "IdSkill", "IdUser", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
a76f8d92-7e8a-4b25-b8c8-f6af125abe26	c4e80715-ac05-418e-a984-c15174febad7	0166e121-c09d-4033-8531-5475927e646d	2025-07-13 04:07:58.573794+00	system	system-id	\N	\N	\N
\.


--
-- Data for Name: CollectedPoints; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."CollectedPoints" ("Id", "SenderId", "RecepiantId", "PointId", "PointsNumber", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
43a5857f-4609-48d1-afe9-c3b6ebddf72b	00000000-0000-0000-0000-000000000000	95bef1de-62e9-4f41-905c-319d73d778e3	fedabf56-00b5-4e25-9f12-e70b4e025498	-12	2025-03-28 22:12:40.114336+00	\N	\N	\N	\N	\N
b0d9e763-ff47-40ca-b3f5-6fe43040e46d	00000000-0000-0000-0000-000000000000	95bef1de-62e9-4f41-905c-319d73d778e3	fedabf56-00b5-4e25-9f12-e70b4e025498	-12	2025-03-28 22:14:41.028141+00	\N	\N	\N	\N	\N
e65fcbc8-2e61-4655-bf13-36b937d0e2f8	00000000-0000-0000-0000-000000000000	95bef1de-62e9-4f41-905c-319d73d778e3	fedabf56-00b5-4e25-9f12-e70b4e025498	-12	2025-03-28 22:14:42.080753+00	\N	\N	\N	\N	\N
12c032c5-c995-45d6-a4bf-bcfe4e80a52a	00000000-0000-0000-0000-000000000000	ba6164f6-bc7c-403c-aee6-3527b62e49a1	2456f087-f9c0-47f8-b0d6-b6df36bb3d23	-144	2025-04-19 23:00:26.948329+00	\N	\N	\N	\N	\N
4fac1843-dc7a-4068-863c-3eb3a35b7f9c	00000000-0000-0000-0000-000000000000	ba6164f6-bc7c-403c-aee6-3527b62e49a1	2456f087-f9c0-47f8-b0d6-b6df36bb3d23	-144	2025-04-19 23:07:23.760197+00	\N	\N	\N	\N	\N
842ee451-92e9-4b11-b2ac-d35afadcd156	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	95f876a4-f978-48a7-a039-64e9e7827650	45a2e91b-0fe3-4d43-9b26-e61af592702a	86	2025-07-14 12:08:12.933395+00	\N	\N	\N	\N	\N
4dc49fe8-497d-45e0-a92f-623d07580ea3	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	95f876a4-f978-48a7-a039-64e9e7827650	45a2e91b-0fe3-4d43-9b26-e61af592702a	10	2025-07-14 12:16:07.489595+00	\N	\N	\N	\N	\N
6c93b516-12ad-4c0f-899d-6f24a9e4af6d	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	95f876a4-f978-48a7-a039-64e9e7827650	45a2e91b-0fe3-4d43-9b26-e61af592702a	10	2025-07-14 12:27:38.923434+00	\N	\N	\N	\N	\N
f768a10e-2c12-4bac-bf6f-84cb60c1a7cf	a39f0509-5c18-4a9e-9716-57dabc9678e1	95bef1de-62e9-4f41-905c-319d73d778e3	fedabf56-00b5-4e25-9f12-e70b4e025498	2077	2025-07-14 12:30:17.272753+00	\N	\N	\N	\N	\N
01dae791-3dc0-4869-9918-12c2cf2965a9	a39f0509-5c18-4a9e-9716-57dabc9678e1	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	76db7bb0-19b9-46af-a6ae-7141b50e6c6e	3590	2025-07-14 16:18:08.08366+00	\N	\N	\N	\N	\N
c1b15a4b-ff74-4042-b2d1-6a4e862c9970	a39f0509-5c18-4a9e-9716-57dabc9678e1	36473018-38cd-405c-bf1a-537e38922a18	23c14964-c60e-4f8f-a3ee-41b68cd10cb3	116	2025-07-17 13:48:58.983936+00	\N	\N	\N	\N	\N
ff62b9a1-1c62-4b65-8841-73b5e8769357	a39f0509-5c18-4a9e-9716-57dabc9678e1	95bef1de-62e9-4f41-905c-319d73d778e3	fedabf56-00b5-4e25-9f12-e70b4e025498	2843	2025-07-26 15:51:25.917324+00	\N	\N	\N	\N	\N
d490aa4f-8827-49b0-ae12-e048359ffaf5	a39f0509-5c18-4a9e-9716-57dabc9678e1	36473018-38cd-405c-bf1a-537e38922a18	23c14964-c60e-4f8f-a3ee-41b68cd10cb3	2389	2025-07-29 09:37:33.047212+00	\N	\N	\N	\N	\N
ec0cf05d-2445-41d1-98cb-d0165438443b	a39f0509-5c18-4a9e-9716-57dabc9678e1	d9a96605-6601-41de-9932-783e6cc140bf	e03f30d2-6114-4026-8143-0dfb71b95141	2684	2025-08-07 17:03:12.372909+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: CommentaireObjectifs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."CommentaireObjectifs" ("Id", "Description", "ObjectfId", "WriterId", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
c63d5a63-2710-4474-82d2-122c3f85c151	Très bon travail ! Tu as bien atteint l'objectif 👍	eee32fce-9a74-4d5c-b10d-4acbcc8867be	36473018-38cd-405c-bf1a-537e38922a18	2025-04-20 22:20:42.418892+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: DemandeGiftShops; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."DemandeGiftShops" ("Id", "UserId", "GiftShopId", "Quantity", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
e7b5e34d-0d02-48a6-a3b2-5c61e26db0af	36473018-38cd-405c-bf1a-537e38922a18	d321a0cc-189c-43b7-853c-d6965e2fc796	11	2025-03-27 20:56:30.073398+00	\N	\N	\N	\N	\N
c5f87a5b-101f-4c3d-b5bc-e68b77768c95	95bef1de-62e9-4f41-905c-319d73d778e3	d321a0cc-189c-43b7-853c-d6965e2fc796	3	2025-03-28 10:26:57.505686+00	\N	\N	\N	\N	\N
d5f1d9eb-588b-43b2-b2f8-0a0f5191a747	ba6164f6-bc7c-403c-aee6-3527b62e49a1	0d1a0720-653d-4c3e-9251-be6168515df4	12	2025-04-19 17:07:56.807747+00	\N	\N	\N	\N	\N
094a17e8-21e2-4771-a6de-420eae7e012d	ba6164f6-bc7c-403c-aee6-3527b62e49a1	e0369c61-948a-4b89-b25a-f4c9ab14ee26	7	2025-04-29 17:02:05.949536+00	\N	\N	\N	\N	\N
98807aca-70b3-4f7b-b1a0-fc653bd44b9c	a39f0509-5c18-4a9e-9716-57dabc9678e1	d321a0cc-189c-43b7-853c-d6965e2fc796	1	2025-07-26 14:33:12.046379+00	\N	\N	\N	\N	\N
c01b693e-315b-45c1-ae1e-7fd1a223184c	a39f0509-5c18-4a9e-9716-57dabc9678e1	0d1a0720-653d-4c3e-9251-be6168515df4	1	2025-07-26 14:36:56.381093+00	\N	\N	\N	\N	\N
10586032-d83a-45b1-a6be-78f21cb1de88	a39f0509-5c18-4a9e-9716-57dabc9678e1	66a77a19-f42f-40c9-9c80-9c0a5102b4b1	1	2025-07-26 15:52:00.393656+00	\N	\N	\N	\N	\N
f783ff64-c12e-4b76-b39c-04843f4c4d63	a39f0509-5c18-4a9e-9716-57dabc9678e1	0d1a0720-653d-4c3e-9251-be6168515df4	1	2025-07-29 09:38:13.090537+00	\N	\N	\N	\N	\N
f558fff8-5a73-4c82-84f7-32efd6b2acc5	a39f0509-5c18-4a9e-9716-57dabc9678e1	2c8a4e1b-cf6f-4fd8-9333-4a857b18e285	1	2025-07-29 13:27:57.546576+00	\N	\N	\N	\N	\N
cb2686fb-61b4-4772-a06f-5da6819c7c36	a39f0509-5c18-4a9e-9716-57dabc9678e1	0d1a0720-653d-4c3e-9251-be6168515df4	1	2025-08-07 17:04:26.508706+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: Departments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Departments" ("Id", "Code", "Libelle", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
fdfbe5bd-0d43-41f5-965d-4f520223ad14	string	string	2025-02-28 15:56:12.216691+00	\N	\N	\N	\N	\N
4670566d-1874-4049-bfe1-794240969f29	string	BO34	2025-03-01 22:38:09.734563+00	\N	\N	\N	\N	\N
c68ce3b5-abc7-46e2-9243-c29f13bceaaa	string	string	2025-03-01 22:40:54.404859+00	\N	\N	\N	\N	\N
fb685fec-b926-4bb2-8a6b-c91a8603de36	Admin	Administration	2025-03-14 05:29:23.267794+00	\N	\N	\N	\N	\N
ac9dae22-8b75-4d16-9d72-693e2b507b6b	Admin	Administration	2025-03-14 05:31:12.235699+00	\N	\N	\N	\N	\N
8df8d604-04df-49aa-9e21-180f51645e17	string	string	2025-03-14 22:01:05.044907+00	\N	\N	\N	\N	\N
20c146a9-7201-4cd8-b798-77970ec1dcca	B04	department de stage	2025-04-29 17:40:21.001797+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: Devices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Devices" ("Id", "Token", "UserAuthId", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
42d31568-9db0-44cc-b2b7-9566ea6ac101	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJhaXNzYWFsYTUyQGdtYWlsLmNvbSIsIlJlc3BvbnNhYmlsaXR5TGV2ZWwiOiIwIiwianRpIjoiMDhlMDE4MjMtMDE5Yi00NDY3LTg0NGQtYWRmZmVlZDBmNjYzIiwiZXhwIjoxNzQ0MTM3NTQ1LCJpc3MiOiJodHRwOi8vbG9jYWxob3N0OjQyMDAiLCJhdWQiOiJodHRwOi8vbG9jYWxob3N0OjQyMDAifQ.proJPkyklb0J_5sWvv4CuwAUN_NsEBWSUccqe_boBgc	7b89440b-a2c0-4ef8-b3ec-19ba396e08e4	2025-04-08 18:09:56.474876+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: EventTypes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."EventTypes" ("Id", "Code", "Libelle", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
11111111-1111-1111-1111-111111111111	L	Like	2025-07-14 12:27:22.797671+00	system	\N	\N	\N	\N
22222222-2222-2222-2222-222222222222	C	Comment	2025-07-14 12:27:22.797671+00	system	\N	\N	\N	\N
\.


--
-- Data for Name: Files; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Files" ("Id", "FilePath", "RecognitionId", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
49ba1c68-e748-4546-b275-32ddf1c7cc66	/LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/RECS/49ba1c68-e748-4546-b275-32ddf1c7cc66.png	18a1abc8-035b-4bf6-83c0-07d9f9062997	2025-07-14 12:08:12.933399+00	\N	\N	\N	\N	\N
121d3ccd-e508-44e3-826e-1f7bc8128fe0	/LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/RECS/121d3ccd-e508-44e3-826e-1f7bc8128fe0.png	3fb94cb2-f8b8-4632-82d5-ebde24b5ab71	2025-07-14 12:16:07.489596+00	\N	\N	\N	\N	\N
dce55464-8a8a-4890-a7ad-4f0c45f06f74	/LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/RECS/dce55464-8a8a-4890-a7ad-4f0c45f06f74.png	5cd8bb1a-2527-49a0-a337-5359c100445e	2025-07-14 12:27:38.923435+00	\N	\N	\N	\N	\N
da036cc9-7a83-4eaf-8cc1-7137a9f64031	/LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/RECS/da036cc9-7a83-4eaf-8cc1-7137a9f64031.jpg	0a464e35-caec-41e3-b2ec-bbdec3757df5	2025-07-14 12:30:17.272754+00	\N	\N	\N	\N	\N
ca19e3f1-d1e0-4eb8-9dbd-0ec27bc8aa94	/LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/RECS/ca19e3f1-d1e0-4eb8-9dbd-0ec27bc8aa94.jpg	5ff90b47-07f7-44f1-91e5-a912f3170c80	2025-07-14 16:18:08.083676+00	\N	\N	\N	\N	\N
d09434c4-dd39-41bc-aaf7-01c095b74674	/LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/RECS/d09434c4-dd39-41bc-aaf7-01c095b74674.jpg	fe67dbd9-499d-4d19-ae9e-b00e4b67bec3	2025-08-07 17:03:12.372913+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: Functions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Functions" ("Id", "Description", "ResponsabiltyLevel", "DepartmentId", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
6d20066f-4af1-4e21-9ea0-4dd7e70edb40	string	0	c68ce3b5-abc7-46e2-9243-c29f13bceaaa	2025-03-01 22:40:54.404874+00	\N	\N	\N	\N	\N
ec981ad9-7f0f-4fa3-8cfc-b4b15d2d0cc5	alaaissa	11	4670566d-1874-4049-bfe1-794240969f29	2025-03-02 23:46:28.164436+00	\N	\N	\N	\N	\N
438b2242-6b09-4063-91f5-11261272ca06	Super Admin	0	fb685fec-b926-4bb2-8a6b-c91a8603de36	2025-03-14 05:29:23.267879+00	\N	\N	\N	\N	\N
a38d319f-b03a-4ab7-8a95-3d645fb6d235	Super Admin	0	ac9dae22-8b75-4d16-9d72-693e2b507b6b	2025-03-14 05:31:12.235719+00	\N	\N	\N	\N	\N
1e03ddaf-d9e9-4ee6-98c4-28f5cc86f1cb	string	0	8df8d604-04df-49aa-9e21-180f51645e17	2025-03-14 22:01:05.045123+00	\N	\N	\N	\N	\N
ccd08808-4f2d-4a93-a47b-ae363fecd15b	samirhn	0	c68ce3b5-abc7-46e2-9243-c29f13bceaaa	2025-03-14 23:37:19.435363+00	\N	\N	\N	\N	\N
32b4e846-58b5-410a-88b5-885bc8b4ec06	manager	2	ac9dae22-8b75-4d16-9d72-693e2b507b6b	2025-04-15 16:22:24.76912+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: GiftShops; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."GiftShops" ("Id", "Libelle", "Icon", "Point", "Deadline", "Quantity", "IsDeleted", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
5ad4c846-b0fb-4621-869d-28193badaca4	jjjj	hhhh	12	2020-07-11 23:00:00+00	11	f	2025-03-24 23:26:34.889961+00	\N	\N	\N	\N	\N
1e450c7e-71b6-4e0b-b55e-0da4915573f2	jjjj	hhhh	12	2020-07-11 23:00:00+00	11	f	2025-03-24 23:32:42.057195+00	\N	\N	\N	\N	\N
cd9b0acb-b23d-4921-9dc5-038d6bee0e5a	jjjj	hhhh	12	2020-07-11 23:00:00+00	11	f	2025-03-24 23:33:37.426547+00	\N	\N	\N	\N	\N
c65a345b-61d1-4ed6-8ec7-6481657435b9	jjjj	hhhhhhhlll	12	2020-07-11 23:00:00+00	11	f	2025-03-24 23:46:20.802733+00	\N	\N	\N	\N	\N
e0369c61-948a-4b89-b25a-f4c9ab14ee26	jjjj	hhhhhhhlll	12	2020-07-11 23:00:00+00	11	f	2025-03-24 23:47:18.80995+00	\N	\N	\N	\N	\N
a964946c-3d52-43b5-89dd-8f075e23991a	nn	jjjj	23	2001-08-11 23:00:00+00	121	f	2025-03-25 00:50:36.590562+00	\N	\N	\N	\N	\N
d16412f6-491a-422f-9e53-6a98ce70d46e	ffbf	dfc	12	1303-09-11 23:00:00+00	23	f	2025-03-25 01:05:57.087188+00	\N	\N	\N	\N	\N
7d6c32b3-18ad-4575-a0fa-efba97d67120	jjjj	hhhhhhhlll	12	2020-07-11 23:00:00+00	11	f	2025-03-25 05:40:36.946368+00	\N	\N	\N	\N	\N
8286d235-e86f-4460-bbe9-cbc6e526c454	jjjj	hhhhhhhlll	12	2020-07-11 23:00:00+00	11	f	2025-03-25 20:37:46.727055+00	\N	\N	\N	\N	\N
0a8d8772-1708-436b-b098-432cacbd138c	jjjj	hhhhhhhlll	12	2020-07-11 23:00:00+00	11	f	2025-03-26 13:08:33.104907+00	\N	\N	\N	\N	\N
f5f861ea-41b6-43b9-80f3-061f3827233a	jjjj	hhhhhhhlll	12	2020-07-11 23:00:00+00	11	f	2025-03-26 13:12:23.092787+00	\N	\N	\N	\N	\N
22ceb652-8202-4da6-8881-bde74a440efb	jjjj	hhhhhhhlll	12	2020-07-11 23:00:00+00	11	f	2025-03-26 13:14:48.802375+00	\N	\N	\N	\N	\N
37c224cd-0abd-4b02-bb19-d1dfb6307e2d	jjjj	hhhhhhhlll	12	2020-07-11 23:00:00+00	11	f	2025-03-26 13:29:18.675542+00	\N	\N	\N	\N	\N
a62f6261-01c0-4739-afd4-a9c425470864	jjjj	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/a62f6261-01c0-4739-afd4-a9c425470864.pdf	12	2020-07-11 23:00:00+00	11	f	2025-03-26 13:33:45.08809+00	\N	\N	2025-03-26 13:33:47.273477+00	\N	\N
f79f0164-bd8d-4ec8-be1f-7a6cc00c8225	alaahmed	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/f79f0164-bd8d-4ec8-be1f-7a6cc00c8225.pdf	12	2022-09-11 23:00:00+00	23	f	2025-03-26 21:54:02.884346+00	\N	\N	2025-03-26 21:54:03.360522+00	\N	\N
0cc4e365-281e-4ea3-a156-5151520e4002	LOLO	\N	12	1990-08-12 23:00:00+00	45	t	2025-03-26 22:12:10.446512+00	\N	\N	2025-03-26 22:15:34.745617+00	\N	\N
3eaad8e4-4b51-40eb-8ddc-92bb76c3a1ac	huio	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/3eaad8e4-4b51-40eb-8ddc-92bb76c3a1ac.pdf	1211	2021-09-11 23:00:00+00	43	f	2025-03-26 22:26:57.839695+00	\N	\N	2025-03-26 22:26:57.883459+00	\N	\N
a261b626-d038-410f-8d5f-a99bd00752b9	huio	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/a261b626-d038-410f-8d5f-a99bd00752b9.pdf	1211	2021-09-11 23:00:00+00	43	f	2025-03-26 22:26:59.947262+00	\N	\N	2025-03-26 22:26:59.997109+00	\N	\N
125fed9d-e1a9-457b-8500-a1df20b22152	popop	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/125fed9d-e1a9-457b-8500-a1df20b22152.pdf	121	2020-09-11 23:00:00+00	12	f	2025-03-26 22:34:39.596192+00	\N	\N	2025-03-26 22:34:41.593254+00	\N	\N
9e2cf10b-13a6-4426-8b5e-2986cb9fd164	KOKO	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/9e2cf10b-13a6-4426-8b5e-2986cb9fd164.pdf	78	2001-03-10 23:00:00+00	12	f	2025-03-26 22:51:12.641036+00	\N	\N	2025-03-26 22:51:14.66209+00	\N	\N
272cf038-935d-4e7a-adbd-2be2345f581a	moniaa	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/272cf038-935d-4e7a-adbd-2be2345f581a.pdf	10	2028-09-10 23:00:00+00	5	f	2025-03-28 11:03:43.622091+00	\N	\N	2025-03-28 11:03:44.204073+00	\N	\N
2c8a4e1b-cf6f-4fd8-9333-4a857b18e285	youssef	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/2c8a4e1b-cf6f-4fd8-9333-4a857b18e285.png	24	2025-09-11 23:00:00+00	111	f	2025-04-19 16:48:52.255013+00	\N	\N	2025-04-19 16:48:52.773551+00	\N	\N
d321a0cc-189c-43b7-853c-d6965e2fc796	ZARA	\N	3	2027-08-11 23:00:00+00	15	f	2025-03-27 20:39:42.888636+00	\N	\N	2025-04-19 23:48:23.426598+00	\N	\N
0d1a0720-653d-4c3e-9251-be6168515df4	Louis vuitton	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/0d1a0720-653d-4c3e-9251-be6168515df4.pdf	8	2026-08-11 23:00:00+00	13	f	2025-03-24 22:39:13.042011+00	\N	\N	2025-04-19 23:52:46.334303+00	\N	\N
66a77a19-f42f-40c9-9c80-9c0a5102b4b1	icon modifié	\N	12	2026-09-11 23:00:00+00	10	f	2025-04-29 16:53:50.368445+00	\N	\N	2025-04-29 16:55:43.030429+00	\N	\N
\.


--
-- Data for Name: GiftedPoints; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."GiftedPoints" ("Id", "SenderID", "RecepientID", "PointsNumber", "PointId", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
8b8eb16a-e0ee-44be-82c2-66733e7986fc	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	95f876a4-f978-48a7-a039-64e9e7827650	-86	76db7bb0-19b9-46af-a6ae-7141b50e6c6e	2025-07-14 12:08:12.933385+00	\N	\N	\N	\N	\N
d6629165-df22-4a41-90a3-73c7c94e313e	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	95f876a4-f978-48a7-a039-64e9e7827650	-10	76db7bb0-19b9-46af-a6ae-7141b50e6c6e	2025-07-14 12:16:07.489592+00	\N	\N	\N	\N	\N
f14b23e4-761f-4a80-b940-5d9982496e87	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	95f876a4-f978-48a7-a039-64e9e7827650	-10	76db7bb0-19b9-46af-a6ae-7141b50e6c6e	2025-07-14 12:27:38.923431+00	\N	\N	\N	\N	\N
11cec4d0-0a4c-46fe-ab08-c0000f1f09db	a39f0509-5c18-4a9e-9716-57dabc9678e1	95bef1de-62e9-4f41-905c-319d73d778e3	-2077	620d7c6a-f2dd-4376-96db-8736c1313984	2025-07-14 12:30:17.272752+00	\N	\N	\N	\N	\N
99f42c4a-63f4-4206-a897-39b6170a0c20	a39f0509-5c18-4a9e-9716-57dabc9678e1	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	-3590	620d7c6a-f2dd-4376-96db-8736c1313984	2025-07-14 16:18:08.083596+00	\N	\N	\N	\N	\N
6ec010a0-e4f4-44db-bb2a-17f9cc54e723	a39f0509-5c18-4a9e-9716-57dabc9678e1	36473018-38cd-405c-bf1a-537e38922a18	-116	620d7c6a-f2dd-4376-96db-8736c1313984	2025-07-17 13:48:58.983923+00	\N	\N	\N	\N	\N
454f7336-66c1-4f0b-948f-701bea6ab457	a39f0509-5c18-4a9e-9716-57dabc9678e1	95bef1de-62e9-4f41-905c-319d73d778e3	-2843	620d7c6a-f2dd-4376-96db-8736c1313984	2025-07-26 15:51:25.917308+00	\N	\N	\N	\N	\N
562a8e22-63da-4e3f-b74e-13323c4a3e74	a39f0509-5c18-4a9e-9716-57dabc9678e1	36473018-38cd-405c-bf1a-537e38922a18	-2389	620d7c6a-f2dd-4376-96db-8736c1313984	2025-07-29 09:37:33.047197+00	\N	\N	\N	\N	\N
2a2a81f7-8c32-42e7-8a7e-bbbfac8ac6cb	a39f0509-5c18-4a9e-9716-57dabc9678e1	d9a96605-6601-41de-9932-783e6cc140bf	-2684	620d7c6a-f2dd-4376-96db-8736c1313984	2025-08-07 17:03:12.372897+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: GivebalePoints; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."GivebalePoints" ("Id", "NumberPoint", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
eabd7a23-6df3-4768-b283-30413b325f55	1	2025-03-14 23:22:20.522139+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: Icones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Icones" ("Id", "Name", "IconeName", "Type", "Path", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
a62f6261-01c0-4739-afd4-a9c425470864	a62f6261-01c0-4739-afd4-a9c425470864	a62f6261-01c0-4739-afd4-a9c425470864.pdf	G	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/a62f6261-01c0-4739-afd4-a9c425470864.pdf	2025-03-26 13:33:47.254425+00	\N	\N	\N	\N	\N
f79f0164-bd8d-4ec8-be1f-7a6cc00c8225	f79f0164-bd8d-4ec8-be1f-7a6cc00c8225	f79f0164-bd8d-4ec8-be1f-7a6cc00c8225.pdf	G	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/f79f0164-bd8d-4ec8-be1f-7a6cc00c8225.pdf	2025-03-26 21:54:03.343325+00	\N	\N	\N	\N	\N
0cc4e365-281e-4ea3-a156-5151520e4002	0cc4e365-281e-4ea3-a156-5151520e4002	0cc4e365-281e-4ea3-a156-5151520e4002.pdf	G	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/0cc4e365-281e-4ea3-a156-5151520e4002.pdf	2025-03-26 22:12:12.408585+00	\N	\N	\N	\N	\N
3eaad8e4-4b51-40eb-8ddc-92bb76c3a1ac	3eaad8e4-4b51-40eb-8ddc-92bb76c3a1ac	3eaad8e4-4b51-40eb-8ddc-92bb76c3a1ac.pdf	G	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/3eaad8e4-4b51-40eb-8ddc-92bb76c3a1ac.pdf	2025-03-26 22:26:57.873618+00	\N	\N	\N	\N	\N
a261b626-d038-410f-8d5f-a99bd00752b9	a261b626-d038-410f-8d5f-a99bd00752b9	a261b626-d038-410f-8d5f-a99bd00752b9.pdf	G	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/a261b626-d038-410f-8d5f-a99bd00752b9.pdf	2025-03-26 22:26:59.985283+00	\N	\N	\N	\N	\N
125fed9d-e1a9-457b-8500-a1df20b22152	125fed9d-e1a9-457b-8500-a1df20b22152	125fed9d-e1a9-457b-8500-a1df20b22152.pdf	G	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/125fed9d-e1a9-457b-8500-a1df20b22152.pdf	2025-03-26 22:34:41.578248+00	\N	\N	\N	\N	\N
9e2cf10b-13a6-4426-8b5e-2986cb9fd164	9e2cf10b-13a6-4426-8b5e-2986cb9fd164	9e2cf10b-13a6-4426-8b5e-2986cb9fd164.pdf	G	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/9e2cf10b-13a6-4426-8b5e-2986cb9fd164.pdf	2025-03-26 22:51:14.647633+00	\N	\N	\N	\N	\N
d321a0cc-189c-43b7-853c-d6965e2fc796	d321a0cc-189c-43b7-853c-d6965e2fc796	d321a0cc-189c-43b7-853c-d6965e2fc796.pdf	G	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/d321a0cc-189c-43b7-853c-d6965e2fc796.pdf	2025-03-27 20:39:43.128438+00	\N	\N	\N	\N	\N
272cf038-935d-4e7a-adbd-2be2345f581a	272cf038-935d-4e7a-adbd-2be2345f581a	272cf038-935d-4e7a-adbd-2be2345f581a.pdf	G	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/272cf038-935d-4e7a-adbd-2be2345f581a.pdf	2025-03-28 11:03:44.186284+00	\N	\N	\N	\N	\N
704ceed4-0687-404b-bd4d-a351ab34e33e	\N	13a218ad-a833-4ada-be60-49b7691a4ae4.png	\N	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/13a218ad-a833-4ada-be60-49b7691a4ae4.png	2025-03-30 22:33:29.785521+00	\N	\N	\N	\N	\N
f8042bb3-1353-41de-9e31-7f665807b956	\N	3c6f59b0-1841-4853-a893-57efa0853330.png	\N	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/3c6f59b0-1841-4853-a893-57efa0853330.png	2025-03-30 22:41:03.927979+00	\N	\N	\N	\N	\N
c95b6773-31c5-40df-9b31-9bcec73c05f5	c95b6773-31c5-40df-9b31-9bcec73c05f5	c95b6773-31c5-40df-9b31-9bcec73c05f5.png	U	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/c95b6773-31c5-40df-9b31-9bcec73c05f5.png	2025-03-31 00:46:05.168655+00	\N	\N	\N	\N	\N
22aa7197-a5f5-4285-b317-455139c84509	22aa7197-a5f5-4285-b317-455139c84509	22aa7197-a5f5-4285-b317-455139c84509.png	U	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/22aa7197-a5f5-4285-b317-455139c84509.png	2025-03-31 00:47:53.990613+00	\N	\N	\N	\N	\N
d7caf804-4da8-40b7-b6bc-a90db8be361c	d7caf804-4da8-40b7-b6bc-a90db8be361c	d7caf804-4da8-40b7-b6bc-a90db8be361c.png	C	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/d7caf804-4da8-40b7-b6bc-a90db8be361c.png	2025-04-02 20:40:29.893599+00	\N	\N	\N	\N	\N
36473018-38cd-405c-bf1a-537e38922a18	36473018-38cd-405c-bf1a-537e38922a18	36473018-38cd-405c-bf1a-537e38922a18.png	U	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/36473018-38cd-405c-bf1a-537e38922a18.png	2025-04-11 17:12:00.745549+00	\N	\N	\N	\N	\N
95bef1de-62e9-4f41-905c-319d73d778e3	95bef1de-62e9-4f41-905c-319d73d778e3	95bef1de-62e9-4f41-905c-319d73d778e3.jpeg	U	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/95bef1de-62e9-4f41-905c-319d73d778e3.jpeg	2025-04-11 17:26:36.174086+00	\N	\N	\N	\N	\N
a652527e-0cf2-4295-b887-54b9ce0f605b	a652527e-0cf2-4295-b887-54b9ce0f605b	a652527e-0cf2-4295-b887-54b9ce0f605b.jpg	U	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/a652527e-0cf2-4295-b887-54b9ce0f605b.jpg	2025-04-11 17:35:39.496363+00	\N	\N	\N	\N	\N
d9a96605-6601-41de-9932-783e6cc140bf	d9a96605-6601-41de-9932-783e6cc140bf	d9a96605-6601-41de-9932-783e6cc140bf.png	U	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/d9a96605-6601-41de-9932-783e6cc140bf.png	2025-04-11 17:44:59.341715+00	\N	\N	\N	\N	\N
2c8a4e1b-cf6f-4fd8-9333-4a857b18e285	2c8a4e1b-cf6f-4fd8-9333-4a857b18e285	2c8a4e1b-cf6f-4fd8-9333-4a857b18e285.png	G	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/2c8a4e1b-cf6f-4fd8-9333-4a857b18e285.png	2025-04-19 16:48:52.66436+00	\N	\N	\N	\N	\N
0d1a0720-653d-4c3e-9251-be6168515df4	0d1a0720-653d-4c3e-9251-be6168515df4	0d1a0720-653d-4c3e-9251-be6168515df4.pdf	G	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/0d1a0720-653d-4c3e-9251-be6168515df4.pdf	2025-04-19 23:52:46.181362+00	\N	\N	\N	\N	\N
5a3c6477-97c1-4b91-ae6c-0a33a138d9b3	5a3c6477-97c1-4b91-ae6c-0a33a138d9b3	5a3c6477-97c1-4b91-ae6c-0a33a138d9b3.png	ADMINK	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/5a3c6477-97c1-4b91-ae6c-0a33a138d9b3.png	2025-04-22 17:38:25.470085+00	\N	\N	\N	\N	\N
5a3c6477-97c1-4b91-ae6c-0a33a138d9c7	5a3c6477-97c1-4b91-ae6c-0a33a138d9c7	5a3c6477-97c1-4b91-ae6c-0a33a138d9c7.png	F	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/5a3c6477-97c1-4b91-ae6c-0a33a138d9c7.png	2025-04-22 18:00:24.111002+00	\N	\N	\N	\N	\N
5a3c6477-97c1-4b91-ae6c-0a33a138d9c1	5a3c6477-97c1-4b91-ae6c-0a33a138d9c1	5a3c6477-97c1-4b91-ae6c-0a33a138d9c1.png	FA	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/5a3c6477-97c1-4b91-ae6c-0a33a138d9c1.png	2025-04-22 18:02:20.569588+00	\N	\N	\N	\N	\N
a39f0509-5c18-4a9e-9716-57dabc9678e1	a39f0509-5c18-4a9e-9716-57dabc9678e1	a39f0509-5c18-4a9e-9716-57dabc9678e1.jpg	U	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/a39f0509-5c18-4a9e-9716-57dabc9678e1.jpg	2025-04-24 16:54:42.961461+00	\N	\N	\N	\N	\N
66a77a19-f42f-40c9-9c80-9c0a5102b4b1	66a77a19-f42f-40c9-9c80-9c0a5102b4b1	66a77a19-f42f-40c9-9c80-9c0a5102b4b1.pdf	G	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/GIFTS/66a77a19-f42f-40c9-9c80-9c0a5102b4b1.pdf	2025-04-29 16:53:50.844455+00	\N	\N	\N	\N	\N
8a2fc6ba-71bb-4c12-aa75-a62150d8668a	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	8a2fc6ba-71bb-4c12-aa75-a62150d8668a.jpg	U	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/8a2fc6ba-71bb-4c12-aa75-a62150d8668a.jpg	2025-07-10 13:40:36.886215+00	\N	\N	\N	\N	\N
8d761e6a-3439-4420-b851-791d3f4ce0e1	c4e80715-ac05-418e-a984-c15174febad7	8d761e6a-3439-4420-b851-791d3f4ce0e1.png	IS	LOCAL/ICONESD/IS/8d761e6a-3439-4420-b851-791d3f4ce0e1.png	2025-07-13 03:50:25.4369+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: Notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Notifications" ("Id", "Title", "Libelle", "UserId", "Seen", "IsPushed", "Type", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
3f48472c-7591-4d04-94e8-2e2b8a83c1f1	\N	Congratulations your gift confirmed .	95bef1de-62e9-4f41-905c-319d73d778e3	f	t	GA	2025-03-28 22:13:57.241125+00	\N	\N	\N	\N	\N
2f365060-add4-44e9-9cc1-50c62ad4475d	\N	Congratulations your gift confirmed .	95bef1de-62e9-4f41-905c-319d73d778e3	f	t	GA	2025-03-28 22:14:42.267345+00	\N	\N	\N	\N	\N
b6391619-7bae-4398-85e9-65d6c9a45630	\N	Congratulations your gift confirmed .	95bef1de-62e9-4f41-905c-319d73d778e3	f	t	GA	2025-03-28 22:15:00.239156+00	\N	\N	\N	\N	\N
6234ab3d-3c4e-4743-82a9-8b016f65860b	\N	A new challenge have been assigned to you by BenAli Ahmed with 1 Task(s) .	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	f	t	G	2025-03-29 23:37:30.84895+00	\N	\N	\N	\N	\N
b1170676-be3a-4cf3-8259-6141325a020a	\N	A new challenge have been assigned to you by aissa moez with 1 Task(s) .	36473018-38cd-405c-bf1a-537e38922a18	f	t	G	2025-03-29 23:42:32.066274+00	\N	\N	\N	\N	\N
9ff9efae-d910-49f3-827d-3ca20f4f5a98	\N	Congratulations your gift confirmed .	ba6164f6-bc7c-403c-aee6-3527b62e49a1	f	t	GA	2025-04-19 23:07:25.384005+00	\N	\N	\N	\N	\N
8167c04c-4a9a-431c-8370-d07c82a183ac	\N	inzaghi simeone submitted the last task in arriver au point final	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	f	t	T	2025-04-20 22:14:05.018853+00	\N	\N	\N	\N	\N
eec33796-16fa-4f69-921d-e6cebe9ff916	\N	inzaghi simeone commented on your recent goal arriver au point final that you gave to him/her	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	f	t	CG	2025-04-20 22:20:43.264535+00	\N	\N	\N	\N	\N
7a212ad0-2351-41f6-97da-dc77382c7eda	\N	Congratulations your gift confirmed .	ba6164f6-bc7c-403c-aee6-3527b62e49a1	t	t	GA	2025-04-19 23:00:30.280922+00	\N	\N	2025-04-20 22:49:09.856167+00	\N	\N
b3aa59aa-b9e2-49b0-8d9d-6bc6f571d3b4	\N	A new challenge have been assigned to you by aissa mohamed with 2 Task(s) .	95bef1de-62e9-4f41-905c-319d73d778e3	f	t	G	2025-04-29 18:57:36.728864+00	\N	\N	\N	\N	\N
ac6c554e-347e-4059-9c21-38e131d6eff6	\N	You Recieved 86 points for Communication from Banitongwa David	95f876a4-f978-48a7-a039-64e9e7827650	f	t	R	2025-07-14 12:08:14.734419+00	\N	\N	\N	\N	\N
39493401-4b7c-414c-b777-09cd38348379	\N	You Recieved 10 points for Communication from Banitongwa David	95f876a4-f978-48a7-a039-64e9e7827650	f	t	R	2025-07-14 12:16:08.159073+00	\N	\N	\N	\N	\N
8995abb4-c0bc-48af-858b-6f9240d0e9a2	\N	Banitongwa David commented on your recent recognition that you have received from Banitongwa David	95f876a4-f978-48a7-a039-64e9e7827650	f	t	C	2025-07-14 12:27:38.910779+00	\N	\N	\N	\N	\N
04260975-5afb-4688-9616-24669b9ec6d1	\N	You Recieved 10 points for Communication from Banitongwa David	95f876a4-f978-48a7-a039-64e9e7827650	f	t	R	2025-07-14 12:27:39.380148+00	\N	\N	\N	\N	\N
04ec4fe9-49c5-4e59-bce2-c9e373a6eab2	\N	chawki farid commented on your recent recognition that you have received from chawki farid	95bef1de-62e9-4f41-905c-319d73d778e3	f	t	C	2025-07-14 12:30:17.265718+00	\N	\N	\N	\N	\N
99d2361b-8369-42ab-a5d3-6d475d51b803	\N	You Recieved 2077 points for Communication from chawki farid	95bef1de-62e9-4f41-905c-319d73d778e3	f	t	R	2025-07-14 12:30:17.625796+00	\N	\N	\N	\N	\N
07a9ce88-f6e0-44c4-8e14-de406023b618	\N	aissa oussema liked your recent recognition that you gave to juliano simeone	a39f0509-5c18-4a9e-9716-57dabc9678e1	f	t	L	2025-07-14 12:33:30.012765+00	\N	\N	\N	\N	\N
d7a930fb-5d9f-45a0-a794-a02d32cb1358	\N	aissa oussema liked your recent recognition that you have received from chawki farid	95bef1de-62e9-4f41-905c-319d73d778e3	f	t	L	2025-07-14 12:33:30.364265+00	\N	\N	\N	\N	\N
09ad0cdb-61e5-494e-9b21-c918333ec499	\N	BenjtgAli Alee liked your recent recognition that you gave to juliano simeone	a39f0509-5c18-4a9e-9716-57dabc9678e1	f	t	L	2025-07-14 12:43:57.978567+00	\N	\N	\N	\N	\N
7acdc44d-2548-4f6c-b810-19c81b1c23b0	\N	BenjtgAli Alee liked your recent recognition that you have received from chawki farid	95bef1de-62e9-4f41-905c-319d73d778e3	f	t	L	2025-07-14 12:43:58.325052+00	\N	\N	\N	\N	\N
aa79067b-7dd6-4ba1-9aaa-0e1fcb270adb	\N	chawki farid commented on your recent recognition that you have received from chawki farid	95bef1de-62e9-4f41-905c-319d73d778e3	f	t	C	2025-07-14 16:15:10.157413+00	\N	\N	\N	\N	\N
cc874ce6-5284-4e82-8c99-acb9bf6052bb	\N	chawki farid commented on your recent recognition that you have received from chawki farid	95bef1de-62e9-4f41-905c-319d73d778e3	f	t	C	2025-07-14 16:15:33.176127+00	\N	\N	\N	\N	\N
2a4f1997-e087-49c0-b065-8a3324f8ac4d	\N	chawki farid commented on your recent recognition that you have received from chawki farid	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	f	t	C	2025-07-14 16:18:07.834039+00	\N	\N	\N	\N	\N
688d942c-c18e-42af-a858-9253a095629f	\N	You Recieved 3590 points for Creativity from chawki farid	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	f	t	R	2025-07-14 16:18:08.780577+00	\N	\N	\N	\N	\N
99d02ef8-5d58-4451-904e-f55c9828c6cd	\N	chawki farid commented on your recent recognition that you gave to Principal Admin	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	f	t	C	2025-07-14 16:18:37.671771+00	\N	\N	\N	\N	\N
a35d43f2-bd7b-44ce-a250-eed105fc5fbd	\N	chawki farid commented on your recent recognition that you have received from Banitongwa David	95f876a4-f978-48a7-a039-64e9e7827650	f	t	C	2025-07-14 16:18:38.14938+00	\N	\N	\N	\N	\N
0aa7ed74-9aaf-4f08-9ff2-630284d71624	\N	bensalem ali commented on your recent recognition that you gave to Banitongwa David	a39f0509-5c18-4a9e-9716-57dabc9678e1	f	t	C	2025-07-14 16:32:19.338375+00	\N	\N	\N	\N	\N
f70a26c4-8868-4806-bb60-db46422a4104	\N	bensalem ali commented on your recent recognition that you have received from chawki farid	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	f	t	C	2025-07-14 16:32:20.081144+00	\N	\N	\N	\N	\N
a89587a6-5319-4f7f-9dd4-ea05604453ef	\N	chawki farid commented on your recent recognition that you have received from chawki farid	36473018-38cd-405c-bf1a-537e38922a18	f	t	C	2025-07-17 13:48:58.931901+00	\N	\N	\N	\N	\N
475caf7b-b373-4f85-a5d8-6a7210c14b51	\N	You Recieved 116 points for Creativity from chawki farid	36473018-38cd-405c-bf1a-537e38922a18	f	t	R	2025-07-17 13:48:59.553315+00	\N	\N	\N	\N	\N
df176ba1-3256-43ff-9930-160082b76ef4	\N	bensalem ali commented on your recent recognition that you gave to inzaghi simeone	a39f0509-5c18-4a9e-9716-57dabc9678e1	f	t	C	2025-07-17 13:51:33.78779+00	\N	\N	\N	\N	\N
88005166-b54b-46a8-8788-6f9b15d3631b	\N	bensalem ali commented on your recent recognition that you have received from chawki farid	36473018-38cd-405c-bf1a-537e38922a18	f	t	C	2025-07-17 13:51:34.269693+00	\N	\N	\N	\N	\N
31788d2e-3bb0-4761-bf7c-4ab67c7cb234	\N	chawki farid commented on your recent recognition that you have received from chawki farid	95bef1de-62e9-4f41-905c-319d73d778e3	f	t	C	2025-07-26 15:51:25.870057+00	\N	\N	\N	\N	\N
0337ded0-a7de-4219-8fed-dddc9825015f	\N	You Recieved 2843 points for Creativity from chawki farid	95bef1de-62e9-4f41-905c-319d73d778e3	f	t	R	2025-07-26 15:51:26.483471+00	\N	\N	\N	\N	\N
8a5e4f41-2fc0-4f06-8332-c9bb11fd925b	\N	chawki farid commented on your recent recognition that you have received from chawki farid	95bef1de-62e9-4f41-905c-319d73d778e3	f	t	C	2025-07-26 15:51:49.339794+00	\N	\N	\N	\N	\N
de95f5ad-9dbe-49a2-a48f-506d4fd186bd	\N	chawki farid commented on your recent recognition that you have received from chawki farid	36473018-38cd-405c-bf1a-537e38922a18	f	t	C	2025-07-29 09:37:32.973383+00	\N	\N	\N	\N	\N
271d96ce-512b-4f42-8501-6e4389527a41	\N	You Recieved 2389 points for Creativity from chawki farid	36473018-38cd-405c-bf1a-537e38922a18	f	t	R	2025-07-29 09:37:33.427124+00	\N	\N	\N	\N	\N
2979c619-cc71-4523-a30b-302df38e7a01	\N	chawki farid commented on your recent recognition that you have received from chawki farid	36473018-38cd-405c-bf1a-537e38922a18	f	t	C	2025-07-29 09:37:45.118053+00	\N	\N	\N	\N	\N
7c5b52af-5611-4c70-8934-891a94554f8d	\N	A new challenge have been assigned to you by chawki farid with 2 Task(s) .	17e9722e-e62d-4b3a-956d-9304ad700f04	f	t	G	2025-08-01 16:01:59.499473+00	\N	\N	\N	\N	\N
55a9a7b8-f885-43fc-8f1b-9843ec5ebd75	\N	chawki farid commented on your recent recognition that you have received from chawki farid	d9a96605-6601-41de-9932-783e6cc140bf	f	t	C	2025-08-07 17:03:12.315783+00	\N	\N	\N	\N	\N
7b5dab03-4bc1-4a4e-b9b1-73335d23cf29	\N	You Recieved 2684 points for Creativity from chawki farid	d9a96605-6601-41de-9932-783e6cc140bf	f	t	R	2025-08-07 17:03:12.834866+00	\N	\N	\N	\N	\N
de4d28e6-ff9e-4449-b19b-4e1b864871c2	\N	chawki farid commented on your recent recognition that you have received from chawki farid	d9a96605-6601-41de-9932-783e6cc140bf	f	t	C	2025-08-07 17:03:26.005534+00	\N	\N	\N	\N	\N
6429f57d-c693-49bc-aa1d-c11cae23ca89	\N	A new challenge have been assigned to you by chawki farid with 2 Task(s) .	a7e18ac2-3576-452e-9b41-504aa9bc4fdc	f	t	G	2025-08-07 17:04:08.911676+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: Objectfs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Objectfs" ("Id", "Description", "Note", "Points", "Comment", "IsClosed", "DeadLine", "Badge", "Libelle", "Nom", "UserId", "UserSenderId", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
5c3b60b8-fe00-4c7c-b87b-31609c4068c8	Faculté d'aborder le changement, de mener ses réflexions ou ses actions à partir de plusieurs scénarios	string	string	string	t	string	t	Adaptability/Change Management	string	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	36473018-38cd-405c-bf1a-537e38922a18	2025-03-29 23:37:27.871659+00	\N	\N	\N	\N	\N
eee32fce-9a74-4d5c-b10d-4acbcc8867be	Avoir la capacité à bien communiquer verbalement et à l'écrit	jjj	11	j'arrive au point final	t	12/09/2021	t	Communication	arriver au point final	36473018-38cd-405c-bf1a-537e38922a18	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	2025-03-29 23:42:27.072433+00	\N	\N	\N	\N	\N
9b257461-45ee-4745-991e-a9ee6b30553b	Analytical Thinking	string	string	string	t	string	t	string	string	95bef1de-62e9-4f41-905c-319d73d778e3	ba6164f6-bc7c-403c-aee6-3527b62e49a1	2025-04-29 18:57:35.254395+00	\N	\N	\N	\N	\N
ce1887a5-397c-4379-a1e6-a76f31716771	Analytical Thinking	10	101	comment	f	2025-08-03	t	string	adaptation requise	17e9722e-e62d-4b3a-956d-9304ad700f04	a39f0509-5c18-4a9e-9716-57dabc9678e1	2025-08-01 16:01:56.383874+00	\N	\N	\N	\N	\N
3c3ee740-aac9-4a37-b4ea-1784250eff2e	Analytical Thinking	10	111	comment	f	2025-08-24	t	string	objectif	a7e18ac2-3576-452e-9b41-504aa9bc4fdc	a39f0509-5c18-4a9e-9716-57dabc9678e1	2025-08-07 17:04:08.514568+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: Points; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Points" ("Id", "UserId", "CollectedPointsSum", "GiftedPointsSum", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
5b49111f-9338-4f2c-a249-78bebaaa548d	f7478695-0e91-443f-8049-9874df9c5d21	0	0	2025-03-14 05:29:23.544731+00	\N	\N	\N	\N	\N
3d02c8b7-b1d3-4777-b9d2-8ae9b412afb0	0665cba4-c888-4276-b05c-7cf29aa2bb5b	0	0	2025-03-14 05:31:12.265641+00	\N	\N	\N	\N	\N
177efed5-75d8-4ff3-9a8a-add235ba93dc	c95b6773-31c5-40df-9b31-9bcec73c05f5	0	0	2025-03-14 05:31:12.287183+00	\N	\N	\N	\N	\N
e408ddfb-a703-4adb-b42e-a671eef41045	a652527e-0cf2-4295-b887-54b9ce0f605b	0	0	2025-03-14 23:11:24.388176+00	\N	\N	\N	\N	\N
d6053d62-1289-4c95-a06e-c1c8a75b6ca3	ebc9040e-4c00-40a6-8b69-61a9f2c86d44	0	0	2025-03-18 00:11:22.756419+00	\N	\N	\N	\N	\N
45a2e91b-0fe3-4d43-9b26-e61af592702a	95f876a4-f978-48a7-a039-64e9e7827650	106	0	2025-04-10 17:11:28.012728+00	\N	\N	2025-07-14 12:27:38.923437+00	\N	\N
76db7bb0-19b9-46af-a6ae-7141b50e6c6e	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	6537	-106	2025-07-10 13:38:35.564763+00	\N	\N	2025-07-14 16:18:08.084065+00	\N	\N
00b24454-d53e-4e83-bce5-b84b45813eec	17e9722e-e62d-4b3a-956d-9304ad700f04	0	0	2025-07-14 16:29:58.886771+00	\N	\N	\N	\N	\N
9027b4c8-9c00-4802-8f1c-2a3d19af9eab	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	0	0	2025-03-28 23:05:05.626084+00	\N	\N	\N	\N	\N
71c3768d-f5d7-4d9f-8a4d-b81ecbfaf448	22aa7197-a5f5-4285-b317-455139c84509	0	0	2025-03-30 01:34:12.959817+00	\N	\N	\N	\N	\N
5404d979-7109-42c2-907d-82b33c15ae3d	3f2141ef-86a5-46f0-b54a-cb0074aa9d95	0	0	2025-03-31 00:54:58.993444+00	\N	\N	\N	\N	\N
fedabf56-00b5-4e25-9f12-e70b4e025498	95bef1de-62e9-4f41-905c-319d73d778e3	4978	0	2025-03-02 23:46:53.68377+00	\N	\N	2025-07-26 15:51:25.917327+00	\N	\N
23c14964-c60e-4f8f-a3ee-41b68cd10cb3	36473018-38cd-405c-bf1a-537e38922a18	2511	0	2025-03-14 04:36:48.180864+00	\N	\N	2025-07-29 09:37:33.047219+00	\N	\N
7eaa99a2-f3a5-4756-b0a6-6112c098bb5e	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	0	0	2025-04-03 14:54:57.963418+00	\N	\N	\N	\N	\N
737116e7-6bd0-492d-851e-7c86187eccc5	3cdd495d-7b31-4f44-9713-3279058d0c9a	0	0	2025-04-15 13:32:06.799279+00	\N	\N	\N	\N	\N
67c24797-1699-494c-91aa-1f8341feca6c	a5c372f0-4d5f-46c5-a550-4de54041e907	0	0	2025-04-15 13:33:48.453465+00	\N	\N	\N	\N	\N
fc14aae0-c946-40b8-a406-531721157e9c	a7e18ac2-3576-452e-9b41-504aa9bc4fdc	0	0	2025-04-15 16:23:34.191333+00	\N	\N	\N	\N	\N
e03f30d2-6114-4026-8143-0dfb71b95141	d9a96605-6601-41de-9932-783e6cc140bf	2684	0	2025-03-14 05:29:23.625277+00	\N	\N	2025-08-07 17:03:12.372995+00	\N	\N
620d7c6a-f2dd-4376-96db-8736c1313984	a39f0509-5c18-4a9e-9716-57dabc9678e1	12159	-13699	2025-07-09 18:52:28.205293+00	\N	\N	2025-08-07 17:04:26.527497+00	\N	\N
2456f087-f9c0-47f8-b0d6-b6df36bb3d23	ba6164f6-bc7c-403c-aee6-3527b62e49a1	272	0	2025-04-02 11:08:59.776287+00	\N	\N	2025-04-29 17:02:05.962044+00	\N	\N
\.


--
-- Data for Name: RecognitionEvents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."RecognitionEvents" ("Id", "RecognitionId", "CommentMessage", "EventTypeId", "Sender", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
811722a4-e4b0-453f-9c49-a125cd35da72	5cd8bb1a-2527-49a0-a337-5359c100445e	oihgjhgh	22222222-2222-2222-2222-222222222222	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	2025-07-14 12:27:38.270597+00	\N	\N	\N	\N	\N
1d48f3e1-213c-49ee-b0fd-31b5cfc050a2	0a464e35-caec-41e3-b2ec-bbdec3757df5	une photo de catcheur \n	22222222-2222-2222-2222-222222222222	a39f0509-5c18-4a9e-9716-57dabc9678e1	2025-07-14 12:30:16.775106+00	\N	\N	\N	\N	\N
db86eb81-8ef8-4454-92fb-82d7b39cdcac	0a464e35-caec-41e3-b2ec-bbdec3757df5	une belle recognition	11111111-1111-1111-1111-111111111111	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	2025-07-14 12:33:29.441316+00	\N	\N	\N	\N	\N
6114eee9-ac7e-4999-950d-f42a3d9b9a31	0a464e35-caec-41e3-b2ec-bbdec3757df5	une belle 	11111111-1111-1111-1111-111111111111	0665cba4-c888-4276-b05c-7cf29aa2bb5b	2025-07-14 12:43:57.418644+00	\N	\N	\N	\N	\N
0a7ba3e8-bf68-4e30-96d3-a1d3d725e367	0a464e35-caec-41e3-b2ec-bbdec3757df5	ةةةةىى	22222222-2222-2222-2222-222222222222	a39f0509-5c18-4a9e-9716-57dabc9678e1	2025-07-14 16:15:06.720738+00	\N	\N	\N	\N	\N
dc9f68eb-6f2b-4628-b73f-4c79a9667c6a	0a464e35-caec-41e3-b2ec-bbdec3757df5	ةااا	22222222-2222-2222-2222-222222222222	a39f0509-5c18-4a9e-9716-57dabc9678e1	2025-07-14 16:15:32.713821+00	\N	\N	\N	\N	\N
8b0319c6-0032-4872-b8fd-07bc44fc01c4	5ff90b47-07f7-44f1-91e5-a912f3170c80	hhhhhhh\n	22222222-2222-2222-2222-222222222222	a39f0509-5c18-4a9e-9716-57dabc9678e1	2025-07-14 16:18:06.276349+00	\N	\N	\N	\N	\N
c6b9b465-fc9a-4728-9cca-f1b16521aff9	3fb94cb2-f8b8-4632-82d5-ebde24b5ab71	yygf	22222222-2222-2222-2222-222222222222	a39f0509-5c18-4a9e-9716-57dabc9678e1	2025-07-14 16:18:37.073754+00	\N	\N	\N	\N	\N
2d7f0ac5-4aa3-4b31-9d7d-e13ec086061f	5ff90b47-07f7-44f1-91e5-a912f3170c80	une tres belle photo reconnaissante	22222222-2222-2222-2222-222222222222	17e9722e-e62d-4b3a-956d-9304ad700f04	2025-07-14 16:32:17.930346+00	\N	\N	\N	\N	\N
9af7cee8-f616-4b23-b1db-16ac7da92bc8	131bdea1-8769-45e3-b062-16005af22338	un certain nombre de points	22222222-2222-2222-2222-222222222222	a39f0509-5c18-4a9e-9716-57dabc9678e1	2025-07-17 13:48:57.078795+00	\N	\N	\N	\N	\N
c0a05c46-e4e4-4835-b3fd-fe0af6bca874	131bdea1-8769-45e3-b062-16005af22338	commentaire de ali	22222222-2222-2222-2222-222222222222	17e9722e-e62d-4b3a-956d-9304ad700f04	2025-07-17 13:51:33.103424+00	\N	\N	\N	\N	\N
80462c9f-af58-40a1-a69e-3b91f295477e	f0efcb7a-42e6-4c59-950a-e4fb043e4d62	ossa	22222222-2222-2222-2222-222222222222	a39f0509-5c18-4a9e-9716-57dabc9678e1	2025-07-26 15:51:24.413944+00	\N	\N	\N	\N	\N
50f9e9b4-38cd-4682-b5f1-c51bc3bac215	f0efcb7a-42e6-4c59-950a-e4fb043e4d62	souraa	22222222-2222-2222-2222-222222222222	a39f0509-5c18-4a9e-9716-57dabc9678e1	2025-07-26 15:51:49.086065+00	\N	\N	\N	\N	\N
c327f1c4-d069-44b6-b312-c603702f139d	000cc5b2-64aa-4fbd-aad9-d18357c39bf6	une bonne reconnaissancce\n	22222222-2222-2222-2222-222222222222	a39f0509-5c18-4a9e-9716-57dabc9678e1	2025-07-29 09:37:31.456533+00	\N	\N	\N	\N	\N
f6f7dd75-11b9-4397-9da5-45b8ab487db2	000cc5b2-64aa-4fbd-aad9-d18357c39bf6	gggggg	22222222-2222-2222-2222-222222222222	a39f0509-5c18-4a9e-9716-57dabc9678e1	2025-07-29 09:37:44.765838+00	\N	\N	\N	\N	\N
accfd170-74e8-4865-9cef-1fc4cd72dfac	fe67dbd9-499d-4d19-ae9e-b00e4b67bec3	une photo	22222222-2222-2222-2222-222222222222	a39f0509-5c18-4a9e-9716-57dabc9678e1	2025-08-07 17:03:11.093803+00	\N	\N	\N	\N	\N
ea3650f9-7109-4b8c-9a19-8fb432582dba	fe67dbd9-499d-4d19-ae9e-b00e4b67bec3	belle photo	22222222-2222-2222-2222-222222222222	a39f0509-5c18-4a9e-9716-57dabc9678e1	2025-08-07 17:03:25.571828+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: RecognitionTypes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."RecognitionTypes" ("Id", "Code", "Libelle", "IconPath", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
40d6aaaa-d76a-40ef-a801-b7a0d27bedcd	Tr	Trust	LOCAL/ICONESD/IM/60cc30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	2025-03-02 23:44:44.749516+00	\N	\N	\N	\N	\N
940ce47b-a84e-4d6f-bde5-0985daa0dc34	Te	Teamwork	LOCAL/ICONESD/IM/50cc30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	2025-03-02 23:44:44.749868+00	\N	\N	\N	\N	\N
7ff7544a-e5c4-45bb-a8fd-bb33b5bf4b75	Re	Respect	LOCAL/ICONESD/IM/80cc30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	2025-03-02 23:44:44.749908+00	\N	\N	\N	\N	\N
cb5e57e0-1d47-4220-b10b-e88ac675a620	Pe	Performance	LOCAL/ICONESD/IM/40cc30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	2025-03-02 23:44:44.74991+00	\N	\N	\N	\N	\N
4a5c398c-4b89-4424-83b8-99497cc0dfe8	Le	Leadership	LOCAL/ICONESD/IM/80cc30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	2025-03-02 23:44:44.749911+00	\N	\N	\N	\N	\N
6e7cde6d-9ffa-4031-8daa-883606a20048	Cr	Creativity	LOCAL/ICONESD/IM/10cc30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	2025-03-02 23:44:44.749913+00	\N	\N	\N	\N	\N
d7caf804-4da8-40b7-b6bc-a90db8be361c	Co	Communication	LOCAL/ICONESD/IM/00cc30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	2025-03-02 23:44:44.749914+00	\N	\N	\N	\N	\N
bbdf90b8-713d-46d6-887c-a0e512c77ca3	string	string	string	2025-03-31 01:13:20.074836+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: Recognitions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Recognitions" ("Id", "CodeRecognition", "Visible", "PointsNumber", "Message", "UserId", "SenderId", "RecognitionTypeId", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
9c00d96a-58d3-4f51-be80-74b840cfcd64	00000000-0000-0000-0000-000000000000	t	12	sssss	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	d7caf804-4da8-40b7-b6bc-a90db8be361c	2025-03-31 01:22:40.248379+00	\N	\N	\N	\N	\N
2856a3b5-0754-4f39-8d4e-6bfe1af96077	00000000-0000-0000-0000-000000000000	t	12	sssss	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	40d6aaaa-d76a-40ef-a801-b7a0d27bedcd	2025-03-31 01:26:04.897005+00	\N	\N	\N	\N	\N
cf32b975-5b78-41d6-a3b5-401d0c7131b5	00000000-0000-0000-0000-000000000000	t	12	sssss	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	40d6aaaa-d76a-40ef-a801-b7a0d27bedcd	2025-03-31 01:32:22.173093+00	\N	\N	\N	\N	\N
3077b94e-1dbd-4c9a-b2fe-79ae1d6f521b	00000000-0000-0000-0000-000000000000	t	12	sssss	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	40d6aaaa-d76a-40ef-a801-b7a0d27bedcd	2025-03-31 01:44:45.567309+00	\N	\N	\N	\N	\N
3157f8d5-9ef6-468d-9433-928682fa0dbc	00000000-0000-0000-0000-000000000000	t	12	sssss	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	40d6aaaa-d76a-40ef-a801-b7a0d27bedcd	2025-03-31 08:37:10.460567+00	\N	\N	\N	\N	\N
46da4e69-b144-4ab1-8fc5-a5b141864442	00000000-0000-0000-0000-000000000000	t	12	sssss	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	40d6aaaa-d76a-40ef-a801-b7a0d27bedcd	2025-03-31 08:53:16.59841+00	\N	\N	\N	\N	\N
39412031-a1e2-4def-9f6e-985b3d74e6ec	00000000-0000-0000-0000-000000000000	t	121	sssss	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	40d6aaaa-d76a-40ef-a801-b7a0d27bedcd	2025-03-31 09:07:36.091962+00	\N	\N	\N	\N	\N
30da2a8a-cc81-45ac-b56f-b557290c98d0	00000000-0000-0000-0000-000000000000	t	1213	sssss	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	40d6aaaa-d76a-40ef-a801-b7a0d27bedcd	2025-03-31 09:13:18.064206+00	\N	\N	\N	\N	\N
102dde0a-104d-4f53-be5d-f477bdd412da	00000000-0000-0000-0000-000000000000	t	1213	sssss	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	40d6aaaa-d76a-40ef-a801-b7a0d27bedcd	2025-04-02 19:49:05.151857+00	\N	\N	\N	\N	\N
75919f80-8fc5-4994-8729-72220aebd489	00000000-0000-0000-0000-000000000000	t	1234	ssssss	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	40d6aaaa-d76a-40ef-a801-b7a0d27bedcd	2025-04-02 19:52:55.015771+00	\N	\N	\N	\N	\N
51ff253c-18f3-4ccc-a85e-00faf7a8bd76	00000000-0000-0000-0000-000000000000	t	1234	ssssss	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	40d6aaaa-d76a-40ef-a801-b7a0d27bedcd	2025-04-02 19:59:56.793012+00	\N	\N	\N	\N	\N
d96ac901-e4ec-41be-a644-b06cfeaed824	00000000-0000-0000-0000-000000000000	t	1234	ssssss	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	40d6aaaa-d76a-40ef-a801-b7a0d27bedcd	2025-04-02 20:08:29.625202+00	\N	\N	\N	\N	\N
0c9e2c5b-fc62-4f8e-b94e-38395e55dc59	00000000-0000-0000-0000-000000000000	t	1213	sssss	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	40d6aaaa-d76a-40ef-a801-b7a0d27bedcd	2025-04-02 20:43:21.243074+00	\N	\N	\N	\N	\N
cf3cbdf6-7f9a-4bad-a503-5fa81179a43d	00000000-0000-0000-0000-000000000000	t	1213	33333333-3333-3333-3333-333333333333	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	40d6aaaa-d76a-40ef-a801-b7a0d27bedcd	2025-04-02 20:51:22.237998+00	\N	\N	\N	\N	\N
e317ec4b-5e95-40b7-a14c-5cda2fad2841	00000000-0000-0000-0000-000000000000	t	1234	ssssss	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	40d6aaaa-d76a-40ef-a801-b7a0d27bedcd	2025-04-02 20:59:17.259676+00	\N	\N	\N	\N	\N
2b8a7feb-f403-45c6-91b7-c33f8afb9220	00000000-0000-0000-0000-000000000000	t	126	gdhdgdgdg	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	6e7cde6d-9ffa-4031-8daa-883606a20048	2025-04-03 18:36:38.052625+00	\N	\N	\N	\N	\N
41da4821-b218-4189-a233-818401da60d7	00000000-0000-0000-0000-000000000000	t	126	gdhdgdgdg	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	c95b6773-31c5-40df-9b31-9bcec73c05f5	6e7cde6d-9ffa-4031-8daa-883606a20048	2025-04-03 18:55:56.995218+00	\N	\N	\N	\N	\N
0d322059-2ba3-42b3-9b85-a7167edf669f	c73836db-bee4-4789-be8e-b3c30856daea	t	126	gdhdgdgdg	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	c95b6773-31c5-40df-9b31-9bcec73c05f5	6e7cde6d-9ffa-4031-8daa-883606a20048	2025-04-03 18:58:38.46355+00	\N	\N	\N	\N	\N
00f3434f-f13c-4dbf-a78f-1e11bfa2ed8d	00000000-0000-0000-0000-000000000000	t	50	des points 	a7e18ac2-3576-452e-9b41-504aa9bc4fdc	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	6e7cde6d-9ffa-4031-8daa-883606a20048	2025-07-13 06:33:55.865736+00	\N	\N	\N	\N	\N
1cbb3a37-6da4-478b-82b6-290073266a37	00000000-0000-0000-0000-000000000000	t	50	des points 	a7e18ac2-3576-452e-9b41-504aa9bc4fdc	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	6e7cde6d-9ffa-4031-8daa-883606a20048	2025-07-13 06:33:57.270449+00	\N	\N	\N	\N	\N
7d278e1f-ea55-4c96-96a0-d209f3b8fe54	00000000-0000-0000-0000-000000000000	t	2857	des points	95bef1de-62e9-4f41-905c-319d73d778e3	a39f0509-5c18-4a9e-9716-57dabc9678e1	d7caf804-4da8-40b7-b6bc-a90db8be361c	2025-07-13 06:40:34.849002+00	\N	\N	\N	\N	\N
4b8f9dca-8b71-4434-a03d-4ee2be63de68	00000000-0000-0000-0000-000000000000	t	50	des points 	a7e18ac2-3576-452e-9b41-504aa9bc4fdc	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	6e7cde6d-9ffa-4031-8daa-883606a20048	2025-07-13 06:49:02.091998+00	\N	\N	\N	\N	\N
6c53c8e9-74b5-4aea-b390-499e7e4bb4b1	00000000-0000-0000-0000-000000000000	t	13	UYUYUYU	a7e18ac2-3576-452e-9b41-504aa9bc4fdc	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	6e7cde6d-9ffa-4031-8daa-883606a20048	2025-07-13 06:52:47.555158+00	\N	\N	\N	\N	\N
516145ce-e0d4-49af-9f0d-b7ba4cfcdf6a	00000000-0000-0000-0000-000000000000	t	15	POPOPO	a5c372f0-4d5f-46c5-a550-4de54041e907	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	6e7cde6d-9ffa-4031-8daa-883606a20048	2025-07-13 06:57:51.718075+00	\N	\N	\N	\N	\N
1a770476-c018-41ff-9b10-e732b9f82b24	00000000-0000-0000-0000-000000000000	t	23	azazazaz	3cdd495d-7b31-4f44-9713-3279058d0c9a	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	6e7cde6d-9ffa-4031-8daa-883606a20048	2025-07-14 10:04:07.3381+00	\N	\N	\N	\N	\N
f43c697a-7d7e-4978-acd5-ed1e24e8ce7e	00000000-0000-0000-0000-000000000000	t	21	UIIOIO	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	6e7cde6d-9ffa-4031-8daa-883606a20048	2025-07-14 10:08:05.293965+00	\N	\N	\N	\N	\N
67b4b8e1-806f-4005-ad1d-90734f69b0fe	00000000-0000-0000-0000-000000000000	t	86	azazaedvg	95f876a4-f978-48a7-a039-64e9e7827650	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	d7caf804-4da8-40b7-b6bc-a90db8be361c	2025-07-14 10:25:02.138801+00	\N	\N	\N	\N	\N
5f2e0743-5f86-4bff-8a50-ee1027abcf63	00000000-0000-0000-0000-000000000000	t	86	lkjhb	95f876a4-f978-48a7-a039-64e9e7827650	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	d7caf804-4da8-40b7-b6bc-a90db8be361c	2025-07-14 10:44:19.251417+00	\N	\N	\N	\N	\N
95b99d01-9d40-4155-936a-0d60b30ddf59	00000000-0000-0000-0000-000000000000	t	86	lkjhb	95f876a4-f978-48a7-a039-64e9e7827650	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	d7caf804-4da8-40b7-b6bc-a90db8be361c	2025-07-14 10:51:26.055401+00	\N	\N	\N	\N	\N
18a1abc8-035b-4bf6-83c0-07d9f9062997	00000000-0000-0000-0000-000000000000	t	86	\N	95f876a4-f978-48a7-a039-64e9e7827650	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	d7caf804-4da8-40b7-b6bc-a90db8be361c	2025-07-14 12:08:12.853217+00	\N	\N	\N	\N	\N
3fb94cb2-f8b8-4632-82d5-ebde24b5ab71	00000000-0000-0000-0000-000000000000	t	10	\N	95f876a4-f978-48a7-a039-64e9e7827650	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	d7caf804-4da8-40b7-b6bc-a90db8be361c	2025-07-14 12:16:07.460505+00	\N	\N	\N	\N	\N
5cd8bb1a-2527-49a0-a337-5359c100445e	00000000-0000-0000-0000-000000000000	t	10	oihgjhgh	95f876a4-f978-48a7-a039-64e9e7827650	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	d7caf804-4da8-40b7-b6bc-a90db8be361c	2025-07-14 12:27:38.238086+00	\N	\N	\N	\N	\N
0a464e35-caec-41e3-b2ec-bbdec3757df5	00000000-0000-0000-0000-000000000000	t	2077	une photo de catcheur \n	95bef1de-62e9-4f41-905c-319d73d778e3	a39f0509-5c18-4a9e-9716-57dabc9678e1	d7caf804-4da8-40b7-b6bc-a90db8be361c	2025-07-14 12:30:16.727481+00	\N	\N	\N	\N	\N
5ff90b47-07f7-44f1-91e5-a912f3170c80	00000000-0000-0000-0000-000000000000	t	3590	hhhhhhh\n	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	a39f0509-5c18-4a9e-9716-57dabc9678e1	6e7cde6d-9ffa-4031-8daa-883606a20048	2025-07-14 16:18:06.224516+00	\N	\N	\N	\N	\N
131bdea1-8769-45e3-b062-16005af22338	00000000-0000-0000-0000-000000000000	t	116	un certain nombre de points	36473018-38cd-405c-bf1a-537e38922a18	a39f0509-5c18-4a9e-9716-57dabc9678e1	6e7cde6d-9ffa-4031-8daa-883606a20048	2025-07-17 13:48:56.76334+00	\N	\N	\N	\N	\N
f0efcb7a-42e6-4c59-950a-e4fb043e4d62	00000000-0000-0000-0000-000000000000	t	2843	ossa	95bef1de-62e9-4f41-905c-319d73d778e3	a39f0509-5c18-4a9e-9716-57dabc9678e1	6e7cde6d-9ffa-4031-8daa-883606a20048	2025-07-26 15:51:24.201984+00	\N	\N	\N	\N	\N
000cc5b2-64aa-4fbd-aad9-d18357c39bf6	00000000-0000-0000-0000-000000000000	t	2389	une bonne reconnaissancce\n	36473018-38cd-405c-bf1a-537e38922a18	a39f0509-5c18-4a9e-9716-57dabc9678e1	6e7cde6d-9ffa-4031-8daa-883606a20048	2025-07-29 09:37:31.038137+00	\N	\N	\N	\N	\N
fe67dbd9-499d-4d19-ae9e-b00e4b67bec3	00000000-0000-0000-0000-000000000000	t	2684	une photo	d9a96605-6601-41de-9932-783e6cc140bf	a39f0509-5c18-4a9e-9716-57dabc9678e1	6e7cde6d-9ffa-4031-8daa-883606a20048	2025-08-07 17:03:10.766648+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: Skills; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Skills" ("Id", "Icon", "Description", "Titre", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
1166e121-c09d-4033-8531-5475927e646d	LOCAL/ICONESD/IS/20ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	Faculté d'aborder le changement, de mener ses réflexions ou ses actions à partir de plusieurs scénarios	Adaptability/Change Management	2025-03-02 23:44:44.240084+00	\N	\N	\N	\N	\N
2166e121-c09d-4033-8531-5475927e646d	LOCAL/ICONESD/IS/40ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	Faculté d'oser et de proposer, de saisir des opportunités et de prendre des risques dans ses propositions et ses actions	Creativity/Think out the box	2025-03-02 23:44:44.240497+00	\N	\N	\N	\N	\N
3166e121-c09d-4033-8531-5475927e646d	LOCAL/ICONESD/IS/60ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	Faculté d'avoir un regard sue soi (action parcours) et de comprendre en se décentrant, sa propre activité, sa propre position, des propres sentiments et émotions leurs causes et leurs conséquences	Auto Self Management	2025-03-02 23:44:44.240511+00	\N	\N	\N	\N	\N
4166e121-c09d-4033-8531-5475927e646d	LOCAL/ICONESD/IS/80ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	Être garant de la qualité des relations avec les autres	Conflict resolution	2025-03-02 23:44:44.240517+00	\N	\N	\N	\N	\N
5166e121-c09d-4033-8531-5475927e646d	LOCAL/ICONESD/IS/10ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	Capacité à instaurer et à manager des relations de coopération positive	Human relationship/Behavior	2025-03-02 23:44:44.24052+00	\N	\N	\N	\N	\N
6166e121-c09d-4033-8531-5475927e646d	LOCAL/ICONESD/IS/70ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	Être exemplaire dans l'application de l'éthique et le règlement intérieur	Ethics/ Valeurs entreprise	2025-03-02 23:44:44.240523+00	\N	\N	\N	\N	\N
7166e121-c09d-4033-8531-5475927e646d	LOCAL/ICONESD/IS/10ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	Avoir la capacité à bien communiquer verbalement et à l'écrit	Communication	2025-03-02 23:44:44.240526+00	\N	\N	\N	\N	\N
8166e121-c09d-4033-8531-5475927e646d	LOCAL/ICONESD/IS/00ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	Être capable de composer avec l'équipe : Aider, partager, collaborer et cohésion	Teamwork	2025-03-02 23:44:44.240529+00	\N	\N	\N	\N	\N
9166e121-c09d-4033-8531-5475927e646d	LOCAL/ICONESD/IS/50ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	Avoir l'initiative pour évoluer ou aider l'entreprise pour l'atteinte de ses objectifs	Initiative/Volontariat	2025-03-02 23:44:44.240567+00	\N	\N	\N	\N	\N
0166e121-c09d-4033-8531-5475927e646d	LOCAL/ICONESD/IS/12ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png	Analytical Thinking	string	2025-03-02 23:44:44.240569+00	\N	\N	2025-03-31 01:20:28.883851+00	\N	\N
e4af1765-8e9f-4e01-884f-5118bb7299ec	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/ICONESD/G/5a3c6477-97c1-4b91-ae6c-0a33a138d9b3.png	hhhhh	kkkkkkk	2025-07-10 07:58:17.91202+00	\N	\N	\N	\N	\N
c4e80715-ac05-418e-a984-c15174febad7	LOCAL/ICONESD/IS/8d761e6a-3439-4420-b851-791d3f4ce0e1.png	Pipeline CI/CD	Devops	2025-07-13 03:50:26.251647+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: StatusDemandes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."StatusDemandes" ("Id", "Code", "Libelle", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
ace09927-cebf-4d2f-b57c-14957bc25b7f	C	Demande Cr‚‚e	2025-03-27 20:56:09.771015+00	System	00000000-0000-0000-0000-000000000000	\N	\N	\N
25de2b7d-ce4b-480a-9f37-dc002fbbf3e6	V	VALIDE	2025-03-28 22:10:04.950695+00	System	00000000-0000-0000-0000-000000000000	\N	\N	\N
\.


--
-- Data for Name: Stauts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Stauts" ("Id", "Code", "Name", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
\.


--
-- Data for Name: TaskObjectifs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."TaskObjectifs" ("Id", "TaskId", "ObjectifId", "Done", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
1c5d140e-1e01-4ef2-8873-17cab1d0d83f	77d26c43-6c8b-4d20-96b7-2e7251615f87	5c3b60b8-fe00-4c7c-b87b-31609c4068c8	f	2025-03-29 23:37:28.034862+00	\N	\N	\N	\N	\N
2fd13808-e119-4c47-821b-a02e6377629d	77c7e4fd-17ff-428f-94a7-1a999cd17ca4	eee32fce-9a74-4d5c-b10d-4acbcc8867be	t	2025-03-29 23:42:27.095338+00	\N	\N	2025-04-20 22:14:01.174626+00	\N	\N
a9adcc01-b374-4897-a9ed-08d8fe409d5a	06899942-67b1-4e79-9a6b-9bea52085a8a	9b257461-45ee-4745-991e-a9ee6b30553b	f	2025-04-29 18:57:35.274266+00	\N	\N	\N	\N	\N
e7100086-f48a-436d-a119-57058d5b7a64	77c7e4fd-17ff-428f-94a7-1a999cd17ca4	9b257461-45ee-4745-991e-a9ee6b30553b	f	2025-04-29 18:57:35.284498+00	\N	\N	\N	\N	\N
bc01e98c-0d1b-46f2-8d8c-484778b5f58a	06899942-67b1-4e79-9a6b-9bea52085a8a	ce1887a5-397c-4379-a1e6-a76f31716771	f	2025-08-01 16:01:56.660518+00	\N	\N	\N	\N	\N
296656fd-03b4-4e11-995a-64256cb8c524	8cde2117-689b-4bbc-b6e1-ced9dad89587	ce1887a5-397c-4379-a1e6-a76f31716771	f	2025-08-01 16:01:56.677226+00	\N	\N	\N	\N	\N
68420d96-e4f0-478d-bdd5-45ede110e3a7	a597a992-7fdb-4226-86df-0aa722b0e104	3c3ee740-aac9-4a37-b4ea-1784250eff2e	f	2025-08-07 17:04:08.533007+00	\N	\N	\N	\N	\N
4d0f28e9-a0f1-45d5-9ca4-9030bb9c69c4	aced1403-fb0a-46af-9994-cb8bdd92a167	3c3ee740-aac9-4a37-b4ea-1784250eff2e	f	2025-08-07 17:04:08.538633+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: Tasks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Tasks" ("Id", "Description", "Points", "SkillId", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
77d26c43-6c8b-4d20-96b7-2e7251615f87	S'orienter vers un nouveau métier	100	1166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240312+00	\N	\N	\N	\N	\N
06899942-67b1-4e79-9a6b-9bea52085a8a	Evaluer la problématique / besoin en se posant toutes les questions	100	0166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.24057+00	\N	\N	\N	\N	\N
90fe6f56-d0ea-41dc-920e-39b3b7fccc36	Acquérir de nouvelles compétences techniques/fonctionnelles	100	9166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240569+00	\N	\N	\N	\N	\N
046f8a3a-b52b-4432-966e-1530eece0c9c	Se porter volontaire pour une action hors son périmètre	100	9166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240568+00	\N	\N	\N	\N	\N
bcffc1ac-11cd-4192-9045-767f3487d58a	Se porter volontaire pour une action dans son périmètre mais sans qu'on lui demande	100	9166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240568+00	\N	\N	\N	\N	\N
ad327bd2-547b-4cdc-bd44-e6981426fa89	Partager des bests practises / savoir-faire dans son domaine d'expertise	100	8166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240566+00	\N	\N	\N	\N	\N
34bf10ce-cd30-4590-b3b8-bc92ca0d0b23	Organiser et animer des réunions avec son équipe	100	8166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240565+00	\N	\N	\N	\N	\N
ddde3c60-7d91-4729-9eab-1b6d2ecd1241	Utiliser les outils de collaboration	100	8166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240532+00	\N	\N	\N	\N	\N
030a5009-293c-483d-a0bf-0426b7d3e6e5	Coacher un membre de l'équipe	100	8166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.24053+00	\N	\N	\N	\N	\N
2d70e9bb-eaff-4a43-a30d-00c943a97917	Participer et interagir activement aux différents échanges (Réunions projets, meetups, Talks, réunion internes)	100	7166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240528+00	\N	\N	\N	\N	\N
77c7e4fd-17ff-428f-94a7-1a999cd17ca4	Suivre des formations/participer à des conférences en communication	100	7166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240528+00	\N	\N	\N	\N	\N
8865e128-184f-4ce9-a39c-ac0b672628c9	Communiquer bien dans les langues étrangères requises	100	7166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240527+00	\N	\N	\N	\N	\N
92bfe7a2-5810-4e31-b57b-d3434793c129	Communiquer sans violence	100	7166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240526+00	\N	\N	\N	\N	\N
ef1f0a18-dde8-4c82-a5c4-0b2be1661c54	Analyser et évaluer chaque sous problématique en s'appuyant sur toutes les connaissances au-delà du soi	100	0166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240571+00	\N	\N	\N	\N	\N
f707ec39-1f32-4f71-badc-ba7fc4fcb3d1	Respecter les valeurs de l'entreprise	100	6166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240525+00	\N	\N	\N	\N	\N
2cc06434-b424-4064-bfee-e614762de820	Être positif et ne pas se plaindre	100	5166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240523+00	\N	\N	\N	\N	\N
5cc4a489-d9cf-4431-a59e-201af91e1ac1	Encourager et remercier le travail des autres	100	5166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240522+00	\N	\N	\N	\N	\N
dbacd64a-7cb7-4d1f-ae78-a96606f1cf24	Comprendre les problèmes des autres et les aider	100	5166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240521+00	\N	\N	\N	\N	\N
fa49b5dd-2f52-4288-9dd1-4973eb528b5b	Être positif et ne pas se plaindre	100	4166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.24052+00	\N	\N	\N	\N	\N
fb376985-b95d-4d77-b885-8f420814f62f	Encourager et remercier le travail des autres	100	4166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240519+00	\N	\N	\N	\N	\N
8af8d273-94b5-4365-abb7-96e80c7c0c5a	Comprendre les problèmes des autres et les aider	100	4166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240518+00	\N	\N	\N	\N	\N
43b0c25d-3d5e-483f-9dd9-eff2a3bf73f4	Créer des conditions favorables lors des réunions/échanges pour éviter les conflits	100	3166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240517+00	\N	\N	\N	\N	\N
ddaaa1f9-4cf4-4639-969d-f9d39b1a7dc4	Recourir à une tierce personne quand le conflit devient compliqué	100	3166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240516+00	\N	\N	\N	\N	\N
6415ac3a-0069-4a69-944e-3425ec6453c7	Rechercher et utiliser des faits pour résoudre les conflits	100	3166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240515+00	\N	\N	\N	\N	\N
0b69b932-d995-4218-890a-83932b99fab7	Ne pas attendre les directives de la hiérarchie	100	2166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.24051+00	\N	\N	\N	\N	\N
c4993f40-1c67-42ef-8fa9-e1a6374ea00f	Proposer une idée innovante/insprirante	100	2166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240509+00	\N	\N	\N	\N	\N
edae182b-c6e5-454c-8047-a7c6d16f4353	Travailler sur plusieurs sujets	100	1166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240496+00	\N	\N	\N	\N	\N
06d10d62-3430-448e-a7df-7cd1601c5237	Utiliser de nouveaux outils de collaboration/processus	100	1166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240475+00	\N	\N	\N	\N	\N
441f15a4-09e9-4a93-867a-7d7406451e12	Respecter le règlement intérieur de l'entreprise ; horaires, congés, espace de travail	100	6166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240524+00	\N	\N	\N	\N	\N
a597a992-7fdb-4226-86df-0aa722b0e104	Formuler, organiser et partager toutes les idées possibles sous forme de synthèse et sortir avec des conclusions	100	0166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240572+00	\N	\N	\N	\N	\N
aced1403-fb0a-46af-9994-cb8bdd92a167	VVVV	11	0166e121-c09d-4033-8531-5475927e646d	2025-03-31 01:20:28.915285+00	\N	\N	\N	\N	\N
8cde2117-689b-4bbc-b6e1-ced9dad89587	Diviser la problématique	1	0166e121-c09d-4033-8531-5475927e646d	2025-03-02 23:44:44.240571+00	\N	\N	2025-03-31 01:20:28.932174+00	\N	\N
923a96a9-4b22-4613-8d34-ff5b9218d6d2	mmm	ddd	e4af1765-8e9f-4e01-884f-5118bb7299ec	2025-07-10 07:58:18.328529+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: UserForgetPasswords; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."UserForgetPasswords" ("Id", "GenCode", "Expired_At", "UserId", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
5e790033-7c35-4345-ad82-ce10e61ddf8f	808692	2025-04-03 15:05:17.979027+00	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	2025-04-03 14:55:18.063546+00	\N	\N	\N	\N	\N
d68e5e1a-637b-4d1b-a81d-da983392d97d	064961	2025-04-03 18:28:08.71734+00	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	2025-04-03 18:18:08.81749+00	\N	\N	\N	\N	\N
0c30a50d-0821-4ca8-86cf-f5774ce120c5	530927	2025-04-03 18:29:42.703477+00	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	2025-04-03 18:19:42.704037+00	\N	\N	\N	\N	\N
078f7b63-ad30-4c0f-aba3-037d23534b2a	841626	2025-04-08 17:41:07.239579+00	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	2025-04-08 17:31:07.398364+00	\N	\N	\N	\N	\N
6d3bca26-9c82-41ff-a352-d7ae1f592a55	220269	2025-04-08 17:55:24.590054+00	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	2025-04-08 17:45:24.591004+00	\N	\N	\N	\N	\N
bddc1b77-5057-4813-ba41-dd40a77ff327	510007	2025-04-08 17:56:16.832289+00	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	2025-04-08 17:46:16.833413+00	\N	\N	\N	\N	\N
3fdd03ec-c16a-4f72-acfe-02cf2193fed1	377088	2025-04-08 18:05:25.788116+00	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	2025-04-08 17:55:25.788937+00	\N	\N	\N	\N	\N
6bb48f07-2872-4cd9-b27c-910b8691ce52	024929	2025-04-08 18:10:41.652487+00	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	2025-04-08 18:00:41.897703+00	\N	\N	\N	\N	\N
cdbcbf9f-4806-49e2-a855-b772a60726e1	256997	2025-04-08 18:15:22.274952+00	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	2025-04-08 18:05:22.278506+00	\N	\N	\N	\N	\N
7fecdcf2-cfc6-4aaf-8ac7-97ddcec7c553	804547	2025-07-03 00:43:13.785028+00	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	2025-07-03 00:33:13.960713+00	\N	\N	\N	\N	\N
13d95115-ce97-4751-96a1-9e266740abb6	830097	2025-08-03 16:14:30.422931+00	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	2025-08-03 16:04:30.557761+00	\N	\N	\N	\N	\N
833935bd-9b22-470f-b77f-8f55c19230f4	988240	2025-08-03 16:21:12.027043+00	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	2025-08-03 16:11:12.028043+00	\N	\N	\N	\N	\N
56e6d8f4-8029-48b9-95c9-ebf629440566	778023	2025-08-03 16:28:23.140083+00	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	2025-08-03 16:18:23.140731+00	\N	\N	\N	\N	\N
999e2adb-0798-45ca-ac4d-3f9bdc131b28	808344	2025-08-05 14:06:02.891464+00	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	2025-08-05 13:56:03.138602+00	\N	\N	\N	\N	\N
96c2db13-ee98-45fc-9c11-7a6c0e1d77c3	196650	2025-08-07 17:14:58.96702+00	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	2025-08-07 17:04:58.999488+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: Users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Users" ("Id", "Nom", "Prenom", "PhotoProfile", "Bio", "PhoneNumber", "FunctionId", "UserId", "StartMute", "EndMute", "IsDeleted", "DeletedDate", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
0665cba4-c888-4276-b05c-7cf29aa2bb5b	Alee	BenjtgAli	\N	\N	29876123	a38d319f-b03a-4ab7-8a95-3d645fb6d235	\N	\N	\N	f	\N	2025-03-14 05:31:12.265645+00	\N	\N	\N	\N	\N
ebc9040e-4c00-40a6-8b69-61a9f2c86d44	strhhhing	string	\N	\N	striddng	ccd08808-4f2d-4a93-a47b-ae363fecd15b	\N	\N	\N	f	\N	2025-03-18 00:11:22.756266+00	\N	\N	\N	\N	\N
91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	moez	aissa	\N	\N	52722130	ec981ad9-7f0f-4fa3-8cfc-b4b15d2d0cc5	\N	\N	\N	f	\N	2025-03-28 23:05:05.625848+00	\N	\N	\N	\N	\N
8a2fc6ba-71bb-4c12-aa75-a62150d8668a	David	Banitongwa	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/8a2fc6ba-71bb-4c12-aa75-a62150d8668a.jpg	ingenieur a Biwarre	43697731	6d20066f-4af1-4e21-9ea0-4dd7e70edb40	\N	\N	\N	f	\N	2025-07-10 13:38:35.564616+00	\N	\N	2025-07-10 13:40:36.906966+00	\N	\N
17e9722e-e62d-4b3a-956d-9304ad700f04	ali	bensalem	\N	\N	1234567	32b4e846-58b5-410a-88b5-885bc8b4ec06	\N	\N	\N	f	\N	2025-07-14 16:29:58.886469+00	\N	\N	\N	\N	\N
a39f0509-5c18-4a9e-9716-57dabc9678e1	farid	chawki	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/a39f0509-5c18-4a9e-9716-57dabc9678e1.jpg	une etudiant en ingenieurie	52722167	a38d319f-b03a-4ab7-8a95-3d645fb6d235	\N	\N	\N	f	\N	2025-04-21 21:11:44.085013+00	\N	\N	2025-07-31 18:02:50.455246+00	\N	\N
c95b6773-31c5-40df-9b31-9bcec73c05f5	imed	chared	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/c95b6773-31c5-40df-9b31-9bcec73c05f5.png	un homme d'affaires et de gestionnn	43697731	ccd08808-4f2d-4a93-a47b-ae363fecd15b	\N	\N	\N	f	\N	2025-03-14 05:31:12.287182+00	\N	\N	2025-03-31 00:46:05.294316+00	\N	\N
22aa7197-a5f5-4285-b317-455139c84509	wajdi 	chared	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/22aa7197-a5f5-4285-b317-455139c84509.png	un homme d'affaires et de gestionnn	43697731	ccd08808-4f2d-4a93-a47b-ae363fecd15b	\N	\N	\N	f	\N	2025-03-30 01:34:12.959663+00	\N	\N	2025-03-31 00:47:53.995449+00	\N	\N
3f2141ef-86a5-46f0-b54a-cb0074aa9d95	strihdgng	sthjfdbring	\N	\N	string	ec981ad9-7f0f-4fa3-8cfc-b4b15d2d0cc5	\N	\N	\N	f	\N	2025-03-31 00:54:58.993344+00	\N	\N	\N	\N	\N
ba6164f6-bc7c-403c-aee6-3527b62e49a1	mohamed	aissa	\N	\N	22222222	ccd08808-4f2d-4a93-a47b-ae363fecd15b	\N	\N	\N	f	\N	2025-04-02 11:08:59.776142+00	\N	\N	\N	\N	\N
e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	oussema	aissa	\N	\N	22333222	ccd08808-4f2d-4a93-a47b-ae363fecd15b	\N	\N	\N	f	\N	2025-04-03 14:54:57.963198+00	\N	\N	2025-08-07 17:05:35.93027+00	\N	\N
95f876a4-f978-48a7-a039-64e9e7827650	Admin	Principal	\N	\N	+21612345678	438b2242-6b09-4063-91f5-11261272ca06	\N	\N	\N	f	\N	2025-04-10 17:11:28.012616+00	\N	\N	\N	\N	\N
f7478695-0e91-443f-8049-9874df9c5d21	Alee	BenjtgAli	\N	\N	29876123	438b2242-6b09-4063-91f5-11261272ca06	\N	\N	\N	t	\N	2025-03-14 05:29:23.544837+00	\N	\N	2025-04-11 16:58:28.581363+00	\N	\N
36473018-38cd-405c-bf1a-537e38922a18	simeone	inzaghi	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/36473018-38cd-405c-bf1a-537e38922a18.png	un entraineur de football a inter milan	64038111	ccd08808-4f2d-4a93-a47b-ae363fecd15b	\N	\N	\N	f	\N	2025-03-14 04:36:48.18058+00	\N	\N	2025-04-11 17:12:00.772632+00	\N	\N
95bef1de-62e9-4f41-905c-319d73d778e3	simeone	juliano	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/95bef1de-62e9-4f41-905c-319d73d778e3.jpeg	un entraineur de football a inter milan	64038111	ccd08808-4f2d-4a93-a47b-ae363fecd15b	\N	\N	\N	f	\N	2025-03-02 23:46:53.683725+00	\N	\N	2025-04-11 17:26:36.203319+00	\N	\N
a652527e-0cf2-4295-b887-54b9ce0f605b	khaled	chebbi	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/a652527e-0cf2-4295-b887-54b9ce0f605b.jpg	un entraineur de football a jsk	64038113	ccd08808-4f2d-4a93-a47b-ae363fecd15b	\N	\N	\N	f	\N	2025-03-14 23:11:24.388093+00	\N	\N	2025-04-11 17:35:39.721212+00	\N	\N
d9a96605-6601-41de-9932-783e6cc140bf	alaa	mejbri	LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/USERS/d9a96605-6601-41de-9932-783e6cc140bf.png	un etudiant en informatique 	64038119	ccd08808-4f2d-4a93-a47b-ae363fecd15b	\N	\N	\N	f	\N	2025-03-14 05:29:23.625252+00	\N	\N	2025-04-11 17:44:59.538972+00	\N	\N
3cdd495d-7b31-4f44-9713-3279058d0c9a	john	doe	\N	\N	23556987	ccd08808-4f2d-4a93-a47b-ae363fecd15b	\N	\N	\N	f	\N	2025-04-15 13:32:06.799195+00	\N	\N	\N	\N	\N
a5c372f0-4d5f-46c5-a550-4de54041e907	sami	khedira	\N	\N	32517111	ccd08808-4f2d-4a93-a47b-ae363fecd15b	\N	\N	\N	f	\N	2025-04-15 13:33:48.453444+00	\N	\N	\N	\N	\N
a7e18ac2-3576-452e-9b41-504aa9bc4fdc	william	zabka	\N	\N	23006987	32b4e846-58b5-410a-88b5-885bc8b4ec06	\N	\N	\N	f	\N	2025-04-15 16:23:34.19133+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: UsersAuth; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."UsersAuth" ("Id", "Email", "Password", "UserId", "DefaultPassword", "UserForgetPasswordId", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
75b7e071-5e8a-4051-8fc1-f973c32a247d	string	\N	95bef1de-62e9-4f41-905c-319d73d778e3	48669805	\N	2025-03-02 23:46:53.68379+00	\N	\N	\N	\N	\N
9bb139a0-85b4-4a2b-80a4-1f347944db3c	ahmed.benali@gmail.com	YWhtZWRiZW5hbGk=	36473018-38cd-405c-bf1a-537e38922a18	\N	\N	2025-03-14 04:36:48.181155+00	\N	\N	\N	\N	\N
afce510d-46c8-434e-8e22-76ae3c5a0df8	amlgtkjgnte,fdk.kljn;@gmail.com	MTFkZ2piZW5hbGk=	f7478695-0e91-443f-8049-9874df9c5d21	\N	\N	2025-03-14 05:29:23.544897+00	\N	\N	\N	\N	\N
9d521639-7134-42f9-9ae1-79e91b0697cc	amlgtkjgnte,fdk.kljn;@gmail.com	\N	d9a96605-6601-41de-9932-783e6cc140bf	\N	\N	2025-03-14 05:29:23.625285+00	\N	\N	\N	\N	\N
fce7778a-ae0c-439c-8740-450be25a277e	amlgtkjgklrgbfdkljn;@gmail.com	MTFkZ2piZW5hbGk=	0665cba4-c888-4276-b05c-7cf29aa2bb5b	\N	\N	2025-03-14 05:31:12.265646+00	\N	\N	\N	\N	\N
f95c958e-17a0-4ba6-adbf-26969c875872	amlgtkjgklrgbfdkljn;@gmail.com	\N	c95b6773-31c5-40df-9b31-9bcec73c05f5	\N	\N	2025-03-14 05:31:12.287185+00	\N	\N	\N	\N	\N
763704af-a43d-45f8-a210-75e2d7296f8c	jamelsasi@gmail.com	amFtZWxzYXNp	a652527e-0cf2-4295-b887-54b9ce0f605b	\N	\N	2025-03-14 23:11:24.388233+00	\N	\N	\N	\N	\N
bb65af38-bcea-44c8-abe6-23b893429a67	strindddg	c3RyZGRpbmc=	ebc9040e-4c00-40a6-8b69-61a9f2c86d44	\N	\N	2025-03-18 00:11:22.756515+00	\N	\N	\N	\N	\N
a7f58110-282f-4d70-bf3c-4c2917bde3c5	moezaissa@gmail.com	bW9lemFpc3Nh	91efc0e6-2bd1-4165-9ce1-2c5d2c0e1bef	\N	\N	2025-03-28 23:05:05.626277+00	\N	\N	\N	\N	\N
448933f6-c512-4553-807b-796aee5b7853	ysf@gmail.com	\N	22aa7197-a5f5-4285-b317-455139c84509	\N	\N	2025-03-30 01:34:12.959908+00	\N	\N	\N	\N	\N
6524d526-7e36-47fc-9497-24ffadcb7a69	ysfhhh@gmail.com	\N	3f2141ef-86a5-46f0-b54a-cb0074aa9d95	\N	\N	2025-03-31 00:54:58.993503+00	\N	\N	\N	\N	\N
89d41e7a-6eab-46a2-8a4c-6a86581e3bdc	mohamedaissa@gmail.com	bW9oYW1lZGFpc3Nh	ba6164f6-bc7c-403c-aee6-3527b62e49a1	\N	\N	2025-04-02 11:08:59.776405+00	\N	\N	\N	\N	\N
40dd8fc7-8b16-4112-902c-7930211d0abe	admin@gmail.com	\N	95f876a4-f978-48a7-a039-64e9e7827650	\N	\N	2025-04-10 17:11:28.01279+00	admin	\N	\N	\N	\N
d7651a8d-9c57-444f-8c7a-f4c85f9ba1d4	john.doe@gmail.com	am9obmRvZQ==	3cdd495d-7b31-4f44-9713-3279058d0c9a	\N	\N	2025-04-15 13:32:06.799337+00	\N	\N	\N	\N	\N
0d9f1899-2d48-4968-9700-ec7755cdb34b	sami.khedira@gmail.com	\N	a5c372f0-4d5f-46c5-a550-4de54041e907	\N	\N	2025-04-15 13:33:48.453473+00	admin	\N	\N	\N	\N
b3180d83-1dbf-4ffc-ab15-97de8604619a	william.zabka@gmail.com	d2lsbGlhbXphYmth	a7e18ac2-3576-452e-9b41-504aa9bc4fdc	\N	\N	2025-04-15 16:23:34.191335+00	\N	\N	\N	\N	\N
21f8b675-19b7-421a-b0a1-74a0bb5040d6	farid.chawki@gmail.com	ZmFyaWRjaGF3a2k=	a39f0509-5c18-4a9e-9716-57dabc9678e1	\N	\N	2025-04-21 21:11:44.085268+00	\N	\N	\N	\N	\N
7d38ea75-b5bc-495c-88ed-8e8d4354524d	david.banitongwa@gmail.com	c3RyaW5naGho	8a2fc6ba-71bb-4c12-aa75-a62150d8668a	\N	\N	2025-07-10 13:38:35.564834+00	\N	\N	\N	\N	\N
58b96e66-78c7-4155-a1bd-3546d57e0ea0	ali@gmail.com	YWxpYmVuc2FsZW0=	17e9722e-e62d-4b3a-956d-9304ad700f04	\N	\N	2025-07-14 16:29:58.886964+00	\N	\N	\N	\N	\N
7b89440b-a2c0-4ef8-b3ec-19ba396e08e4	aissaala52@gmail.com	MS5BbGFhaXNzYQ==	e5a3dc7e-2c6a-4153-8a20-b5f5d2ae2984	\N	\N	2025-04-03 14:54:57.9636+00	\N	\N	2025-08-03 16:19:03.309137+00	\N	\N
\.


--
-- Data for Name: WorkFlows; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."WorkFlows" ("Id", "ObjectfId", "StautId", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
\.


--
-- Data for Name: WorkflowDemandes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."WorkflowDemandes" ("Id", "DemandeGiftShopId", "StatusDemandeId", "CreatedDate", "CreatedBy", "CreatedById", "ModifiedDate", "ModifiedBy", "ModifiedById") FROM stdin;
b2224720-9338-4ff9-b61f-91e6045e07b6	e7b5e34d-0d02-48a6-a3b2-5c61e26db0af	ace09927-cebf-4d2f-b57c-14957bc25b7f	2025-03-27 20:56:30.073592+00	\N	\N	\N	\N	\N
b590fd03-3ff1-4ad6-8f59-5656fa137a6d	c5f87a5b-101f-4c3d-b5bc-e68b77768c95	ace09927-cebf-4d2f-b57c-14957bc25b7f	2025-03-28 10:26:57.505907+00	\N	\N	\N	\N	\N
0a60d039-c794-442a-b43b-befe8fea438d	c5f87a5b-101f-4c3d-b5bc-e68b77768c95	25de2b7d-ce4b-480a-9f37-dc002fbbf3e6	2025-03-28 22:12:39.585227+00	\N	\N	\N	\N	\N
21cc5060-abe5-487d-9bcc-e167cf4155e1	c5f87a5b-101f-4c3d-b5bc-e68b77768c95	25de2b7d-ce4b-480a-9f37-dc002fbbf3e6	2025-03-28 22:14:41.006102+00	\N	\N	\N	\N	\N
f4c71f55-0fad-4d91-b841-9f63e5981794	c5f87a5b-101f-4c3d-b5bc-e68b77768c95	25de2b7d-ce4b-480a-9f37-dc002fbbf3e6	2025-03-28 22:14:42.062018+00	\N	\N	\N	\N	\N
718f2dd8-a17e-4756-8fc1-b4ada071e517	d5f1d9eb-588b-43b2-b2f8-0a0f5191a747	ace09927-cebf-4d2f-b57c-14957bc25b7f	2025-04-19 17:07:56.807923+00	\N	\N	\N	\N	\N
c1b9c3f7-2e10-4771-9629-f0af0515004c	d5f1d9eb-588b-43b2-b2f8-0a0f5191a747	25de2b7d-ce4b-480a-9f37-dc002fbbf3e6	2025-04-19 23:00:25.904965+00	\N	\N	\N	\N	\N
32427116-65de-4600-b32c-c73817295775	d5f1d9eb-588b-43b2-b2f8-0a0f5191a747	25de2b7d-ce4b-480a-9f37-dc002fbbf3e6	2025-04-19 23:07:23.264287+00	\N	\N	\N	\N	\N
ed57aa69-ae50-49a6-8832-96ce004e00d1	094a17e8-21e2-4771-a6de-420eae7e012d	ace09927-cebf-4d2f-b57c-14957bc25b7f	2025-04-29 17:02:05.949612+00	\N	\N	\N	\N	\N
bfaa6bb3-cf9b-4c1a-ab06-393ffc61b443	98807aca-70b3-4f7b-b1a0-fc653bd44b9c	ace09927-cebf-4d2f-b57c-14957bc25b7f	2025-07-26 14:33:12.046509+00	\N	\N	\N	\N	\N
907c311d-fc61-43b6-965d-8672c38b46b5	c01b693e-315b-45c1-ae1e-7fd1a223184c	ace09927-cebf-4d2f-b57c-14957bc25b7f	2025-07-26 14:36:56.381105+00	\N	\N	\N	\N	\N
8a7a0930-242e-4e09-a049-d6a46d2a7c4d	10586032-d83a-45b1-a6be-78f21cb1de88	ace09927-cebf-4d2f-b57c-14957bc25b7f	2025-07-26 15:52:00.393659+00	\N	\N	\N	\N	\N
eb158a37-c6dc-4e7e-84b0-7d003762d132	f783ff64-c12e-4b76-b39c-04843f4c4d63	ace09927-cebf-4d2f-b57c-14957bc25b7f	2025-07-29 09:38:13.090826+00	\N	\N	\N	\N	\N
26c13a39-546c-4f10-b1d2-51c02e1c3d85	f558fff8-5a73-4c82-84f7-32efd6b2acc5	ace09927-cebf-4d2f-b57c-14957bc25b7f	2025-07-29 13:27:57.546642+00	\N	\N	\N	\N	\N
5f3bb748-478c-41f3-a976-d3dd15bc6dba	cb2686fb-61b4-4772-a06f-5da6819c7c36	ace09927-cebf-4d2f-b57c-14957bc25b7f	2025-08-07 17:04:26.508928+00	\N	\N	\N	\N	\N
\.


--
-- Data for Name: __EFMigrationsHistory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."__EFMigrationsHistory" ("MigrationId", "ProductVersion") FROM stdin;
20250224172731_InitialCreate	5.0.10
\.


--
-- Name: Badges PK_Badges; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Badges"
    ADD CONSTRAINT "PK_Badges" PRIMARY KEY ("Id");


--
-- Name: CollectedPoints PK_CollectedPoints; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CollectedPoints"
    ADD CONSTRAINT "PK_CollectedPoints" PRIMARY KEY ("Id");


--
-- Name: CommentaireObjectifs PK_CommentaireObjectifs; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CommentaireObjectifs"
    ADD CONSTRAINT "PK_CommentaireObjectifs" PRIMARY KEY ("Id");


--
-- Name: DemandeGiftShops PK_DemandeGiftShops; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."DemandeGiftShops"
    ADD CONSTRAINT "PK_DemandeGiftShops" PRIMARY KEY ("Id");


--
-- Name: Departments PK_Departments; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Departments"
    ADD CONSTRAINT "PK_Departments" PRIMARY KEY ("Id");


--
-- Name: Devices PK_Devices; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Devices"
    ADD CONSTRAINT "PK_Devices" PRIMARY KEY ("Id");


--
-- Name: EventTypes PK_EventTypes; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."EventTypes"
    ADD CONSTRAINT "PK_EventTypes" PRIMARY KEY ("Id");


--
-- Name: Files PK_Files; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Files"
    ADD CONSTRAINT "PK_Files" PRIMARY KEY ("Id");


--
-- Name: Functions PK_Functions; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Functions"
    ADD CONSTRAINT "PK_Functions" PRIMARY KEY ("Id");


--
-- Name: GiftShops PK_GiftShops; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."GiftShops"
    ADD CONSTRAINT "PK_GiftShops" PRIMARY KEY ("Id");


--
-- Name: GiftedPoints PK_GiftedPoints; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."GiftedPoints"
    ADD CONSTRAINT "PK_GiftedPoints" PRIMARY KEY ("Id");


--
-- Name: GivebalePoints PK_GivebalePoints; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."GivebalePoints"
    ADD CONSTRAINT "PK_GivebalePoints" PRIMARY KEY ("Id");


--
-- Name: Icones PK_Icones; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Icones"
    ADD CONSTRAINT "PK_Icones" PRIMARY KEY ("Id");


--
-- Name: Notifications PK_Notifications; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Notifications"
    ADD CONSTRAINT "PK_Notifications" PRIMARY KEY ("Id");


--
-- Name: Objectfs PK_Objectfs; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Objectfs"
    ADD CONSTRAINT "PK_Objectfs" PRIMARY KEY ("Id");


--
-- Name: Points PK_Points; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Points"
    ADD CONSTRAINT "PK_Points" PRIMARY KEY ("Id");


--
-- Name: RecognitionEvents PK_RecognitionEvents; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."RecognitionEvents"
    ADD CONSTRAINT "PK_RecognitionEvents" PRIMARY KEY ("Id");


--
-- Name: RecognitionTypes PK_RecognitionTypes; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."RecognitionTypes"
    ADD CONSTRAINT "PK_RecognitionTypes" PRIMARY KEY ("Id");


--
-- Name: Recognitions PK_Recognitions; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Recognitions"
    ADD CONSTRAINT "PK_Recognitions" PRIMARY KEY ("Id");


--
-- Name: Skills PK_Skills; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Skills"
    ADD CONSTRAINT "PK_Skills" PRIMARY KEY ("Id");


--
-- Name: StatusDemandes PK_StatusDemandes; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."StatusDemandes"
    ADD CONSTRAINT "PK_StatusDemandes" PRIMARY KEY ("Id");


--
-- Name: Stauts PK_Stauts; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Stauts"
    ADD CONSTRAINT "PK_Stauts" PRIMARY KEY ("Id");


--
-- Name: TaskObjectifs PK_TaskObjectifs; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."TaskObjectifs"
    ADD CONSTRAINT "PK_TaskObjectifs" PRIMARY KEY ("Id");


--
-- Name: Tasks PK_Tasks; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Tasks"
    ADD CONSTRAINT "PK_Tasks" PRIMARY KEY ("Id");


--
-- Name: UserForgetPasswords PK_UserForgetPasswords; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."UserForgetPasswords"
    ADD CONSTRAINT "PK_UserForgetPasswords" PRIMARY KEY ("Id");


--
-- Name: Users PK_Users; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "PK_Users" PRIMARY KEY ("Id");


--
-- Name: UsersAuth PK_UsersAuth; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."UsersAuth"
    ADD CONSTRAINT "PK_UsersAuth" PRIMARY KEY ("Id");


--
-- Name: WorkFlows PK_WorkFlows; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."WorkFlows"
    ADD CONSTRAINT "PK_WorkFlows" PRIMARY KEY ("Id");


--
-- Name: WorkflowDemandes PK_WorkflowDemandes; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."WorkflowDemandes"
    ADD CONSTRAINT "PK_WorkflowDemandes" PRIMARY KEY ("Id");


--
-- Name: __EFMigrationsHistory PK___EFMigrationsHistory; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."__EFMigrationsHistory"
    ADD CONSTRAINT "PK___EFMigrationsHistory" PRIMARY KEY ("MigrationId");


--
-- Name: IX_CollectedPoints_PointId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_CollectedPoints_PointId" ON public."CollectedPoints" USING btree ("PointId");


--
-- Name: IX_CommentaireObjectifs_ObjectfId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_CommentaireObjectifs_ObjectfId" ON public."CommentaireObjectifs" USING btree ("ObjectfId");


--
-- Name: IX_DemandeGiftShops_GiftShopId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_DemandeGiftShops_GiftShopId" ON public."DemandeGiftShops" USING btree ("GiftShopId");


--
-- Name: IX_DemandeGiftShops_UserId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_DemandeGiftShops_UserId" ON public."DemandeGiftShops" USING btree ("UserId");


--
-- Name: IX_Devices_UserAuthId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Devices_UserAuthId" ON public."Devices" USING btree ("UserAuthId");


--
-- Name: IX_Files_RecognitionId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Files_RecognitionId" ON public."Files" USING btree ("RecognitionId");


--
-- Name: IX_Functions_DepartmentId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Functions_DepartmentId" ON public."Functions" USING btree ("DepartmentId");


--
-- Name: IX_GiftedPoints_PointId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_GiftedPoints_PointId" ON public."GiftedPoints" USING btree ("PointId");


--
-- Name: IX_Notifications_UserId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Notifications_UserId" ON public."Notifications" USING btree ("UserId");


--
-- Name: IX_Objectfs_UserId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Objectfs_UserId" ON public."Objectfs" USING btree ("UserId");


--
-- Name: IX_Points_UserId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IX_Points_UserId" ON public."Points" USING btree ("UserId");


--
-- Name: IX_RecognitionEvents_EventTypeId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_RecognitionEvents_EventTypeId" ON public."RecognitionEvents" USING btree ("EventTypeId");


--
-- Name: IX_RecognitionEvents_RecognitionId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_RecognitionEvents_RecognitionId" ON public."RecognitionEvents" USING btree ("RecognitionId");


--
-- Name: IX_Recognitions_RecognitionTypeId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Recognitions_RecognitionTypeId" ON public."Recognitions" USING btree ("RecognitionTypeId");


--
-- Name: IX_Recognitions_UserId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Recognitions_UserId" ON public."Recognitions" USING btree ("UserId");


--
-- Name: IX_TaskObjectifs_ObjectifId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_TaskObjectifs_ObjectifId" ON public."TaskObjectifs" USING btree ("ObjectifId");


--
-- Name: IX_TaskObjectifs_TaskId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_TaskObjectifs_TaskId" ON public."TaskObjectifs" USING btree ("TaskId");


--
-- Name: IX_Tasks_SkillId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Tasks_SkillId" ON public."Tasks" USING btree ("SkillId");


--
-- Name: IX_UserForgetPasswords_UserId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_UserForgetPasswords_UserId" ON public."UserForgetPasswords" USING btree ("UserId");


--
-- Name: IX_UsersAuth_UserForgetPasswordId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_UsersAuth_UserForgetPasswordId" ON public."UsersAuth" USING btree ("UserForgetPasswordId");


--
-- Name: IX_UsersAuth_UserId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IX_UsersAuth_UserId" ON public."UsersAuth" USING btree ("UserId");


--
-- Name: IX_Users_FunctionId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Users_FunctionId" ON public."Users" USING btree ("FunctionId");


--
-- Name: IX_Users_UserId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Users_UserId" ON public."Users" USING btree ("UserId");


--
-- Name: IX_WorkFlows_ObjectfId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_WorkFlows_ObjectfId" ON public."WorkFlows" USING btree ("ObjectfId");


--
-- Name: IX_WorkFlows_StautId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_WorkFlows_StautId" ON public."WorkFlows" USING btree ("StautId");


--
-- Name: IX_WorkflowDemandes_DemandeGiftShopId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_WorkflowDemandes_DemandeGiftShopId" ON public."WorkflowDemandes" USING btree ("DemandeGiftShopId");


--
-- Name: IX_WorkflowDemandes_StatusDemandeId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_WorkflowDemandes_StatusDemandeId" ON public."WorkflowDemandes" USING btree ("StatusDemandeId");


--
-- Name: CollectedPoints FK_CollectedPoints_Points_PointId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CollectedPoints"
    ADD CONSTRAINT "FK_CollectedPoints_Points_PointId" FOREIGN KEY ("PointId") REFERENCES public."Points"("Id") ON DELETE RESTRICT;


--
-- Name: CommentaireObjectifs FK_CommentaireObjectifs_Objectfs_ObjectfId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CommentaireObjectifs"
    ADD CONSTRAINT "FK_CommentaireObjectifs_Objectfs_ObjectfId" FOREIGN KEY ("ObjectfId") REFERENCES public."Objectfs"("Id") ON DELETE RESTRICT;


--
-- Name: DemandeGiftShops FK_DemandeGiftShops_GiftShops_GiftShopId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."DemandeGiftShops"
    ADD CONSTRAINT "FK_DemandeGiftShops_GiftShops_GiftShopId" FOREIGN KEY ("GiftShopId") REFERENCES public."GiftShops"("Id") ON DELETE CASCADE;


--
-- Name: DemandeGiftShops FK_DemandeGiftShops_Users_UserId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."DemandeGiftShops"
    ADD CONSTRAINT "FK_DemandeGiftShops_Users_UserId" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") ON DELETE CASCADE;


--
-- Name: Devices FK_Devices_UsersAuth_UserAuthId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Devices"
    ADD CONSTRAINT "FK_Devices_UsersAuth_UserAuthId" FOREIGN KEY ("UserAuthId") REFERENCES public."UsersAuth"("Id") ON DELETE CASCADE;


--
-- Name: Files FK_Files_Recognitions_RecognitionId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Files"
    ADD CONSTRAINT "FK_Files_Recognitions_RecognitionId" FOREIGN KEY ("RecognitionId") REFERENCES public."Recognitions"("Id") ON DELETE RESTRICT;


--
-- Name: Functions FK_Functions_Departments_DepartmentId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Functions"
    ADD CONSTRAINT "FK_Functions_Departments_DepartmentId" FOREIGN KEY ("DepartmentId") REFERENCES public."Departments"("Id") ON DELETE RESTRICT;


--
-- Name: GiftedPoints FK_GiftedPoints_Points_PointId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."GiftedPoints"
    ADD CONSTRAINT "FK_GiftedPoints_Points_PointId" FOREIGN KEY ("PointId") REFERENCES public."Points"("Id") ON DELETE RESTRICT;


--
-- Name: Notifications FK_Notifications_Users_UserId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Notifications"
    ADD CONSTRAINT "FK_Notifications_Users_UserId" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") ON DELETE RESTRICT;


--
-- Name: Objectfs FK_Objectfs_Users_UserId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Objectfs"
    ADD CONSTRAINT "FK_Objectfs_Users_UserId" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") ON DELETE RESTRICT;


--
-- Name: Points FK_Points_Users_UserId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Points"
    ADD CONSTRAINT "FK_Points_Users_UserId" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") ON DELETE CASCADE;


--
-- Name: RecognitionEvents FK_RecognitionEvents_EventTypes_EventTypeId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."RecognitionEvents"
    ADD CONSTRAINT "FK_RecognitionEvents_EventTypes_EventTypeId" FOREIGN KEY ("EventTypeId") REFERENCES public."EventTypes"("Id") ON DELETE CASCADE;


--
-- Name: RecognitionEvents FK_RecognitionEvents_Recognitions_RecognitionId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."RecognitionEvents"
    ADD CONSTRAINT "FK_RecognitionEvents_Recognitions_RecognitionId" FOREIGN KEY ("RecognitionId") REFERENCES public."Recognitions"("Id") ON DELETE RESTRICT;


--
-- Name: Recognitions FK_Recognitions_RecognitionTypes_RecognitionTypeId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Recognitions"
    ADD CONSTRAINT "FK_Recognitions_RecognitionTypes_RecognitionTypeId" FOREIGN KEY ("RecognitionTypeId") REFERENCES public."RecognitionTypes"("Id") ON DELETE CASCADE;


--
-- Name: Recognitions FK_Recognitions_Users_UserId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Recognitions"
    ADD CONSTRAINT "FK_Recognitions_Users_UserId" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") ON DELETE RESTRICT;


--
-- Name: TaskObjectifs FK_TaskObjectifs_Objectfs_ObjectifId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."TaskObjectifs"
    ADD CONSTRAINT "FK_TaskObjectifs_Objectfs_ObjectifId" FOREIGN KEY ("ObjectifId") REFERENCES public."Objectfs"("Id") ON DELETE CASCADE;


--
-- Name: TaskObjectifs FK_TaskObjectifs_Tasks_TaskId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."TaskObjectifs"
    ADD CONSTRAINT "FK_TaskObjectifs_Tasks_TaskId" FOREIGN KEY ("TaskId") REFERENCES public."Tasks"("Id") ON DELETE CASCADE;


--
-- Name: Tasks FK_Tasks_Skills_SkillId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Tasks"
    ADD CONSTRAINT "FK_Tasks_Skills_SkillId" FOREIGN KEY ("SkillId") REFERENCES public."Skills"("Id") ON DELETE CASCADE;


--
-- Name: UserForgetPasswords FK_UserForgetPasswords_Users_UserId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."UserForgetPasswords"
    ADD CONSTRAINT "FK_UserForgetPasswords_Users_UserId" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") ON DELETE CASCADE;


--
-- Name: UsersAuth FK_UsersAuth_UserForgetPasswords_UserForgetPasswordId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."UsersAuth"
    ADD CONSTRAINT "FK_UsersAuth_UserForgetPasswords_UserForgetPasswordId" FOREIGN KEY ("UserForgetPasswordId") REFERENCES public."UserForgetPasswords"("Id") ON DELETE RESTRICT;


--
-- Name: UsersAuth FK_UsersAuth_Users_UserId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."UsersAuth"
    ADD CONSTRAINT "FK_UsersAuth_Users_UserId" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") ON DELETE CASCADE;


--
-- Name: Users FK_Users_Functions_FunctionId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "FK_Users_Functions_FunctionId" FOREIGN KEY ("FunctionId") REFERENCES public."Functions"("Id") ON DELETE RESTRICT;


--
-- Name: Users FK_Users_Users_UserId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "FK_Users_Users_UserId" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") ON DELETE RESTRICT;


--
-- Name: WorkFlows FK_WorkFlows_Objectfs_ObjectfId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."WorkFlows"
    ADD CONSTRAINT "FK_WorkFlows_Objectfs_ObjectfId" FOREIGN KEY ("ObjectfId") REFERENCES public."Objectfs"("Id") ON DELETE CASCADE;


--
-- Name: WorkFlows FK_WorkFlows_Stauts_StautId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."WorkFlows"
    ADD CONSTRAINT "FK_WorkFlows_Stauts_StautId" FOREIGN KEY ("StautId") REFERENCES public."Stauts"("Id") ON DELETE RESTRICT;


--
-- Name: WorkflowDemandes FK_WorkflowDemandes_DemandeGiftShops_DemandeGiftShopId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."WorkflowDemandes"
    ADD CONSTRAINT "FK_WorkflowDemandes_DemandeGiftShops_DemandeGiftShopId" FOREIGN KEY ("DemandeGiftShopId") REFERENCES public."DemandeGiftShops"("Id") ON DELETE CASCADE;


--
-- Name: WorkflowDemandes FK_WorkflowDemandes_StatusDemandes_StatusDemandeId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."WorkflowDemandes"
    ADD CONSTRAINT "FK_WorkflowDemandes_StatusDemandes_StatusDemandeId" FOREIGN KEY ("StatusDemandeId") REFERENCES public."StatusDemandes"("Id") ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

