--
-- PostgreSQL database dump
--

\restrict B8UjuRY4AdEiGSb6fIOfTNnrRFXjyTEhTNFzUaU7QgaGPowsJG3l9I5ErytdRgD

-- Dumped from database version 16.15
-- Dumped by pg_dump version 16.15

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE IF EXISTS ONLY public."Reviews" DROP CONSTRAINT IF EXISTS "Reviews_UserID_fkey";
ALTER TABLE IF EXISTS ONLY public."Reviews" DROP CONSTRAINT IF EXISTS "Reviews_CopyID_fkey";
ALTER TABLE IF EXISTS ONLY public."Reviews" DROP CONSTRAINT IF EXISTS "Reviews_BookID_fkey";
ALTER TABLE IF EXISTS ONLY public."Payments" DROP CONSTRAINT IF EXISTS "Payments_OrderID_fkey";
ALTER TABLE IF EXISTS ONLY public."Orders" DROP CONSTRAINT IF EXISTS "Orders_UserID_fkey";
ALTER TABLE IF EXISTS ONLY public."OrderStatusHistory" DROP CONSTRAINT IF EXISTS "OrderStatusHistory_OrderID_fkey";
ALTER TABLE IF EXISTS ONLY public."OrderCopyServices" DROP CONSTRAINT IF EXISTS "OrderCopyServices_ServiceID_fkey";
ALTER TABLE IF EXISTS ONLY public."OrderCopyServices" DROP CONSTRAINT IF EXISTS "OrderCopyServices_OrderID_fkey";
ALTER TABLE IF EXISTS ONLY public."OrderCopyServices" DROP CONSTRAINT IF EXISTS "OrderCopyServices_CopyID_fkey";
ALTER TABLE IF EXISTS ONLY public."OrderBookCopies" DROP CONSTRAINT IF EXISTS "OrderBookCopies_OrderID_fkey";
ALTER TABLE IF EXISTS ONLY public."OrderBookCopies" DROP CONSTRAINT IF EXISTS "OrderBookCopies_CopyID_fkey";
ALTER TABLE IF EXISTS ONLY public."Likes" DROP CONSTRAINT IF EXISTS "Likes_UserID_fkey";
ALTER TABLE IF EXISTS ONLY public."Likes" DROP CONSTRAINT IF EXISTS "Likes_PostID_fkey";
ALTER TABLE IF EXISTS ONLY public."ImagesBookCopies" DROP CONSTRAINT IF EXISTS "ImagesBookCopies_CopyID_fkey";
ALTER TABLE IF EXISTS ONLY public."ImagesBlogPosts" DROP CONSTRAINT IF EXISTS "ImagesBlogPosts_PostID_fkey";
ALTER TABLE IF EXISTS ONLY public."Delivery" DROP CONSTRAINT IF EXISTS "Delivery_OrderID_fkey";
ALTER TABLE IF EXISTS ONLY public."CartBookCopies" DROP CONSTRAINT IF EXISTS "CartBookCopies_UserID_fkey";
ALTER TABLE IF EXISTS ONLY public."CartBookCopies" DROP CONSTRAINT IF EXISTS "CartBookCopies_CopyID_fkey";
ALTER TABLE IF EXISTS ONLY public."Books" DROP CONSTRAINT IF EXISTS "Books_PublisherID_fkey";
ALTER TABLE IF EXISTS ONLY public."BookCopies" DROP CONSTRAINT IF EXISTS "BookCopies_BookID_fkey";
ALTER TABLE IF EXISTS ONLY public."BookCategories" DROP CONSTRAINT IF EXISTS "BookCategories_CategoryID_fkey";
ALTER TABLE IF EXISTS ONLY public."BookCategories" DROP CONSTRAINT IF EXISTS "BookCategories_BookID_fkey";
ALTER TABLE IF EXISTS ONLY public."BookAuthors" DROP CONSTRAINT IF EXISTS "BookAuthors_BookID_fkey";
ALTER TABLE IF EXISTS ONLY public."BookAuthors" DROP CONSTRAINT IF EXISTS "BookAuthors_AuthorID_fkey";
ALTER TABLE IF EXISTS ONLY public."BlogPosts" DROP CONSTRAINT IF EXISTS "BlogPosts_UserID_fkey";
ALTER TABLE IF EXISTS ONLY public."BlogPosts" DROP CONSTRAINT IF EXISTS "BlogPosts_ParentID_fkey";
ALTER TABLE IF EXISTS ONLY public."BlogPosts" DROP CONSTRAINT IF EXISTS "BlogPosts_BookID_fkey";
ALTER TABLE IF EXISTS ONLY public."AddressesCustomer" DROP CONSTRAINT IF EXISTS "AddressesCustomer_UserID_fkey";
DROP INDEX IF EXISTS public."Users_Username_key";
DROP INDEX IF EXISTS public."Users_Phone_key";
DROP INDEX IF EXISTS public."Users_Email_key";
DROP INDEX IF EXISTS public."Reviews_CopyID_key";
DROP INDEX IF EXISTS public."Publishers_Name_key";
DROP INDEX IF EXISTS public."Payments_OrderID_key";
DROP INDEX IF EXISTS public."Orders_OrderCode_key";
DROP INDEX IF EXISTS public."Delivery_OrderID_key";
DROP INDEX IF EXISTS public."Categories_Name_key";
DROP INDEX IF EXISTS public."Books_Title_idx";
DROP INDEX IF EXISTS public."BookCopies_Price_idx";
DROP INDEX IF EXISTS public."BookCopies_ConditionPercent_idx";
DROP INDEX IF EXISTS public."Authors_Name_key";
ALTER TABLE IF EXISTS ONLY public._prisma_migrations DROP CONSTRAINT IF EXISTS _prisma_migrations_pkey;
ALTER TABLE IF EXISTS ONLY public."Users" DROP CONSTRAINT IF EXISTS "Users_pkey";
ALTER TABLE IF EXISTS ONLY public."Services" DROP CONSTRAINT IF EXISTS "Services_pkey";
ALTER TABLE IF EXISTS ONLY public."Reviews" DROP CONSTRAINT IF EXISTS "Reviews_pkey";
ALTER TABLE IF EXISTS ONLY public."Publishers" DROP CONSTRAINT IF EXISTS "Publishers_pkey";
ALTER TABLE IF EXISTS ONLY public."Payments" DROP CONSTRAINT IF EXISTS "Payments_pkey";
ALTER TABLE IF EXISTS ONLY public."Orders" DROP CONSTRAINT IF EXISTS "Orders_pkey";
ALTER TABLE IF EXISTS ONLY public."OrderStatusHistory" DROP CONSTRAINT IF EXISTS "OrderStatusHistory_pkey";
ALTER TABLE IF EXISTS ONLY public."OrderCopyServices" DROP CONSTRAINT IF EXISTS "OrderCopyServices_pkey";
ALTER TABLE IF EXISTS ONLY public."OrderBookCopies" DROP CONSTRAINT IF EXISTS "OrderBookCopies_pkey";
ALTER TABLE IF EXISTS ONLY public."Likes" DROP CONSTRAINT IF EXISTS "Likes_pkey";
ALTER TABLE IF EXISTS ONLY public."ImagesBookCopies" DROP CONSTRAINT IF EXISTS "ImagesBookCopies_pkey";
ALTER TABLE IF EXISTS ONLY public."ImagesBlogPosts" DROP CONSTRAINT IF EXISTS "ImagesBlogPosts_pkey";
ALTER TABLE IF EXISTS ONLY public."Delivery" DROP CONSTRAINT IF EXISTS "Delivery_pkey";
ALTER TABLE IF EXISTS ONLY public."Categories" DROP CONSTRAINT IF EXISTS "Categories_pkey";
ALTER TABLE IF EXISTS ONLY public."CartBookCopies" DROP CONSTRAINT IF EXISTS "CartBookCopies_pkey";
ALTER TABLE IF EXISTS ONLY public."Books" DROP CONSTRAINT IF EXISTS "Books_pkey";
ALTER TABLE IF EXISTS ONLY public."BookCopies" DROP CONSTRAINT IF EXISTS "BookCopies_pkey";
ALTER TABLE IF EXISTS ONLY public."BookCategories" DROP CONSTRAINT IF EXISTS "BookCategories_pkey";
ALTER TABLE IF EXISTS ONLY public."BookAuthors" DROP CONSTRAINT IF EXISTS "BookAuthors_pkey";
ALTER TABLE IF EXISTS ONLY public."BlogPosts" DROP CONSTRAINT IF EXISTS "BlogPosts_pkey";
ALTER TABLE IF EXISTS ONLY public."Authors" DROP CONSTRAINT IF EXISTS "Authors_pkey";
ALTER TABLE IF EXISTS ONLY public."AddressesCustomer" DROP CONSTRAINT IF EXISTS "AddressesCustomer_pkey";
DROP TABLE IF EXISTS public._prisma_migrations;
DROP TABLE IF EXISTS public."Users";
DROP TABLE IF EXISTS public."Services";
DROP TABLE IF EXISTS public."Reviews";
DROP TABLE IF EXISTS public."Publishers";
DROP TABLE IF EXISTS public."Payments";
DROP TABLE IF EXISTS public."Orders";
DROP TABLE IF EXISTS public."OrderStatusHistory";
DROP TABLE IF EXISTS public."OrderCopyServices";
DROP TABLE IF EXISTS public."OrderBookCopies";
DROP TABLE IF EXISTS public."Likes";
DROP TABLE IF EXISTS public."ImagesBookCopies";
DROP TABLE IF EXISTS public."ImagesBlogPosts";
DROP TABLE IF EXISTS public."Delivery";
DROP TABLE IF EXISTS public."Categories";
DROP TABLE IF EXISTS public."CartBookCopies";
DROP TABLE IF EXISTS public."Books";
DROP TABLE IF EXISTS public."BookCopies";
DROP TABLE IF EXISTS public."BookCategories";
DROP TABLE IF EXISTS public."BookAuthors";
DROP TABLE IF EXISTS public."BlogPosts";
DROP TABLE IF EXISTS public."Authors";
DROP TABLE IF EXISTS public."AddressesCustomer";
DROP EXTENSION IF EXISTS unaccent;
--
-- Name: unaccent; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS unaccent WITH SCHEMA public;


