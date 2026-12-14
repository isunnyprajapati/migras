--
-- PostgreSQL database dump
--

\restrict bysxW5bv67keVTf6UMDHNo4Fr2qeYj8rUYNjigkYsxDrghN5GZzxUKGcKULTANY

-- Dumped from database version 18.4 (Homebrew)
-- Dumped by pg_dump version 18.4 (Homebrew)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: feed; Type: TABLE; Schema: public; Owner: sunny
--

CREATE TABLE public.feed (
    uuid text NOT NULL,
    username character varying(100),
    post text,
    delete_at timestamp with time zone,
    posted_at timestamp with time zone,
    id integer NOT NULL
);


ALTER TABLE public.feed OWNER TO sunny;

--
-- Name: feed_id_seq; Type: SEQUENCE; Schema: public; Owner: sunny
--

CREATE SEQUENCE public.feed_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.feed_id_seq OWNER TO sunny;

--
-- Name: feed_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: sunny
--

ALTER SEQUENCE public.feed_id_seq OWNED BY public.feed.id;


--
-- Name: journals; Type: TABLE; Schema: public; Owner: sunny
--

CREATE TABLE public.journals (
    id integer NOT NULL,
    username character varying(150),
    content text,
    is_private boolean,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    week_day character varying(20),
    is_draft boolean,
    uuid text NOT NULL
);


ALTER TABLE public.journals OWNER TO sunny;

--
-- Name: journals_id_seq; Type: SEQUENCE; Schema: public; Owner: sunny
--

CREATE SEQUENCE public.journals_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.journals_id_seq OWNER TO sunny;

--
-- Name: journals_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: sunny
--

ALTER SEQUENCE public.journals_id_seq OWNED BY public.journals.id;


--
-- Name: session; Type: TABLE; Schema: public; Owner: sunny
--

CREATE TABLE public.session (
    sid character varying NOT NULL,
    sess json NOT NULL,
    expire timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.session OWNER TO sunny;

--
-- Name: users; Type: TABLE; Schema: public; Owner: sunny
--

CREATE TABLE public.users (
    username character varying(100) NOT NULL,
    email text NOT NULL,
    password character varying(100),
    is_verified boolean DEFAULT false,
    verification_token text,
    provider text,
    provider_user_id text,
    uuid text DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE public.users OWNER TO sunny;

--
-- Name: feed id; Type: DEFAULT; Schema: public; Owner: sunny
--

ALTER TABLE ONLY public.feed ALTER COLUMN id SET DEFAULT nextval('public.feed_id_seq'::regclass);


--
-- Name: journals id; Type: DEFAULT; Schema: public; Owner: sunny
--

ALTER TABLE ONLY public.journals ALTER COLUMN id SET DEFAULT nextval('public.journals_id_seq'::regclass);


--
-- Name: feed id_pkey; Type: CONSTRAINT; Schema: public; Owner: sunny
--

ALTER TABLE ONLY public.feed
    ADD CONSTRAINT id_pkey PRIMARY KEY (id);


--
-- Name: journals journals_id_key; Type: CONSTRAINT; Schema: public; Owner: sunny
--

ALTER TABLE ONLY public.journals
    ADD CONSTRAINT journals_id_key UNIQUE (id);


--
-- Name: session session_pkey; Type: CONSTRAINT; Schema: public; Owner: sunny
--

ALTER TABLE ONLY public.session
    ADD CONSTRAINT session_pkey PRIMARY KEY (sid);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: sunny
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (uuid);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: sunny
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: users users_uuid_key; Type: CONSTRAINT; Schema: public; Owner: sunny
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_uuid_key UNIQUE (uuid);


--
-- Name: idx_session_expire; Type: INDEX; Schema: public; Owner: sunny
--

CREATE INDEX idx_session_expire ON public.session USING btree (expire);


--
-- Name: feed feed_uui_fkey; Type: FK CONSTRAINT; Schema: public; Owner: sunny
--

ALTER TABLE ONLY public.feed
    ADD CONSTRAINT feed_uui_fkey FOREIGN KEY (uuid) REFERENCES public.users(uuid);


--
-- Name: journals journals_uuid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: sunny
--

ALTER TABLE ONLY public.journals
    ADD CONSTRAINT journals_uuid_fkey FOREIGN KEY (uuid) REFERENCES public.users(uuid);


--
-- PostgreSQL database dump complete
--

\unrestrict bysxW5bv67keVTf6UMDHNo4Fr2qeYj8rUYNjigkYsxDrghN5GZzxUKGcKULTANY

