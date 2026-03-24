--
-- PostgreSQL database dump
--

\restrict VDvb3WikaMBMu9b97khZ1etbAY2w2xEdSmdhenJOKxpLZvnR28y7nCrnYJRW03K

-- Dumped from database version 15.17 (Debian 15.17-1.pgdg13+1)
-- Dumped by pg_dump version 15.17 (Debian 15.17-1.pgdg13+1)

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: cartoons; Type: TABLE; Schema: public; Owner: user
--

CREATE TABLE public.cartoons (
    id integer NOT NULL,
    title character varying(100),
    year integer,
    studio_id integer
);


ALTER TABLE public.cartoons OWNER TO "user";

--
-- Name: cartoons_id_seq; Type: SEQUENCE; Schema: public; Owner: user
--

CREATE SEQUENCE public.cartoons_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cartoons_id_seq OWNER TO "user";

--
-- Name: cartoons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user
--

ALTER SEQUENCE public.cartoons_id_seq OWNED BY public.cartoons.id;


--
-- Name: characters; Type: TABLE; Schema: public; Owner: user
--

CREATE TABLE public.characters (
    id integer NOT NULL,
    name character varying(100),
    cartoon_id integer
);


ALTER TABLE public.characters OWNER TO "user";

--
-- Name: characters_id_seq; Type: SEQUENCE; Schema: public; Owner: user
--

CREATE SEQUENCE public.characters_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.characters_id_seq OWNER TO "user";

--
-- Name: characters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user
--

ALTER SEQUENCE public.characters_id_seq OWNED BY public.characters.id;


--
-- Name: studios; Type: TABLE; Schema: public; Owner: user
--

CREATE TABLE public.studios (
    id integer NOT NULL,
    name character varying(100),
    country character varying(50)
);


ALTER TABLE public.studios OWNER TO "user";

--
-- Name: studios_id_seq; Type: SEQUENCE; Schema: public; Owner: user
--

CREATE SEQUENCE public.studios_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.studios_id_seq OWNER TO "user";

--
-- Name: studios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user
--

ALTER SEQUENCE public.studios_id_seq OWNED BY public.studios.id;


--
-- Name: cartoons id; Type: DEFAULT; Schema: public; Owner: user
--

ALTER TABLE ONLY public.cartoons ALTER COLUMN id SET DEFAULT nextval('public.cartoons_id_seq'::regclass);


--
-- Name: characters id; Type: DEFAULT; Schema: public; Owner: user
--

ALTER TABLE ONLY public.characters ALTER COLUMN id SET DEFAULT nextval('public.characters_id_seq'::regclass);


--
-- Name: studios id; Type: DEFAULT; Schema: public; Owner: user
--

ALTER TABLE ONLY public.studios ALTER COLUMN id SET DEFAULT nextval('public.studios_id_seq'::regclass);


--
-- Data for Name: cartoons; Type: TABLE DATA; Schema: public; Owner: user
--

COPY public.cartoons (id, title, year, studio_id) FROM stdin;
1	Toy Story	1995	1
2	Spirited Away	2001	2
\.


--
-- Data for Name: characters; Type: TABLE DATA; Schema: public; Owner: user
--

COPY public.characters (id, name, cartoon_id) FROM stdin;
1	Woody	1
2	Buzz Lightyear	1
3	Totoro	2
\.


--
-- Data for Name: studios; Type: TABLE DATA; Schema: public; Owner: user
--

COPY public.studios (id, name, country) FROM stdin;
1	Pixar	USA
2	Studio Ghibli	Japan
\.


--
-- Name: cartoons_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user
--

SELECT pg_catalog.setval('public.cartoons_id_seq', 2, true);


--
-- Name: characters_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user
--

SELECT pg_catalog.setval('public.characters_id_seq', 3, true);


--
-- Name: studios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user
--

SELECT pg_catalog.setval('public.studios_id_seq', 2, true);


--
-- Name: cartoons cartoons_pkey; Type: CONSTRAINT; Schema: public; Owner: user
--

ALTER TABLE ONLY public.cartoons
    ADD CONSTRAINT cartoons_pkey PRIMARY KEY (id);


--
-- Name: characters characters_pkey; Type: CONSTRAINT; Schema: public; Owner: user
--

ALTER TABLE ONLY public.characters
    ADD CONSTRAINT characters_pkey PRIMARY KEY (id);


--
-- Name: studios studios_pkey; Type: CONSTRAINT; Schema: public; Owner: user
--

ALTER TABLE ONLY public.studios
    ADD CONSTRAINT studios_pkey PRIMARY KEY (id);


--
-- Name: cartoons cartoons_studio_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user
--

ALTER TABLE ONLY public.cartoons
    ADD CONSTRAINT cartoons_studio_id_fkey FOREIGN KEY (studio_id) REFERENCES public.studios(id);


--
-- Name: characters characters_cartoon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user
--

ALTER TABLE ONLY public.characters
    ADD CONSTRAINT characters_cartoon_id_fkey FOREIGN KEY (cartoon_id) REFERENCES public.cartoons(id);


--
-- PostgreSQL database dump complete
--

\unrestrict VDvb3WikaMBMu9b97khZ1etbAY2w2xEdSmdhenJOKxpLZvnR28y7nCrnYJRW03K