--
-- Name: EXTENSION unaccent; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION unaccent IS 'text search dictionary that removes accents';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: AddressesCustomer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."AddressesCustomer" (
    "UserID" text NOT NULL,
    "Address" text NOT NULL
);


ALTER TABLE public."AddressesCustomer" OWNER TO postgres;

--
-- Name: Authors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Authors" (
    "AuthorID" text NOT NULL,
    "Name" text NOT NULL
);


ALTER TABLE public."Authors" OWNER TO postgres;

--
-- Name: BlogPosts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."BlogPosts" (
    "PostID" text NOT NULL,
    "BookID" text,
    "UserID" text NOT NULL,
    "ParentID" text,
    "Content" text NOT NULL,
    "Status" text DEFAULT 'PUBLISHED'::text NOT NULL,
    "CreatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "UpdatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."BlogPosts" OWNER TO postgres;

--
-- Name: BookAuthors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."BookAuthors" (
    "BookID" text NOT NULL,
    "AuthorID" text NOT NULL
);


ALTER TABLE public."BookAuthors" OWNER TO postgres;

--
-- Name: BookCategories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."BookCategories" (
    "BookID" text NOT NULL,
    "CategoryID" text NOT NULL
);


ALTER TABLE public."BookCategories" OWNER TO postgres;

--
-- Name: BookCopies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."BookCopies" (
    "CopyID" text NOT NULL,
    "BookID" text NOT NULL,
    "ConditionPercent" integer NOT NULL,
    "DamageDescription" text,
    "Price" numeric(12,2) NOT NULL,
    "Status" text DEFAULT 'AVAILABLE'::text NOT NULL,
    "CreatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."BookCopies" OWNER TO postgres;

--
-- Name: Books; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Books" (
    "BookID" text NOT NULL,
    "PublisherID" text NOT NULL,
    "Title" text NOT NULL,
    "AgeGroup" text,
    "Description" text,
    "CoverImage" text,
    "Status" text DEFAULT 'AVAILABLE'::text NOT NULL,
    "IsRecommended" boolean DEFAULT false NOT NULL,
    "CreatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Books" OWNER TO postgres;

--
-- Name: CartBookCopies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."CartBookCopies" (
    "UserID" text NOT NULL,
    "CopyID" text NOT NULL
);


ALTER TABLE public."CartBookCopies" OWNER TO postgres;

--
-- Name: Categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Categories" (
    "CategoryID" text NOT NULL,
    "Name" text NOT NULL
);


ALTER TABLE public."Categories" OWNER TO postgres;

--
-- Name: Delivery; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Delivery" (
    "DeliveryID" text NOT NULL,
    "OrderID" text NOT NULL,
    "RecipientName" text NOT NULL,
    "RecipientPhone" text NOT NULL,
    "RecipientAddress" text NOT NULL,
    "DeliveryNote" text,
    "ShippingFee" numeric(12,2) DEFAULT 0 NOT NULL,
    "TrackingCode" text,
    "ShippingStatus" text DEFAULT 'PENDING'::text NOT NULL,
    "HandedOverAt" timestamp(3) without time zone,
    "DeliveredAt" timestamp(3) without time zone
);


ALTER TABLE public."Delivery" OWNER TO postgres;

--
-- Name: ImagesBlogPosts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."ImagesBlogPosts" (
    "PostID" text NOT NULL,
    "ImageUrl" text NOT NULL
);


ALTER TABLE public."ImagesBlogPosts" OWNER TO postgres;

--
-- Name: ImagesBookCopies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."ImagesBookCopies" (
    "CopyID" text NOT NULL,
    "ImageUrl" text NOT NULL
);


ALTER TABLE public."ImagesBookCopies" OWNER TO postgres;

--
-- Name: Likes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Likes" (
    "UserID" text NOT NULL,
    "PostID" text NOT NULL
);


ALTER TABLE public."Likes" OWNER TO postgres;

--
-- Name: OrderBookCopies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."OrderBookCopies" (
    "OrderID" text NOT NULL,
    "CopyID" text NOT NULL,
    "PriceAtOrder" numeric(12,2) NOT NULL
);


ALTER TABLE public."OrderBookCopies" OWNER TO postgres;

--
-- Name: OrderCopyServices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."OrderCopyServices" (
    "OrderID" text NOT NULL,
    "CopyID" text NOT NULL,
    "ServiceID" text NOT NULL,
    "PriceAtOrderService" numeric(12,2) NOT NULL,
    "Message" text
);


ALTER TABLE public."OrderCopyServices" OWNER TO postgres;

--
-- Name: OrderStatusHistory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."OrderStatusHistory" (
    "StatusID" text NOT NULL,
    "OrderID" text NOT NULL,
    "Timestamp" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "Status" text NOT NULL,
    "Note" text
);


ALTER TABLE public."OrderStatusHistory" OWNER TO postgres;

--
-- Name: Orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Orders" (
    "OrderID" text NOT NULL,
    "UserID" text NOT NULL,
    "OrderCode" text NOT NULL,
    "Status" text DEFAULT 'PENDING'::text NOT NULL,
    "TotalAmount" numeric(12,2) NOT NULL,
    "Date" date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "Time" time without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Orders" OWNER TO postgres;

--
-- Name: Payments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Payments" (
    "PayID" text NOT NULL,
    "OrderID" text NOT NULL,
    "Method" text NOT NULL,
    "PaymentStatus" text DEFAULT 'PENDING'::text NOT NULL,
    "Amount" numeric(12,2) NOT NULL,
    "ConfirmedAt" timestamp(3) without time zone
);


ALTER TABLE public."Payments" OWNER TO postgres;

