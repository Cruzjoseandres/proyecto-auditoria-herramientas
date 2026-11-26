--
-- PostgreSQL database dump
--

\restrict gGj3QrxLovLoHeluGvf33XSIpqvbZFklMeUMyUcFqeBpIiZxYoFKb3LfzMZvgoC

-- Dumped from database version 16.16
-- Dumped by pg_dump version 17.12 (Debian 17.12-0+deb13u1)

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: calificaciones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.calificaciones (
    id_calificacion integer NOT NULL,
    id_universidad character varying(10),
    id_estudiante integer,
    materia character varying(100),
    nota numeric(6,2),
    gestion character varying(20)
);


ALTER TABLE public.calificaciones OWNER TO postgres;

--
-- Name: calificaciones_id_calificacion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.calificaciones_id_calificacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.calificaciones_id_calificacion_seq OWNER TO postgres;

--
-- Name: calificaciones_id_calificacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.calificaciones_id_calificacion_seq OWNED BY public.calificaciones.id_calificacion;


--
-- Name: estudiantes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estudiantes (
    id_estudiante integer NOT NULL,
    id_universidad character varying(10) NOT NULL,
    nombre_completo character varying(120) NOT NULL,
    ci_documento character varying(30) NOT NULL,
    correo character varying(120) NOT NULL,
    telefono character varying(30) NOT NULL,
    password_portal character varying(60) NOT NULL
);


ALTER TABLE public.estudiantes OWNER TO postgres;

--
-- Name: estudiantes_id_estudiante_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.estudiantes_id_estudiante_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.estudiantes_id_estudiante_seq OWNER TO postgres;

--
-- Name: estudiantes_id_estudiante_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.estudiantes_id_estudiante_seq OWNED BY public.estudiantes.id_estudiante;


--
-- Name: pagos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pagos (
    id_pago integer NOT NULL,
    id_universidad character varying(10),
    id_estudiante integer,
    concepto character varying(100),
    monto_bs numeric(10,2),
    nro_cuenta_ref character varying(40),
    fecha_pago date
);


ALTER TABLE public.pagos OWNER TO postgres;

--
-- Name: pagos_id_pago_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pagos_id_pago_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pagos_id_pago_seq OWNER TO postgres;

--
-- Name: pagos_id_pago_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pagos_id_pago_seq OWNED BY public.pagos.id_pago;


--
-- Name: universidades; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.universidades (
    id_universidad character varying(10) NOT NULL,
    nombre character varying(120) NOT NULL,
    ciudad character varying(60) NOT NULL,
    estado_contrato character varying(20) NOT NULL
);


ALTER TABLE public.universidades OWNER TO postgres;

--
-- Name: calificaciones id_calificacion; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.calificaciones ALTER COLUMN id_calificacion SET DEFAULT nextval('public.calificaciones_id_calificacion_seq'::regclass);


--
-- Name: estudiantes id_estudiante; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estudiantes ALTER COLUMN id_estudiante SET DEFAULT nextval('public.estudiantes_id_estudiante_seq'::regclass);


--
-- Name: pagos id_pago; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagos ALTER COLUMN id_pago SET DEFAULT nextval('public.pagos_id_pago_seq'::regclass);


--
-- Data for Name: calificaciones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.calificaciones (id_calificacion, id_universidad, id_estudiante, materia, nota, gestion) FROM stdin;
1	UNI-01	1	Auditoría de Sistemas	88.50	II-2026
2	UNI-01	2	Bases de Datos II	74.00	II-2026
3	UNI-02	3	Ingeniería de Software	91.00	II-2026
4	UNI-03	4	Redes de Computadoras	135.00	II-2026
5	UNI-04	5	Seguridad Informática	-10.00	II-2026
6	UNI-05	9999	Sistemas Operativos	65.00	II-2026
\.


--
-- Data for Name: estudiantes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estudiantes (id_estudiante, id_universidad, nombre_completo, ci_documento, correo, telefono, password_portal) FROM stdin;
1	UNI-01	Ana Lucía Rojas Méndez	8241901-SC	ana.rojas@ejemplo-u1.edu	70011223	ana2026
2	UNI-01	Luis Fernando Castro	7910234-SC	luis.castro@ejemplo-u1.edu	70044556	luis1234
3	UNI-02	Camila Paredes Suárez	6349120-SC	camila.p@ejemplo-u2.edu	71122334	camila99
4	UNI-03	Diego Armando Morales	5412890-CB	diego.m@ejemplo-u3.edu	72233445	diego2026
5	UNI-04	Sofía Valdivia Quispe	4891023-LP	sofia.v@ejemplo-u4.edu	73344556	sofia456
6	UNI-05	Mateo Justiniano Roca	9102345-SC	mateo.j@ejemplo-u5.edu	74455667	mateo789
7	UNI-06	Valeria Cuéllar Chávez	8834129-BN	valeria.c@ejemplo-u6.edu	75566778	valeria01
\.


--
-- Data for Name: pagos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pagos (id_pago, id_universidad, id_estudiante, concepto, monto_bs, nro_cuenta_ref, fecha_pago) FROM stdin;
1	UNI-01	1	Matrícula II-2026	1850.00	CTA-LAB-4001-9981	2026-08-10
2	UNI-02	3	Mensualidad Agosto	920.00	CTA-LAB-4002-7742	2026-08-12
3	UNI-06	8888	Pago sin estudiante válido	-350.00	CTA-LAB-4006-0000	2026-08-15
\.


--
-- Data for Name: universidades; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.universidades (id_universidad, nombre, ciudad, estado_contrato) FROM stdin;
UNI-01	Universidad del Oriente	Santa Cruz	ACTIVO
UNI-02	Universidad Técnica Cruceña	Santa Cruz	ACTIVO
UNI-03	Universidad del Valle Sur	Cochabamba	ACTIVO
UNI-04	Universidad Andina Central	La Paz	ACTIVO
UNI-05	Universidad Metropolitana del Este	Santa Cruz	ACTIVO
UNI-06	Universidad Amazónica de Ciencias	Beni	ACTIVO
\.


--
-- Name: calificaciones_id_calificacion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.calificaciones_id_calificacion_seq', 6, true);


--
-- Name: estudiantes_id_estudiante_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.estudiantes_id_estudiante_seq', 7, true);


--
-- Name: pagos_id_pago_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pagos_id_pago_seq', 3, true);


--
-- Name: calificaciones calificaciones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.calificaciones
    ADD CONSTRAINT calificaciones_pkey PRIMARY KEY (id_calificacion);


--
-- Name: estudiantes estudiantes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estudiantes
    ADD CONSTRAINT estudiantes_pkey PRIMARY KEY (id_estudiante);


--
-- Name: pagos pagos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagos
    ADD CONSTRAINT pagos_pkey PRIMARY KEY (id_pago);


--
-- Name: universidades universidades_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.universidades
    ADD CONSTRAINT universidades_pkey PRIMARY KEY (id_universidad);


--
-- PostgreSQL database dump complete
--

\unrestrict gGj3QrxLovLoHeluGvf33XSIpqvbZFklMeUMyUcFqeBpIiZxYoFKb3LfzMZvgoC

