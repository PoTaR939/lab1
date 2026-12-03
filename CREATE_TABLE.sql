BEGIN;

CREATE TABLE IF NOT EXISTS public."Senders"
(
    "Sender_id" serial NOT NULL,
    "Last_name" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "First_name" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "Middle_name" character varying(50) COLLATE pg_catalog."default",
    "Address" text COLLATE pg_catalog."default" NOT NULL,
    "Passport_data" character varying(20) COLLATE pg_catalog."default" NOT NULL,
    "Phone" character varying(20) COLLATE pg_catalog."default" NOT NULL,
    CONSTRAINT "Senders_pkey" PRIMARY KEY ("Sender_id")
);

CREATE TABLE IF NOT EXISTS public."Correspondence"
(
    "Track_number" character varying(20) COLLATE pg_catalog."default" NOT NULL,
    "Correspondence_type_id" integer NOT NULL,
    "Weight" numeric(10, 2) NOT NULL,
    "Length" numeric(10, 2) NOT NULL,
    "Width" numeric(10, 2) NOT NULL,
    "Height" numeric(10, 2) NOT NULL,
    "Sender_id" integer NOT NULL,
    "Stamps_amount" numeric(10, 2) NOT NULL,
    CONSTRAINT "Correspondence_pkey" PRIMARY KEY ("Track_number")
);

ALTER TABLE IF EXISTS public."Correspondence"
    ADD CONSTRAINT "Correspondence_Sender_id_fkey" FOREIGN KEY ("Sender_id")
    REFERENCES public."Senders" ("Sender_id") MATCH SIMPLE
    ON UPDATE CASCADE
    ON DELETE CASCADE;

END;