--
-- Name: Publishers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Publishers" (
    "PublisherID" text NOT NULL,
    "Name" text NOT NULL
);


ALTER TABLE public."Publishers" OWNER TO postgres;

--
-- Name: Reviews; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Reviews" (
    "ReviewsID" text NOT NULL,
    "UserID" text NOT NULL,
    "BookID" text NOT NULL,
    "Rating" integer NOT NULL,
    "Comment" text NOT NULL,
    "CreatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "UpdatedAt" timestamp(3) without time zone NOT NULL,
    "CopyID" text NOT NULL
);


ALTER TABLE public."Reviews" OWNER TO postgres;

--
-- Name: Services; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Services" (
    "ServiceID" text NOT NULL,
    "Name" text NOT NULL,
    "Price" numeric(12,2) NOT NULL,
    "IsActive" boolean DEFAULT true NOT NULL
);


ALTER TABLE public."Services" OWNER TO postgres;

--
-- Name: Users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Users" (
    "UserID" text NOT NULL,
    "Username" text NOT NULL,
    "FirstName" text NOT NULL,
    "LastName" text NOT NULL,
    "Email" text NOT NULL,
    "Phone" text NOT NULL,
    "PasswordHash" text NOT NULL,
    "Avatar" text,
    "Role" text DEFAULT 'USER'::text NOT NULL,
    "Status" text DEFAULT 'ACTIVE'::text NOT NULL,
    "CreatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Users" OWNER TO postgres;

--
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


ALTER TABLE public._prisma_migrations OWNER TO postgres;

--
-- Data for Name: AddressesCustomer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."AddressesCustomer" ("UserID", "Address") FROM stdin;
e90851a4-1b00-4cab-9c66-37f59e75afd9	268 Lý Thường Kiệt, Phường 14, Quận 10, TP.HCM
\.


--
-- Data for Name: Authors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Authors" ("AuthorID", "Name") FROM stdin;
e5ad42bd-3cb9-4b2a-bf5e-569cab4d9fc2	Agatha Christie
da415931-0294-4543-bf6a-d4a05fda41c0	Paulo Coelho
f1269040-9b5e-44c8-b81c-a5c56dedb438	Dan Brown
5969712f-9be8-44cc-868b-2cef5aa7c06a	Higashino Keigo
1474af1e-a33d-4362-b224-62c651da9405	Umberto Eco
085ed28d-fec8-4db1-bbb0-b6dbad347318	Fyodor Dostoevsky
cf21e8d1-b6d3-4596-b4c8-aee33683cd19	Jeffrey Archer
d1968a1b-e2fa-495d-9907-2f4c67d1cc0b	J.K. Rowling
dbcc1b04-6861-4ef6-a59a-526ea7136ce9	J.R.R. Tolkien
b47d9032-2dc6-4b09-8bce-575769c36f34	Frank Herbert
c526205a-c271-434e-a744-a7800f75b1d4	George Orwell
d3b3dde9-67f5-4575-914d-861709f07ab8	Douglas Adams
d9325f56-667d-493f-a613-6b21f39638b5	Stephen King
e277c2fa-0d9f-4b99-bafa-a965ac6cefb4	Bram Stoker
d1592dea-c579-4534-a662-631229c2e458	Casey McQuiston
9272e66c-f89a-4c4d-93f9-5f0d76e064ec	André Aciman
b133b6ae-5667-48e8-899a-70c4d13b1731	Emily Brontë
eca5960b-61e4-4a10-8802-197f9a054b15	Jane Austen
3b6a8340-1659-4902-b80e-4984a298cb01	Yann Martel
b52a2aa9-1d0e-49f3-9ee3-85b1bf58acc1	J.D. Salinger
72b78ab0-b656-464e-a1ea-b5b3e4445408	Hector Malot
4400267d-fb66-4ab7-ad31-76acdfa62366	Antoine de Saint-Exupéry
0a056df4-a110-43bb-b21d-5be361331428	Arthur Conan Doyle
22e72343-db33-4b63-a748-a96b2b5cee81	Nguyễn Nhật Ánh
\.


--
-- Data for Name: BlogPosts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") FROM stdin;
a2a49f65-590c-432b-83ad-b5fb8577adf0	156b81f7-f2cf-4379-8259-8ab0b5062152	3c66779b-232b-452e-88ae-5c022e93f615	\N	Truyện dở, đọc không hiểu gì	PUBLISHED	2026-11-23 07:36:57.605	2026-11-23 07:36:04.992
0a87677f-3fda-4007-a555-406e8bfe7c17	537e2501-5a08-42cf-9054-a807e66bbee7	3c66779b-232b-452e-88ae-5c022e93f615	\N	Quá hay	PUBLISHED	2026-11-11 07:39:41.003	2026-11-23 07:37:29.066
af7288b2-4729-4beb-b73d-ec08e49ecbaf	794d9327-52f6-4979-82ac-7f9061947ab4	e90851a4-1b00-4cab-9c66-37f59e75afd9	\N	Một cuốn sách đáng suy ngẫm về hành trình trưởng thành của mỗi con người.	PUBLISHED	2026-11-23 17:38:02.36	2026-11-23 17:38:02.36
532b2f97-9368-4395-9ff5-01bb5dcacc04	794d9327-52f6-4979-82ac-7f9061947ab4	e90851a4-1b00-4cab-9c66-37f59e75afd9	af7288b2-4729-4beb-b73d-ec08e49ecbaf	Mình cũng rất thích chương cuối của cuốn sách này!	PUBLISHED	2026-11-23 17:40:37.819	2026-11-23 17:40:37.819
\.


--
-- Data for Name: BookAuthors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."BookAuthors" ("BookID", "AuthorID") FROM stdin;
9c9d3972-879b-448c-ad03-0ae6cfb3cae7	5969712f-9be8-44cc-868b-2cef5aa7c06a
480915b1-1ff0-4c62-9b72-09933cca4cb8	5969712f-9be8-44cc-868b-2cef5aa7c06a
c3f38f99-cab5-4e3b-89f6-ba3d4d3edb60	0a056df4-a110-43bb-b21d-5be361331428
b4771055-0835-4859-b106-1ad27d90383a	22e72343-db33-4b63-a748-a96b2b5cee81
ecdfee97-9a0a-4dd2-92cc-bdf7634e5756	d9325f56-667d-493f-a613-6b21f39638b5
b43095e0-ae4e-45a9-9f23-bb6cb00d1d72	d9325f56-667d-493f-a613-6b21f39638b5
ddd5baa5-765e-4caf-93dc-d0d09265a42c	eca5960b-61e4-4a10-8802-197f9a054b15
d1aaedee-58d1-43eb-82fd-a83b04f6a17a	085ed28d-fec8-4db1-bbb0-b6dbad347318
252b46eb-3cb6-4357-b52e-221cd497bcf2	f1269040-9b5e-44c8-b81c-a5c56dedb438
0c1afb02-3f75-4ba1-8956-e4095eeaa748	e5ad42bd-3cb9-4b2a-bf5e-569cab4d9fc2
879377b9-56b8-4acd-a061-d94af6b193d0	e5ad42bd-3cb9-4b2a-bf5e-569cab4d9fc2
8d0d6039-b86b-49a4-b604-8289d67d1cc0	e5ad42bd-3cb9-4b2a-bf5e-569cab4d9fc2
\.


--
-- Data for Name: BookCategories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."BookCategories" ("BookID", "CategoryID") FROM stdin;
b43095e0-ae4e-45a9-9f23-bb6cb00d1d72	61deab73-2c48-4d74-ac06-4048968fdae8
79444caa-c96b-477d-ae58-1296c74816e2	58d9e986-2a8e-43fc-ae2a-2717261f0b4f
537e2501-5a08-42cf-9054-a807e66bbee7	cecfd93b-d182-4419-bf0f-0e8ef49e41a5
5cfc6059-c51d-4a82-906c-286d522a76e8	14bb0412-1533-409c-9c0a-f6adef9bca1d
5cfc6059-c51d-4a82-906c-286d522a76e8	58d9e986-2a8e-43fc-ae2a-2717261f0b4f
5cfc6059-c51d-4a82-906c-286d522a76e8	f83cd615-9494-4705-b045-2ecf5e66b21c
156b81f7-f2cf-4379-8259-8ab0b5062152	14bb0412-1533-409c-9c0a-f6adef9bca1d
252b46eb-3cb6-4357-b52e-221cd497bcf2	306f4ed5-56c7-4f3e-846e-16c972a486ac
252b46eb-3cb6-4357-b52e-221cd497bcf2	70e055a0-9ac2-430c-9a7c-26d3ed5f0c7c
252b46eb-3cb6-4357-b52e-221cd497bcf2	3e259edc-bc3e-467b-b5cb-41524e8788b1
480915b1-1ff0-4c62-9b72-09933cca4cb8	3e259edc-bc3e-467b-b5cb-41524e8788b1
9c9d3972-879b-448c-ad03-0ae6cfb3cae7	3e259edc-bc3e-467b-b5cb-41524e8788b1
9c9d3972-879b-448c-ad03-0ae6cfb3cae7	a1253883-7c6b-49d0-ae68-f017bacce089
0c1afb02-3f75-4ba1-8956-e4095eeaa748	3e259edc-bc3e-467b-b5cb-41524e8788b1
8d0d6039-b86b-49a4-b604-8289d67d1cc0	3e259edc-bc3e-467b-b5cb-41524e8788b1
879377b9-56b8-4acd-a061-d94af6b193d0	3e259edc-bc3e-467b-b5cb-41524e8788b1
\.


--
-- Data for Name: BookCopies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") FROM stdin;
81cec501-0e07-4f2c-a3f4-562c6b6aaaff	794d9327-52f6-4979-82ac-7f9061947ab4	80	\N	45000.00	AVAILABLE	2026-11-11 07:37:24.482
b0856ea0-3a76-44f1-8c61-cd937988d932	794d9327-52f6-4979-82ac-7f9061947ab4	90	\N	50000.00	SOLD	2026-11-11 07:37:24.482
33ee24a2-5ca5-4304-b7a0-db8e0d2b1df7	27103357-b2d0-4cfd-8888-acc9c45d5212	50	cong góc, bị ố	50000.00	AVAILABLE	2026-11-23 07:35:47.291
696edd9d-c88d-49ba-b30e-b7cf322a6354	0c1afb02-3f75-4ba1-8956-e4095eeaa748	95	\N	100000.00	AVAILABLE	2026-11-23 09:53:03.027
086610c8-e382-4e76-8813-238c2e6c2138	9c9d3972-879b-448c-ad03-0ae6cfb3cae7	90	\N	70000.00	AVAILABLE	2026-11-23 07:34:45.655
0b39afb4-01dc-49fb-9c89-f8dba621aa28	156b81f7-f2cf-4379-8259-8ab0b5062152	80	\N	60000.00	SOLD	2026-11-10 01:34:02.951
23767ef4-b375-4acf-964b-0a199779fb61	b43095e0-ae4e-45a9-9f23-bb6cb00d1d72	60	rách nhẹ ở bìa	50000.00	AVAILABLE	2026-11-23 09:53:03.027
d1edce56-4a14-40ff-9b89-4167af729657	794d9327-52f6-4979-82ac-7f9061947ab4	70	\N	40000.00	SOLD	2026-11-11 07:37:24.482
\.


--
-- Data for Name: Books; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") FROM stdin;
537e2501-5a08-42cf-9054-a807e66bbee7	396ceaa0-e83a-4cbf-9f36-6225e2262533	Tây Du Ký	\N	\N	\N	AVAILABLE	f	2026-11-10 02:11:31.119
156b81f7-f2cf-4379-8259-8ab0b5062152	8878e85a-5804-4e40-a492-3f18ba463a65	Harry Potter và Môn Độc chất học	\N	\N	\N	AVAILABLE	t	2026-11-10 01:22:58.934
5cfc6059-c51d-4a82-906c-286d522a76e8	09548b4f-cef8-4598-b4e7-9a5e489a36d6	Nhà Giả Kim	\N	\N	\N	AVAILABLE	f	2026-11-10 15:16:34.016
252b46eb-3cb6-4357-b52e-221cd497bcf2	180cd7ff-717b-4637-b55e-8ee7d33a67b7	Hỏa Ngục	\N	\N	\N	AVAILABLE	f	2026-11-10 15:16:34.016
9c9d3972-879b-448c-ad03-0ae6cfb3cae7	10447b9d-5b29-436e-81db-89ee323894a1	Phía Sau Nghi Can X	\N	\N	\N	AVAILABLE	f	2026-11-10 15:16:34.016
0b0d4cf9-0bde-41ae-ae06-67598bdf4928	09548b4f-cef8-4598-b4e7-9a5e489a36d6	Tên Của Đóa Hồng	\N	\N	\N	AVAILABLE	f	2026-11-10 15:16:34.016
d1aaedee-58d1-43eb-82fd-a83b04f6a17a	09548b4f-cef8-4598-b4e7-9a5e489a36d6	Tội Lỗi Và Hình Phạt	\N	\N	\N	AVAILABLE	f	2026-11-10 15:16:34.016
be1be9b7-4f1a-4a90-8f4b-b89d6fc3f237	b02c9815-fc98-40d8-9429-5d77d953d532	Hai Số Phận	\N	\N	\N	AVAILABLE	f	2026-11-10 15:17:47.504
79444caa-c96b-477d-ae58-1296c74816e2	10447b9d-5b29-436e-81db-89ee323894a1	The Lord of the Rings	\N	\N	\N	AVAILABLE	f	2026-11-10 02:11:02.408
d008b8c4-2964-48e0-a678-8231ac268ab0	10447b9d-5b29-436e-81db-89ee323894a1	Dune	\N	\N	\N	AVAILABLE	f	2026-11-10 15:24:54.525
4d1ca733-c0ca-4703-8389-c5e3d568cccf	09548b4f-cef8-4598-b4e7-9a5e489a36d6	1984	\N	\N	\N	AVAILABLE	f	2026-11-10 15:24:54.525
27103357-b2d0-4cfd-8888-acc9c45d5212	10447b9d-5b29-436e-81db-89ee323894a1	Bí Kíp Quá Giang Vào Dải Ngân Hà	\N	\N	\N	AVAILABLE	f	2026-11-10 15:24:54.525
ecdfee97-9a0a-4dd2-92cc-bdf7634e5756	09548b4f-cef8-4598-b4e7-9a5e489a36d6	The Shining	\N	\N	\N	AVAILABLE	f	2026-11-10 15:24:54.525
794d9327-52f6-4979-82ac-7f9061947ab4	09548b4f-cef8-4598-b4e7-9a5e489a36d6	Dracula	\N	\N	\N	AVAILABLE	f	2026-11-10 15:24:54.525
a3b4c50d-c0a6-4c9b-9d41-ec81a52ea871	10447b9d-5b29-436e-81db-89ee323894a1	Call Me by Your Name	\N	\N	\N	AVAILABLE	f	2026-11-10 15:24:54.525
bc0e7697-0799-42c5-9fbc-df3d7c1138a9	09548b4f-cef8-4598-b4e7-9a5e489a36d6	Đồi Gió Hú	\N	\N	\N	AVAILABLE	f	2026-11-10 15:24:54.525
5c5b3574-d8c6-4ab4-9695-4912a7b07f47	10447b9d-5b29-436e-81db-89ee323894a1	Cuộc Đời Của Pi	\N	\N	\N	AVAILABLE	f	2026-11-10 15:24:54.525
da5fa44b-cad7-4181-b517-8716e151464f	09548b4f-cef8-4598-b4e7-9a5e489a36d6	Bắt Trẻ Đồng Xanh	\N	\N	\N	AVAILABLE	f	2026-11-10 15:24:54.525
7a1d8137-632c-434b-9f4f-fcdec1a20004	396ceaa0-e83a-4cbf-9f36-6225e2262533	Không Gia Đình	\N	\N	\N	AVAILABLE	f	2026-11-10 15:24:54.525
877746e8-bb26-4790-9fcf-99ebc2a063e0	396ceaa0-e83a-4cbf-9f36-6225e2262533	Hoàng Tử Bé	\N	\N	\N	AVAILABLE	f	2026-11-10 15:24:54.525
c3f38f99-cab5-4e3b-89f6-ba3d4d3edb60	ceca7ae0-6dea-4bdc-8c2b-8ef4297c56f6	Sherlock Holmes	\N	\N	\N	AVAILABLE	f	2026-11-10 15:24:54.525
b4771055-0835-4859-b106-1ad27d90383a	b02c9815-fc98-40d8-9429-5d77d953d532	Tôi Là Beto	\N	\N	\N	AVAILABLE	f	2026-11-10 15:24:54.525
b43095e0-ae4e-45a9-9f23-bb6cb00d1d72	09548b4f-cef8-4598-b4e7-9a5e489a36d6	IT	\N	\N	\N	AVAILABLE	f	2026-11-10 02:11:51.318
0c1afb02-3f75-4ba1-8956-e4095eeaa748	d1876544-4e0c-40dc-bb2f-b55597731f3e	Và Rồi Chẳng Còn Ai	\N	“Mười…” Mười người bị lừa ra một hòn đảo nằm trơ trọi giữa biển khơi thuộc vịnh Devon, tất cả được bố trí cho ở trong một căn nhà. Tác giả của trò bịp này là một nhân vật bí hiểm có tên “U.N.Owen”.  “Chín…” Trong bữa ăn tối, một thông điệp được thu âm sẵn vang lên lần lượt buộc tội từng người đã gây ra những tội ác bí mật. Vào cuối buổi tối hôm đó, một vị khách đã thiệt mạng.  “Tám…” Bị kẹt lại giữa muôn trùng khơi vì giông bão cùng nỗi ám ảnh về một bài vè đếm ngược, từng người, từng người một… những vị khách trên đảo bắt đầu bỏ mạng. “Bảy…” Ai trong số mười người trên đảo là kẻ giết người, và liệu ai trong số họ có thể sống sót?  “Một trong những tác phẩm gây tò mò hay nhất, xuất sắc nhất của Christie.” – Tạp chí Observer “Kiệt tác của Agatha Christie.” – Tạp chí Spectator	\N	AVAILABLE	f	2026-11-23 07:49:52.318
879377b9-56b8-4acd-a061-d94af6b193d0	1100cc29-75b3-4391-8974-a7e4c51d4ccd	Án mạng trên chuyến tàu tốc hành Phương Đông	\N	Một tên giết người trên chuyến tàu tốc hành Phương Đông được phát hiện đã bị giết chết bởi 12 nhát dao khác nhau. Phải chăng hung thủ là người ngoài hay chính 12 hành khách - vốn có mối thù với hắn - thông đồng với nhau để trả thù? Thám tử Poirot đã ra tay và vụ án dần dần được làm sáng tỏ. Kết quả thu được không chỉ đơn thuần là câu trả lời cho vấn đề hung thủ là ai, mà chính là lương tâm của con người trước ánh sáng của công lí.  “Kẻ sát nhân đang đồng hành cùng chúng ta – trên chuyến tàu này…”  Vừa quá nửa đêm, chuyến tàu tốc hành Phương Đông nổi tiếng buộc phải ngừng lại vì tuyết rơi quá dày. Vào buổi sáng, tay triệu phú Simon Ratchett được phát hiện nằm chết trong toa riêng của mình với mười hai nhát dao, cửa khoang được khóa từ bên trong. Một trong những hành khách có mặt trên chuyến tàu là thủ phạm.  Một mình giữa cơn bão tuyết cùng nhân dạng mù mờ về tên sát nhân qua lời chứng của mọi người, thám tử Hercule Poirot phải tìm ra chân tướng kẻ thủ ác giữa mười hai kẻ thù của nạn nhân, trước khi tên giết người kịp đào thoát…  “Mô tả rất thực, quyển sách khiến độc giả mê hoặc và tò mò đến trang cuối cùng.” – Times Literary Supplement	\N	AVAILABLE	t	2026-11-23 07:49:52.318
8d0d6039-b86b-49a4-b604-8289d67d1cc0	b02c9815-fc98-40d8-9429-5d77d953d532	Vụ ám sát ông Roger Ackroyd	\N	Ở làng King’s Abbot, vụ tự sát của bà góa Ferrars làm dấy lên đồn đoán rằng bà đã giết chồng, bị tống tiền và có quan hệ mờ ám với ông Roger Ackroyd, một người giàu có trong làng. Tối hôm sau, ông Ackroyd bị giết trong phòng làm việc trước khi phát hiện được ai là kẻ tống tiền người đàn bà góa. Thám tử lừng danh Hercule Poirot ra tay phá án, với sự trợ giúp của bác sĩ James Sheppard.  Xuất bản lần đầu năm 1926, Vụ ám sát ông Roger Ackroyd nhanh chóng trở thành hiện tượng xuất bản và sau này được coi là tác phẩm kinh điển của dòng văn học trinh thám phổ thông, mở ra một kỷ nguyên mới cho văn chương thể loại này.	\N	AVAILABLE	f	2026-11-23 07:49:52.318
480915b1-1ff0-4c62-9b72-09933cca4cb8	74b0f7d6-1894-4387-a296-7b0090d58076	Bạch Dạ Hành	18+	\N	\N	AVAILABLE	f	2026-11-10 15:16:34.016
ddd5baa5-765e-4caf-93dc-d0d09265a42c	09548b4f-cef8-4598-b4e7-9a5e489a36d6	Kiêu Hãnh Và Định Kiến	\N	Tiểu thuyết của Jane Austen thực sự là những câu chuyện đích thực của trái tim. Sự quyến rũ của những tiểu thuyết ấy là mạch lãng mạn chảy ngầm dưới những câu chuyện tình, là tài phân tích tâm lý cảm xúc của nhân vật nữ một cách phi thường, là khả năng khắc họa những hình ảnh lý tưởng khác nhau của các chàng trai khiến trái tim độc giả nữ mê muội, là chất hài hước thể hiện một con mắt quan sát xã hội rất sắc sảo, là kết thúc có hậu khi tất cả các nhân vật nữ sau nhiều sóng gió đều tìm được tình yêu đích thực... Có lẽ Jane Austen không chỉ quá lãng mạn mà còn quá thông minh.  Kiêu hãnh và định kiến (Pride and Prejudice) là truyện được yêu thích nhất trong số các tác phẩm của Jane Austen. Truyện kể về cuộc đối đầu giữa cô Elizabeth Bennet, con gái của một gia đình trung lưu, và anh Fitzwilliam Darcy, một chủ đất giàu có. Mặc dù họ để tâm tìm hiểu lẫn nhau, tác giả đảo ngược ý niệm thông thường về 'thưở ban đầu': Tính kiêu hãnh về giai cấp và tài sản của mình cùng định kiến về vị thế thấp kém của gia đình Elizabeth khiến cho anh Darcy lúc đầu muốn tránh xa cô. Cùng lúc, cô Elizabeth cũng kiêu hãnh vì lòng tự trọng của mình và có định kiến với cung cách trưởng giả của Darcy, trở thành một người con gái khác xung quanh anh Darcy. Với tố chất nhạy bén, dí dỏm và cứng cỏi, Elizabeth được xem là một trong những nhân vật lôi cuốn nhất trong nền văn học Anh quốc.	\N	AVAILABLE	f	2026-11-10 15:24:54.525
\.


--
-- Data for Name: CartBookCopies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."CartBookCopies" ("UserID", "CopyID") FROM stdin;
3c66779b-232b-452e-88ae-5c022e93f615	d1edce56-4a14-40ff-9b89-4167af729657
4b02c8e4-d07b-4e39-aef0-f13ee6c2c0c3	696edd9d-c88d-49ba-b30e-b7cf322a6354
\.


--
-- Data for Name: Categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Categories" ("CategoryID", "Name") FROM stdin;
3e259edc-bc3e-467b-b5cb-41524e8788b1	Trinh thám
61deab73-2c48-4d74-ac06-4048968fdae8	Kinh dị
8ea110c4-e6cd-4d1c-9016-acadbf411dd4	Lãng mạn
70e055a0-9ac2-430c-9a7c-26d3ed5f0c7c	Hành động
58d9e986-2a8e-43fc-ae2a-2717261f0b4f	Phiêu lưu
383bcbc3-9521-4c1c-9c55-2906ef664c14	Lịch sử
45a8441f-1aaa-4389-8945-29c58d7a157e	Giáo dục
a1253883-7c6b-49d0-ae68-f017bacce089	Tâm lý - Xã hội
e3a950d6-9080-4772-9d39-8fc09f1d6d15	Siêu nhiên
b7805c97-d186-450e-8134-bcb9bd426a6f	Hài
724f8c2a-cf36-4279-aa5d-3d655f1491ea	Khoa học - Viễn tưởng
f83cd615-9494-4705-b045-2ecf5e66b21c	Cổ điển
f5590125-f418-4260-8d40-d92072f6aec5	Tội phạm
306f4ed5-56c7-4f3e-846e-16c972a486ac	Tôn giáo
14bb0412-1533-409c-9c0a-f6adef9bca1d	Triết học
78787ca6-d30d-49c8-9ffe-6c4858e308d1	LGBT
cecfd93b-d182-4419-bf0f-0e8ef49e41a5	Fantasy
\.


--
-- Data for Name: Delivery; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Delivery" ("DeliveryID", "OrderID", "RecipientName", "RecipientPhone", "RecipientAddress", "DeliveryNote", "ShippingFee", "TrackingCode", "ShippingStatus", "HandedOverAt", "DeliveredAt") FROM stdin;
c367123c-6caa-45c6-8573-a7e7e49218db	baef9678-c116-463f-a4e1-9f903fcc55e9				\N	0.00	\N	PENDING	\N	\N
21aef854-115f-468c-9b78-aa31119a3e33	324926d1-7c31-45bb-bdfe-54de464ef692	Nguyễn Văn A	0901234567	268 Lý Thường Kiệt, Phường 14, Quận 10, TP.HCM	Giao giờ hành chính	20000.00	\N	DELIVERED	\N	2026-11-23 16:20:35.865
3cc1c87d-b15a-4c22-9f06-1f74e70f3d39	43656fc7-eadc-4810-a67d-00d0d0214d83	Nguyễn Văn A	0901234567	123 Nguyễn Huệ, Phường Bến Nghé, Quận 1, TP.HCM	Test tạo đơn để hủy	20000.00	\N	PENDING	\N	\N
327996ce-7c43-4d65-b221-e7fda77608ee	354edf0a-1456-4ebb-bf70-c0665044207a	Nguyễn Văn A	0901234567	123 Nguyễn Huệ, Phường Bến Nghé, Quận 1, TP.HCM	Test tạo đơn để hủy	20000.00	\N	DELIVERED	\N	2026-11-23 17:31:18.495
\.


--
-- Data for Name: ImagesBlogPosts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."ImagesBlogPosts" ("PostID", "ImageUrl") FROM stdin;
\.


--
-- Data for Name: ImagesBookCopies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."ImagesBookCopies" ("CopyID", "ImageUrl") FROM stdin;
\.


--
-- Data for Name: Likes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Likes" ("UserID", "PostID") FROM stdin;
3c66779b-232b-452e-88ae-5c022e93f615	0a87677f-3fda-4007-a555-406e8bfe7c17
e90851a4-1b00-4cab-9c66-37f59e75afd9	af7288b2-4729-4beb-b73d-ec08e49ecbaf
\.


--
-- Data for Name: OrderBookCopies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."OrderBookCopies" ("OrderID", "CopyID", "PriceAtOrder") FROM stdin;
324926d1-7c31-45bb-bdfe-54de464ef692	0b39afb4-01dc-49fb-9c89-f8dba621aa28	60000.00
43656fc7-eadc-4810-a67d-00d0d0214d83	23767ef4-b375-4acf-964b-0a199779fb61	50000.00
354edf0a-1456-4ebb-bf70-c0665044207a	d1edce56-4a14-40ff-9b89-4167af729657	40000.00
\.


--
-- Data for Name: OrderCopyServices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."OrderCopyServices" ("OrderID", "CopyID", "ServiceID", "PriceAtOrderService", "Message") FROM stdin;
baef9678-c116-463f-a4e1-9f903fcc55e9	b0856ea0-3a76-44f1-8c61-cd937988d932	4c016207-0a17-4b5e-9ca9-427e214f1947	0.00	\N
\.


--
-- Data for Name: OrderStatusHistory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") FROM stdin;
51af1db3-fbaa-4a1c-ba35-d64a00275941	324926d1-7c31-45bb-bdfe-54de464ef692	2026-11-23 16:19:49.381	PENDING	Đơn hàng vừa được tạo
f1b5a7c0-7674-4f8f-93dd-6c3189ea7476	324926d1-7c31-45bb-bdfe-54de464ef692	2026-11-23 16:20:35.938	DELIVERED	Shipper đã giao hàng thành công cho khách
261a90e1-5da3-489f-803e-28de0abea22a	43656fc7-eadc-4810-a67d-00d0d0214d83	2026-11-23 16:24:36.401	PENDING	Đơn hàng vừa được tạo
adfdb946-a16e-4cc0-a9f5-f7b2906fcfe2	43656fc7-eadc-4810-a67d-00d0d0214d83	2026-11-23 16:25:17.071	CANCELLED	Người mua chủ động hủy đơn hàng
966d20a5-b7b2-489c-bdcd-6e5f89d4a7c3	354edf0a-1456-4ebb-bf70-c0665044207a	2026-11-23 17:31:11.09	PENDING	Đơn hàng vừa được tạo
464e4a28-6429-41be-abec-8749e628e736	354edf0a-1456-4ebb-bf70-c0665044207a	2026-11-23 17:31:18.499	DELIVERED	Shipper đã giao hàng thành công cho khách
\.


--
-- Data for Name: Orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Orders" ("OrderID", "UserID", "OrderCode", "Status", "TotalAmount", "Date", "Time") FROM stdin;
baef9678-c116-463f-a4e1-9f903fcc55e9	3c66779b-232b-452e-88ae-5c022e93f615		PENDING	0.00	2026-11-11	07:40:43.919
324926d1-7c31-45bb-bdfe-54de464ef692	e90851a4-1b00-4cab-9c66-37f59e75afd9	TH762913	COMPLETED	80000.00	2026-11-23	16:19:49.381
43656fc7-eadc-4810-a67d-00d0d0214d83	e90851a4-1b00-4cab-9c66-37f59e75afd9	TH387841	CANCELLED	70000.00	2026-11-23	16:24:36.401
354edf0a-1456-4ebb-bf70-c0665044207a	e90851a4-1b00-4cab-9c66-37f59e75afd9	TH464867	COMPLETED	60000.00	2026-11-23	17:31:11.09
\.


--
-- Data for Name: Payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Payments" ("PayID", "OrderID", "Method", "PaymentStatus", "Amount", "ConfirmedAt") FROM stdin;
611755f6-df0a-4813-8693-ad6526917dfa	324926d1-7c31-45bb-bdfe-54de464ef692	COD	PENDING	80000.00	\N
64b61616-4966-40aa-b5ac-44a20ae523ce	43656fc7-eadc-4810-a67d-00d0d0214d83	BANK_TRANSFER	PENDING	70000.00	\N
a6d4c0e3-d960-4848-ac8a-c8c1498eabed	354edf0a-1456-4ebb-bf70-c0665044207a	BANK_TRANSFER	PENDING	60000.00	\N
\.


--
-- Data for Name: Publishers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Publishers" ("PublisherID", "Name") FROM stdin;
396ceaa0-e83a-4cbf-9f36-6225e2262533	NXB Kim Đồng
1100cc29-75b3-4391-8974-a7e4c51d4ccd	NXB Bách Khoa
8878e85a-5804-4e40-a492-3f18ba463a65	NXB Trâm Anh
b02c9815-fc98-40d8-9429-5d77d953d532	NXB Trẻ
d1876544-4e0c-40dc-bb2f-b55597731f3e	NXB Phụ Nữ
09548b4f-cef8-4598-b4e7-9a5e489a36d6	NXB Văn Học
180cd7ff-717b-4637-b55e-8ee7d33a67b7	NXB Lao Động
10447b9d-5b29-436e-81db-89ee323894a1	NXB Hội Nhà Văn
74b0f7d6-1894-4387-a296-7b0090d58076	NXB Hà Nội
ceca7ae0-6dea-4bdc-8c2b-8ef4297c56f6	NXB Tổng Hợp TP.HCM
\.


--
-- Data for Name: Reviews; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Reviews" ("ReviewsID", "UserID", "BookID", "Rating", "Comment", "CreatedAt", "UpdatedAt", "CopyID") FROM stdin;
2f0dba71-1c09-4f0d-90ca-9aa15abb07cc	e90851a4-1b00-4cab-9c66-37f59e75afd9	27103357-b2d0-4cfd-8888-acc9c45d5212	5		2026-11-23 17:25:33.964	2026-11-23 17:29:39.717	33ee24a2-5ca5-4304-b7a0-db8e0d2b1df7
\.


--
-- Data for Name: Services; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Services" ("ServiceID", "Name", "Price", "IsActive") FROM stdin;
4c016207-0a17-4b5e-9ca9-427e214f1947	Bọc sách plastic	5000.00	t
1105b32e-cc3a-4569-8d27-cb15f93bb339	Gói quà nghệ thuật	15000.00	t
69f48c69-00d2-4e4a-aa52-8ec4f5bc710c	Tặng kèm Bookmark Thư Hải	2000.00	t
\.


--
-- Data for Name: Users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Users" ("UserID", "Username", "FirstName", "LastName", "Email", "Phone", "PasswordHash", "Avatar", "Role", "Status", "CreatedAt") FROM stdin;
4b02c8e4-d07b-4e39-aef0-f13ee6c2c0c3	user	Quản trị	Hệ thống	user@thuhai.vn	0901234567	$2b$10$ZdC2r/HVWlcloGHgcVYqdeRxxoJuyHyf3B60GADULhatlA6Ut0.FO	\N	USER	ACTIVE	2026-11-09 15:22:03.097
3c66779b-232b-452e-88ae-5c022e93f615	testuser_101	Văn B	Trần	testuser101@example.com	0909123456	$2b$10$203AhRt3d01hM.FLAGZJpepD1nPN07sgA6l3sHzZz5ACHMWUtnvV2	\N	USER	ACTIVE	2026-11-10 01:07:32.862
d0438ba9-beb7-490f-8e0f-0938664b1c5d	testuser_102	Văn B	Trần	testuser102@example.com	0909123457	$2b$10$EIvovrojEyK.2kGN2od5Dea.nC8tE8MkWMs7qd3GZ6tkbpSLN7/o.	\N	USER	ACTIVE	2026-11-23 00:29:20.737
eece4889-ae07-41b6-9917-4027ff628165	abcd1234	Thị A	Nguyễn	abcd1234@gmaill.com	0123456789		\N	USER	ACTIVE	2026-11-23 09:55:33.55
e90851a4-1b00-4cab-9c66-37f59e75afd9	nguyenvanabc	Văn A (Updated)	Nguyễn	nguyenvanabc@gmail.com	0909888777	$2b$10$3kdjWRljE3fcWC0.DsSxEeU43Ev31WV5tDVt2Wic5bSmHzT.HARgK	\N	USER	ACTIVE	2026-11-23 13:18:40.5
\.


--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
8e013de8-37c9-49f8-a5f3-b3e3b09bb20e	ef54313f6385bf521fa26a7905b2f198f3c9f8827e03db103807c7ffc5e2bfed	2026-11-09 18:33:25.824606+07	20261109113325_init_db	\N	\N	2026-11-09 18:33:25.282594+07	1
\.


--
-- Name: AddressesCustomer AddressesCustomer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AddressesCustomer"
    ADD CONSTRAINT "AddressesCustomer_pkey" PRIMARY KEY ("UserID", "Address");


--
-- Name: Authors Authors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Authors"
    ADD CONSTRAINT "Authors_pkey" PRIMARY KEY ("AuthorID");


--
-- Name: BlogPosts BlogPosts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."BlogPosts"
    ADD CONSTRAINT "BlogPosts_pkey" PRIMARY KEY ("PostID");


--
-- Name: BookAuthors BookAuthors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."BookAuthors"
    ADD CONSTRAINT "BookAuthors_pkey" PRIMARY KEY ("BookID", "AuthorID");


--
-- Name: BookCategories BookCategories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."BookCategories"
    ADD CONSTRAINT "BookCategories_pkey" PRIMARY KEY ("BookID", "CategoryID");


--
-- Name: BookCopies BookCopies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."BookCopies"
    ADD CONSTRAINT "BookCopies_pkey" PRIMARY KEY ("CopyID");


--
-- Name: Books Books_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Books"
    ADD CONSTRAINT "Books_pkey" PRIMARY KEY ("BookID");


--
-- Name: CartBookCopies CartBookCopies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CartBookCopies"
    ADD CONSTRAINT "CartBookCopies_pkey" PRIMARY KEY ("UserID", "CopyID");


--
-- Name: Categories Categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Categories"
    ADD CONSTRAINT "Categories_pkey" PRIMARY KEY ("CategoryID");


--
-- Name: Delivery Delivery_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Delivery"
    ADD CONSTRAINT "Delivery_pkey" PRIMARY KEY ("DeliveryID");


--
-- Name: ImagesBlogPosts ImagesBlogPosts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."ImagesBlogPosts"
    ADD CONSTRAINT "ImagesBlogPosts_pkey" PRIMARY KEY ("PostID", "ImageUrl");


--
-- Name: ImagesBookCopies ImagesBookCopies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."ImagesBookCopies"
    ADD CONSTRAINT "ImagesBookCopies_pkey" PRIMARY KEY ("CopyID", "ImageUrl");


--
-- Name: Likes Likes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Likes"
    ADD CONSTRAINT "Likes_pkey" PRIMARY KEY ("UserID", "PostID");


--
-- Name: OrderBookCopies OrderBookCopies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."OrderBookCopies"
    ADD CONSTRAINT "OrderBookCopies_pkey" PRIMARY KEY ("OrderID", "CopyID");


--
-- Name: OrderCopyServices OrderCopyServices_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."OrderCopyServices"
    ADD CONSTRAINT "OrderCopyServices_pkey" PRIMARY KEY ("OrderID", "CopyID", "ServiceID");


--
-- Name: OrderStatusHistory OrderStatusHistory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."OrderStatusHistory"
    ADD CONSTRAINT "OrderStatusHistory_pkey" PRIMARY KEY ("StatusID");


--
-- Name: Orders Orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Orders"
    ADD CONSTRAINT "Orders_pkey" PRIMARY KEY ("OrderID");


--
-- Name: Payments Payments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Payments"
    ADD CONSTRAINT "Payments_pkey" PRIMARY KEY ("PayID");


--
-- Name: Publishers Publishers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Publishers"
    ADD CONSTRAINT "Publishers_pkey" PRIMARY KEY ("PublisherID");


--
-- Name: Reviews Reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Reviews"
    ADD CONSTRAINT "Reviews_pkey" PRIMARY KEY ("ReviewsID");


--
-- Name: Services Services_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Services"
    ADD CONSTRAINT "Services_pkey" PRIMARY KEY ("ServiceID");


--
-- Name: Users Users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "Users_pkey" PRIMARY KEY ("UserID");


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- Name: Authors_Name_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Authors_Name_key" ON public."Authors" USING btree ("Name");


--
-- Name: BookCopies_ConditionPercent_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "BookCopies_ConditionPercent_idx" ON public."BookCopies" USING btree ("ConditionPercent");


--
-- Name: BookCopies_Price_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "BookCopies_Price_idx" ON public."BookCopies" USING btree ("Price");


--
-- Name: Books_Title_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Books_Title_idx" ON public."Books" USING btree ("Title");


--
-- Name: Categories_Name_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Categories_Name_key" ON public."Categories" USING btree ("Name");


--
-- Name: Delivery_OrderID_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Delivery_OrderID_key" ON public."Delivery" USING btree ("OrderID");


--
-- Name: Orders_OrderCode_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Orders_OrderCode_key" ON public."Orders" USING btree ("OrderCode");


--
-- Name: Payments_OrderID_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Payments_OrderID_key" ON public."Payments" USING btree ("OrderID");


--
-- Name: Publishers_Name_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Publishers_Name_key" ON public."Publishers" USING btree ("Name");


--
-- Name: Reviews_CopyID_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Reviews_CopyID_key" ON public."Reviews" USING btree ("CopyID");


--
-- Name: Users_Email_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Users_Email_key" ON public."Users" USING btree ("Email");


--
-- Name: Users_Phone_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Users_Phone_key" ON public."Users" USING btree ("Phone");


--
-- Name: Users_Username_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Users_Username_key" ON public."Users" USING btree ("Username");


--
-- Name: AddressesCustomer AddressesCustomer_UserID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AddressesCustomer"
    ADD CONSTRAINT "AddressesCustomer_UserID_fkey" FOREIGN KEY ("UserID") REFERENCES public."Users"("UserID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: BlogPosts BlogPosts_BookID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."BlogPosts"
    ADD CONSTRAINT "BlogPosts_BookID_fkey" FOREIGN KEY ("BookID") REFERENCES public."Books"("BookID") ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: BlogPosts BlogPosts_ParentID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."BlogPosts"
    ADD CONSTRAINT "BlogPosts_ParentID_fkey" FOREIGN KEY ("ParentID") REFERENCES public."BlogPosts"("PostID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: BlogPosts BlogPosts_UserID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."BlogPosts"
    ADD CONSTRAINT "BlogPosts_UserID_fkey" FOREIGN KEY ("UserID") REFERENCES public."Users"("UserID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: BookAuthors BookAuthors_AuthorID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."BookAuthors"
    ADD CONSTRAINT "BookAuthors_AuthorID_fkey" FOREIGN KEY ("AuthorID") REFERENCES public."Authors"("AuthorID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: BookAuthors BookAuthors_BookID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."BookAuthors"
    ADD CONSTRAINT "BookAuthors_BookID_fkey" FOREIGN KEY ("BookID") REFERENCES public."Books"("BookID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: BookCategories BookCategories_BookID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."BookCategories"
    ADD CONSTRAINT "BookCategories_BookID_fkey" FOREIGN KEY ("BookID") REFERENCES public."Books"("BookID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: BookCategories BookCategories_CategoryID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."BookCategories"
    ADD CONSTRAINT "BookCategories_CategoryID_fkey" FOREIGN KEY ("CategoryID") REFERENCES public."Categories"("CategoryID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: BookCopies BookCopies_BookID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."BookCopies"
    ADD CONSTRAINT "BookCopies_BookID_fkey" FOREIGN KEY ("BookID") REFERENCES public."Books"("BookID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Books Books_PublisherID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Books"
    ADD CONSTRAINT "Books_PublisherID_fkey" FOREIGN KEY ("PublisherID") REFERENCES public."Publishers"("PublisherID") ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: CartBookCopies CartBookCopies_CopyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CartBookCopies"
    ADD CONSTRAINT "CartBookCopies_CopyID_fkey" FOREIGN KEY ("CopyID") REFERENCES public."BookCopies"("CopyID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: CartBookCopies CartBookCopies_UserID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CartBookCopies"
    ADD CONSTRAINT "CartBookCopies_UserID_fkey" FOREIGN KEY ("UserID") REFERENCES public."Users"("UserID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Delivery Delivery_OrderID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Delivery"
    ADD CONSTRAINT "Delivery_OrderID_fkey" FOREIGN KEY ("OrderID") REFERENCES public."Orders"("OrderID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: ImagesBlogPosts ImagesBlogPosts_PostID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."ImagesBlogPosts"
    ADD CONSTRAINT "ImagesBlogPosts_PostID_fkey" FOREIGN KEY ("PostID") REFERENCES public."BlogPosts"("PostID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: ImagesBookCopies ImagesBookCopies_CopyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."ImagesBookCopies"
    ADD CONSTRAINT "ImagesBookCopies_CopyID_fkey" FOREIGN KEY ("CopyID") REFERENCES public."BookCopies"("CopyID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Likes Likes_PostID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Likes"
    ADD CONSTRAINT "Likes_PostID_fkey" FOREIGN KEY ("PostID") REFERENCES public."BlogPosts"("PostID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Likes Likes_UserID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Likes"
    ADD CONSTRAINT "Likes_UserID_fkey" FOREIGN KEY ("UserID") REFERENCES public."Users"("UserID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: OrderBookCopies OrderBookCopies_CopyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."OrderBookCopies"
    ADD CONSTRAINT "OrderBookCopies_CopyID_fkey" FOREIGN KEY ("CopyID") REFERENCES public."BookCopies"("CopyID") ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: OrderBookCopies OrderBookCopies_OrderID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."OrderBookCopies"
    ADD CONSTRAINT "OrderBookCopies_OrderID_fkey" FOREIGN KEY ("OrderID") REFERENCES public."Orders"("OrderID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: OrderCopyServices OrderCopyServices_CopyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."OrderCopyServices"
    ADD CONSTRAINT "OrderCopyServices_CopyID_fkey" FOREIGN KEY ("CopyID") REFERENCES public."BookCopies"("CopyID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: OrderCopyServices OrderCopyServices_OrderID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."OrderCopyServices"
    ADD CONSTRAINT "OrderCopyServices_OrderID_fkey" FOREIGN KEY ("OrderID") REFERENCES public."Orders"("OrderID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: OrderCopyServices OrderCopyServices_ServiceID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."OrderCopyServices"
    ADD CONSTRAINT "OrderCopyServices_ServiceID_fkey" FOREIGN KEY ("ServiceID") REFERENCES public."Services"("ServiceID") ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: OrderStatusHistory OrderStatusHistory_OrderID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."OrderStatusHistory"
    ADD CONSTRAINT "OrderStatusHistory_OrderID_fkey" FOREIGN KEY ("OrderID") REFERENCES public."Orders"("OrderID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Orders Orders_UserID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Orders"
    ADD CONSTRAINT "Orders_UserID_fkey" FOREIGN KEY ("UserID") REFERENCES public."Users"("UserID") ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Payments Payments_OrderID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Payments"
    ADD CONSTRAINT "Payments_OrderID_fkey" FOREIGN KEY ("OrderID") REFERENCES public."Orders"("OrderID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Reviews Reviews_BookID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Reviews"
    ADD CONSTRAINT "Reviews_BookID_fkey" FOREIGN KEY ("BookID") REFERENCES public."Books"("BookID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Reviews Reviews_CopyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Reviews"
    ADD CONSTRAINT "Reviews_CopyID_fkey" FOREIGN KEY ("CopyID") REFERENCES public."BookCopies"("CopyID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Reviews Reviews_UserID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Reviews"
    ADD CONSTRAINT "Reviews_UserID_fkey" FOREIGN KEY ("UserID") REFERENCES public."Users"("UserID") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict B8UjuRY4AdEiGSb6fIOfTNnrRFXjyTEhTNFzUaU7QgaGPowsJG3l9I5ErytdRgD