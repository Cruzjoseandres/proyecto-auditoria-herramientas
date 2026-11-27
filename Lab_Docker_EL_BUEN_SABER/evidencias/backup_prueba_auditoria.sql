--
-- PostgreSQL database dump
--

\restrict ooVNOkDWUKbjI2UJXqRc7xtpeaZg7FWn4BYe141w5kbjexB3ZF0fruBTHGQaX0I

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
    carrera character varying(80) NOT NULL,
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
    nit_institucional character varying(20) NOT NULL,
    plan_saas character varying(30) NOT NULL,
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
1	UNI-01	1	Auditoría de Sistemas	69.00	II-2026
2	UNI-01	2	Bases de Datos II	76.00	II-2026
3	UNI-01	3	Ingeniería de Software	83.00	II-2026
4	UNI-01	4	Redes de Computadoras	90.00	II-2026
5	UNI-01	5	Seguridad Informática	63.00	II-2026
6	UNI-01	6	Sistemas Operativos	70.00	II-2026
7	UNI-01	7	Auditoría de Sistemas	77.00	II-2026
8	UNI-01	8	Bases de Datos II	84.00	II-2026
9	UNI-01	9	Ingeniería de Software	91.00	II-2026
10	UNI-01	10	Redes de Computadoras	64.00	II-2026
11	UNI-02	11	Seguridad Informática	71.00	II-2026
12	UNI-02	12	Sistemas Operativos	78.00	II-2026
13	UNI-02	13	Auditoría de Sistemas	85.00	II-2026
14	UNI-02	14	Bases de Datos II	92.00	II-2026
15	UNI-02	15	Ingeniería de Software	65.00	II-2026
16	UNI-02	16	Redes de Computadoras	72.00	II-2026
17	UNI-02	17	Seguridad Informática	79.00	II-2026
18	UNI-02	18	Sistemas Operativos	86.00	II-2026
19	UNI-02	19	Auditoría de Sistemas	93.00	II-2026
20	UNI-02	20	Bases de Datos II	66.00	II-2026
21	UNI-03	21	Ingeniería de Software	73.00	II-2026
22	UNI-03	22	Redes de Computadoras	80.00	II-2026
23	UNI-03	23	Seguridad Informática	87.00	II-2026
24	UNI-03	24	Sistemas Operativos	94.00	II-2026
25	UNI-03	25	Auditoría de Sistemas	67.00	II-2026
26	UNI-03	26	Bases de Datos II	74.00	II-2026
27	UNI-03	27	Ingeniería de Software	81.00	II-2026
28	UNI-03	28	Redes de Computadoras	88.00	II-2026
29	UNI-03	29	Seguridad Informática	95.00	II-2026
30	UNI-03	30	Sistemas Operativos	68.00	II-2026
31	UNI-04	31	Auditoría de Sistemas	75.00	II-2026
32	UNI-04	32	Bases de Datos II	82.00	II-2026
33	UNI-04	33	Ingeniería de Software	89.00	II-2026
34	UNI-04	34	Redes de Computadoras	62.00	II-2026
35	UNI-04	35	Seguridad Informática	69.00	II-2026
36	UNI-04	36	Sistemas Operativos	76.00	II-2026
37	UNI-04	37	Auditoría de Sistemas	83.00	II-2026
38	UNI-04	38	Bases de Datos II	90.00	II-2026
39	UNI-04	39	Ingeniería de Software	63.00	II-2026
40	UNI-04	40	Redes de Computadoras	70.00	II-2026
41	UNI-05	41	Seguridad Informática	77.00	II-2026
42	UNI-05	42	Sistemas Operativos	84.00	II-2026
43	UNI-05	43	Auditoría de Sistemas	91.00	II-2026
44	UNI-05	44	Bases de Datos II	64.00	II-2026
45	UNI-05	45	Ingeniería de Software	71.00	II-2026
46	UNI-05	46	Redes de Computadoras	78.00	II-2026
47	UNI-05	47	Seguridad Informática	85.00	II-2026
48	UNI-05	48	Sistemas Operativos	92.00	II-2026
49	UNI-05	49	Auditoría de Sistemas	65.00	II-2026
50	UNI-05	50	Bases de Datos II	72.00	II-2026
51	UNI-06	51	Ingeniería de Software	79.00	II-2026
52	UNI-06	52	Redes de Computadoras	86.00	II-2026
53	UNI-06	53	Seguridad Informática	93.00	II-2026
54	UNI-06	54	Sistemas Operativos	66.00	II-2026
55	UNI-06	55	Auditoría de Sistemas	73.00	II-2026
56	UNI-06	56	Bases de Datos II	80.00	II-2026
57	UNI-06	57	Ingeniería de Software	87.00	II-2026
58	UNI-06	58	Redes de Computadoras	94.00	II-2026
59	UNI-06	59	Seguridad Informática	67.00	II-2026
60	UNI-06	60	Sistemas Operativos	74.00	II-2026
61	UNI-01	1	Gestión de Proyectos TI	70.00	II-2026
62	UNI-01	2	Arquitectura de Datos	75.00	II-2026
63	UNI-01	3	Desarrollo Web Avanzado	80.00	II-2026
64	UNI-01	4	Administración de Servidores	85.00	II-2026
65	UNI-01	5	Gobierno de TI (COBIT)	90.00	II-2026
66	UNI-01	6	Derecho Informático	95.00	II-2026
67	UNI-01	7	Gestión de Proyectos TI	69.00	II-2026
68	UNI-01	8	Arquitectura de Datos	74.00	II-2026
69	UNI-01	9	Desarrollo Web Avanzado	79.00	II-2026
70	UNI-01	10	Administración de Servidores	84.00	II-2026
71	UNI-02	11	Gobierno de TI (COBIT)	89.00	II-2026
72	UNI-02	12	Derecho Informático	94.00	II-2026
73	UNI-02	13	Gestión de Proyectos TI	68.00	II-2026
74	UNI-02	14	Arquitectura de Datos	73.00	II-2026
75	UNI-02	15	Desarrollo Web Avanzado	78.00	II-2026
76	UNI-02	16	Administración de Servidores	83.00	II-2026
77	UNI-02	17	Gobierno de TI (COBIT)	88.00	II-2026
78	UNI-02	18	Derecho Informático	93.00	II-2026
79	UNI-02	19	Gestión de Proyectos TI	67.00	II-2026
80	UNI-02	20	Arquitectura de Datos	72.00	II-2026
81	UNI-03	21	Desarrollo Web Avanzado	77.00	II-2026
82	UNI-03	22	Administración de Servidores	82.00	II-2026
83	UNI-03	23	Gobierno de TI (COBIT)	87.00	II-2026
84	UNI-03	24	Derecho Informático	92.00	II-2026
85	UNI-03	25	Gestión de Proyectos TI	66.00	II-2026
86	UNI-03	26	Arquitectura de Datos	71.00	II-2026
87	UNI-03	27	Desarrollo Web Avanzado	76.00	II-2026
88	UNI-03	28	Administración de Servidores	81.00	II-2026
89	UNI-03	29	Gobierno de TI (COBIT)	86.00	II-2026
90	UNI-03	30	Derecho Informático	91.00	II-2026
91	UNI-04	31	Gestión de Proyectos TI	65.00	II-2026
92	UNI-04	32	Arquitectura de Datos	70.00	II-2026
93	UNI-04	33	Desarrollo Web Avanzado	75.00	II-2026
94	UNI-04	34	Administración de Servidores	80.00	II-2026
95	UNI-04	35	Gobierno de TI (COBIT)	85.00	II-2026
96	UNI-04	36	Derecho Informático	90.00	II-2026
97	UNI-04	37	Gestión de Proyectos TI	95.00	II-2026
98	UNI-04	38	Arquitectura de Datos	69.00	II-2026
99	UNI-04	39	Desarrollo Web Avanzado	74.00	II-2026
100	UNI-04	40	Administración de Servidores	79.00	II-2026
101	UNI-05	41	Gobierno de TI (COBIT)	84.00	II-2026
102	UNI-05	42	Derecho Informático	89.00	II-2026
103	UNI-05	43	Gestión de Proyectos TI	94.00	II-2026
104	UNI-05	44	Arquitectura de Datos	68.00	II-2026
105	UNI-05	45	Desarrollo Web Avanzado	73.00	II-2026
106	UNI-05	46	Administración de Servidores	78.00	II-2026
107	UNI-05	47	Gobierno de TI (COBIT)	83.00	II-2026
108	UNI-05	48	Derecho Informático	88.00	II-2026
109	UNI-05	49	Gestión de Proyectos TI	93.00	II-2026
110	UNI-05	50	Arquitectura de Datos	67.00	II-2026
111	UNI-06	51	Desarrollo Web Avanzado	72.00	II-2026
112	UNI-06	52	Administración de Servidores	77.00	II-2026
113	UNI-06	53	Gobierno de TI (COBIT)	82.00	II-2026
114	UNI-06	54	Derecho Informático	87.00	II-2026
115	UNI-06	55	Gestión de Proyectos TI	92.00	II-2026
116	UNI-06	56	Arquitectura de Datos	66.00	II-2026
117	UNI-06	57	Desarrollo Web Avanzado	71.00	II-2026
118	UNI-06	58	Administración de Servidores	76.00	II-2026
119	UNI-06	59	Gobierno de TI (COBIT)	81.00	II-2026
120	UNI-06	60	Derecho Informático	86.00	II-2026
121	UNI-03	21	Redes de Computadoras	135.00	II-2026
122	UNI-04	31	Seguridad Informática	-10.00	II-2026
123	UNI-05	9999	Sistemas Operativos	65.00	II-2026
\.


--
-- Data for Name: estudiantes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estudiantes (id_estudiante, id_universidad, nombre_completo, ci_documento, correo, telefono, carrera, password_portal) FROM stdin;
1	UNI-01	Ana Lucía Rojas Méndez	8241901-SC	ana.rojas@ejemplo-u1.edu	70011223	Ingeniería de Sistemas	ana2026
2	UNI-01	Luis Fernando Castro	7910234-SC	luis.castro@ejemplo-u1.edu	70044556	Ingeniería de Sistemas	luis1234
3	UNI-01	Carlos Eduardo Vacaflores	8452109-SC	carlos.vacaflores@ejemplo-u1.edu	70812345	Administración de Empresas	carlos2026
4	UNI-01	Gabriela Terrazas Justiniano	9120455-SC	gabriela.terrazas@ejemplo-u1.edu	70945123	Contaduría Pública	gaby9876
5	UNI-01	Rodrigo Paniagua Saucedo	8812341-SC	rodrigo.paniagua@ejemplo-u1.edu	71023456	Ingeniería Comercial	rodri2026
6	UNI-01	Natalia Ortiz Melgar	9341208-SC	natalia.ortiz@ejemplo-u1.edu	71654321	Derecho	nati4321
7	UNI-01	Sebastián Añez Hurtado	8675432-SC	sebastian.anez@ejemplo-u1.edu	72198765	Ingeniería de Sistemas	sebas2026
8	UNI-01	Mariana Céspedes Roca	9021876-SC	mariana.cespedes@ejemplo-u1.edu	73112233	Psicología	mariana01
9	UNI-01	Jorge Andrés Landívar	8190432-SC	jorge.landivar@ejemplo-u1.edu	74667788	Ingeniería Industrial	jorge2025
10	UNI-01	Luciana Dorado Salvatierra	9512340-SC	luciana.dorado@ejemplo-u1.edu	75011229	Arquitectura	luci2026
11	UNI-02	Camila Paredes Suárez	6349120-SC	camila.p@ejemplo-u2.edu	71122334	Ingeniería de Software	camila99
12	UNI-02	Alejandro Ribera Cuéllar	7745120-SC	alejandro.ribera@ejemplo-u2.edu	71334455	Ingeniería de Redes	alejo2026
13	UNI-02	Fernanda Banegas Vaca	8923411-SC	fernanda.banegas@ejemplo-u2.edu	71445566	Ingeniería de Software	fer12345
14	UNI-02	Mauricio Chávez Pinto	7632198-SC	mauricio.chavez@ejemplo-u2.edu	71556677	Ingeniería Civil	mauro2026
15	UNI-02	Daniela Mercado Gutiérrez	9411223-SC	daniela.mercado@ejemplo-u2.edu	71778899	Ingeniería Comercial	dani2026
16	UNI-02	Nicolás Serrate Méndez	8321654-SC	nicolas.serrate@ejemplo-u2.edu	71889900	Ingeniería de Sistemas	nico9988
17	UNI-02	Paola Andrea Egüez	8991234-SC	paola.eguez@ejemplo-u2.edu	72001122	Contaduría Pública	paola2026
18	UNI-02	Esteban Montero Salas	7451908-SC	esteban.montero@ejemplo-u2.edu	72223344	Ingeniería Electrónica	esteban77
19	UNI-02	Valentina Pedraza Cruz	9623412-SC	valentina.pedraza@ejemplo-u2.edu	72445566	Diseño Gráfico	vale2026
20	UNI-02	Cristian Flores Sandoval	8112390-SC	cristian.flores@ejemplo-u2.edu	72667788	Ingeniería de Sistemas	cris2026
21	UNI-03	Diego Armando Morales	5412890-CB	diego.m@ejemplo-u3.edu	72233445	Ingeniería Informática	diego2026
22	UNI-03	Adriana Balderrama Torrico	6512349-CB	adriana.balderrama@ejemplo-u3.edu	70711223	Administración de Empresas	adri2026
23	UNI-03	Sergio Montaño Arze	5981234-CB	sergio.montano@ejemplo-u3.edu	70744556	Ingeniería Informática	sergio123
24	UNI-03	Carla Patricia Claros	6890123-CB	carla.claros@ejemplo-u3.edu	71722334	Economía	carla2026
25	UNI-03	Javier Camacho Quiroga	5321987-CB	javier.camacho@ejemplo-u3.edu	71755667	Ingeniería Civil	javi2025
26	UNI-03	Mónica Rojas Villarroel	6445123-CB	monica.rojas@ejemplo-u3.edu	72788990	Medicina	moni2026
27	UNI-03	Fabián Orellana Zegarra	7012345-CB	fabian.orellana@ejemplo-u3.edu	73711223	Ingeniería de Sistemas	fabian88
28	UNI-03	Andrea Sejas Fernández	6789120-CB	andrea.sejas@ejemplo-u3.edu	74744556	Derecho	andrea2026
29	UNI-03	Kevin Alcócer Mercado	7123980-CB	kevin.alcocer@ejemplo-u3.edu	75777889	Ingeniería Industrial	kevin99
30	UNI-03	Romina Antezana Luján	6934512-CB	romina.antezana@ejemplo-u3.edu	76700112	Bioquímica	romi2026
31	UNI-04	Sofía Valdivia Quispe	4891023-LP	sofia.v@ejemplo-u4.edu	73344556	Ingeniería de Sistemas	sofia456
32	UNI-04	Álvaro Mamani Condori	6123450-LP	alvaro.mamani@ejemplo-u4.edu	70511223	Ingeniería Electrónica	alvaro2026
33	UNI-04	Beatriz Loayza Mendoza	5891234-LP	beatriz.loayza@ejemplo-u4.edu	70544556	Economía	bea2026
34	UNI-04	Gerson Choque Apaza	6712398-LP	gerson.choque@ejemplo-u4.edu	71577889	Ingeniería de Sistemas	gerson123
35	UNI-04	Claudia Ticona Paredes	6923411-LP	claudia.ticona@ejemplo-u4.edu	72500112	Contaduría Pública	clau2026
36	UNI-04	Hugo Ernesto Aramayo	4987654-LP	hugo.aramayo@ejemplo-u4.edu	73533445	Derecho	hugo2025
37	UNI-04	Jessica Yujra Flores	7091234-LP	jessica.yujra@ejemplo-u4.edu	74566778	Administración de Empresas	jessi99
38	UNI-04	Marco Antonio Tarqui	6234890-LP	marco.tarqui@ejemplo-u4.edu	75599001	Ingeniería Civil	marco2026
39	UNI-04	Ximena Pacheco Aliaga	6845123-LP	ximena.pacheco@ejemplo-u4.edu	76522334	Arquitectura	xime2026
40	UNI-04	Raúl Fernando Callisaya	6012399-LP	raul.callisaya@ejemplo-u4.edu	77555667	Ingeniería de Sistemas	raul2026
41	UNI-05	Mateo Justiniano Roca	9102345-SC	mateo.j@ejemplo-u5.edu	74455667	Ingeniería de Sistemas	mateo789
42	UNI-05	Belén Araúz Morales	9234512-SC	belen.arauz@ejemplo-u5.edu	76011223	Marketing y Publicidad	belen2026
43	UNI-05	Ignacio Parada Saucedo	8765123-SC	ignacio.parada@ejemplo-u5.edu	76044556	Ingeniería Comercial	ignacio123
44	UNI-05	Romina Salces Peinado	9456123-SC	romina.salces@ejemplo-u5.edu	76377889	Ingeniería de Sistemas	romi2026
45	UNI-05	Bruno Melgar Ortiz	8890123-SC	bruno.melgar@ejemplo-u5.edu	76600112	Ingeniería Industrial	bruno99
46	UNI-05	Camila Vaca Díez	9567123-SC	camila.vacadiez@ejemplo-u5.edu	77033445	Derecho	cami2026
47	UNI-05	Eduardo Soruco Zambrana	8345612-SC	eduardo.soruco@ejemplo-u5.edu	77366778	Contaduría Pública	edu2026
48	UNI-05	Fiorella Gil Castedo	9712345-SC	fiorella.gil@ejemplo-u5.edu	77699001	Comunicación Social	fio2026
49	UNI-05	Leonardo Paz Barba	8543210-SC	leonardo.paz@ejemplo-u5.edu	78022334	Ingeniería de Sistemas	leo2026
50	UNI-05	Renata Coimbra Áñez	9823410-SC	renata.coimbra@ejemplo-u5.edu	78155667	Administración de Empresas	rena2026
51	UNI-06	Valeria Cuéllar Chávez	8834129-BN	valeria.c@ejemplo-u6.edu	75566778	Ingeniería de Sistemas	valeria01
52	UNI-06	Óscar Suárez Vaca	7543219-BN	oscar.suarez@ejemplo-u6.edu	71188990	Agronomía	oscar2026
53	UNI-06	Tatiana Rivero Roca	7891234-BN	tatiana.rivero@ejemplo-u6.edu	72811223	Veterinaria	tati2026
54	UNI-06	Mauricio Ojopi Mendoza	7612345-BN	mauricio.ojopi@ejemplo-u6.edu	72844556	Ingeniería de Sistemas	mau2026
55	UNI-06	Yolanda Guaji Aponte	7934512-BN	yolanda.guaji@ejemplo-u6.edu	73977889	Contaduría Pública	yoli2026
56	UNI-06	Humberto Natusch Justiniano	7412398-BN	humberto.natusch@ejemplo-u6.edu	74900112	Derecho	humberto26
57	UNI-06	Silvana Limpias Vargas	8023411-BN	silvana.limpias@ejemplo-u6.edu	76833445	Administración de Empresas	silva2026
58	UNI-06	Dario Céspedes Moreno	7723490-BN	dario.cespedes@ejemplo-u6.edu	77466778	Ingeniería Civil	dario2026
59	UNI-06	Karem Arteaga Cuéllar	8145678-BN	karem.arteaga@ejemplo-u6.edu	78499001	Ingeniería Ambiental	karem2026
60	UNI-06	Fabricio Temo Salvatierra	7865432-BN	fabricio.temo@ejemplo-u6.edu	79222334	Ingeniería de Sistemas	fabri2026
\.


--
-- Data for Name: pagos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pagos (id_pago, id_universidad, id_estudiante, concepto, monto_bs, nro_cuenta_ref, fecha_pago) FROM stdin;
1	UNI-01	1	Matrícula II-2026	1850.00	CTA-LAB-4001-0137	2026-08-06
2	UNI-01	2	Mensualidad Agosto 2026	920.00	CTA-LAB-4002-0274	2026-08-07
3	UNI-01	3	Matrícula II-2026	1850.00	CTA-LAB-4003-0411	2026-08-08
4	UNI-01	4	Mensualidad Agosto 2026	920.00	CTA-LAB-4004-0548	2026-08-09
5	UNI-01	5	Matrícula II-2026	1850.00	CTA-LAB-4005-0685	2026-08-10
6	UNI-01	6	Mensualidad Agosto 2026	920.00	CTA-LAB-4006-0822	2026-08-11
7	UNI-01	7	Matrícula II-2026	1850.00	CTA-LAB-4007-0959	2026-08-12
8	UNI-01	8	Mensualidad Agosto 2026	920.00	CTA-LAB-4008-1096	2026-08-13
9	UNI-01	9	Matrícula II-2026	1850.00	CTA-LAB-4009-1233	2026-08-14
10	UNI-01	10	Mensualidad Agosto 2026	920.00	CTA-LAB-4010-1370	2026-08-15
11	UNI-02	11	Matrícula II-2026	1850.00	CTA-LAB-4011-1507	2026-08-16
12	UNI-02	12	Mensualidad Agosto 2026	920.00	CTA-LAB-4012-1644	2026-08-17
13	UNI-02	13	Matrícula II-2026	1850.00	CTA-LAB-4013-1781	2026-08-18
14	UNI-02	14	Mensualidad Agosto 2026	920.00	CTA-LAB-4014-1918	2026-08-19
15	UNI-02	15	Matrícula II-2026	1850.00	CTA-LAB-4015-2055	2026-08-20
16	UNI-02	16	Mensualidad Agosto 2026	920.00	CTA-LAB-4016-2192	2026-08-21
17	UNI-02	17	Matrícula II-2026	1850.00	CTA-LAB-4017-2329	2026-08-22
18	UNI-02	18	Mensualidad Agosto 2026	920.00	CTA-LAB-4018-2466	2026-08-23
19	UNI-02	19	Matrícula II-2026	1850.00	CTA-LAB-4019-2603	2026-08-24
20	UNI-02	20	Mensualidad Agosto 2026	920.00	CTA-LAB-4020-2740	2026-08-25
21	UNI-03	21	Matrícula II-2026	1850.00	CTA-LAB-4021-2877	2026-08-26
22	UNI-03	22	Mensualidad Agosto 2026	920.00	CTA-LAB-4022-3014	2026-08-27
23	UNI-03	23	Matrícula II-2026	1850.00	CTA-LAB-4023-3151	2026-08-28
24	UNI-03	24	Mensualidad Agosto 2026	920.00	CTA-LAB-4024-3288	2026-08-29
25	UNI-03	25	Matrícula II-2026	1850.00	CTA-LAB-4025-3425	2026-08-05
26	UNI-03	26	Mensualidad Agosto 2026	920.00	CTA-LAB-4026-3562	2026-08-06
27	UNI-03	27	Matrícula II-2026	1850.00	CTA-LAB-4027-3699	2026-08-07
28	UNI-03	28	Mensualidad Agosto 2026	920.00	CTA-LAB-4028-3836	2026-08-08
29	UNI-03	29	Matrícula II-2026	1850.00	CTA-LAB-4029-3973	2026-08-09
30	UNI-03	30	Mensualidad Agosto 2026	920.00	CTA-LAB-4030-4110	2026-08-10
31	UNI-04	31	Matrícula II-2026	1850.00	CTA-LAB-4031-4247	2026-08-11
32	UNI-04	32	Mensualidad Agosto 2026	920.00	CTA-LAB-4032-4384	2026-08-12
33	UNI-04	33	Matrícula II-2026	1850.00	CTA-LAB-4033-4521	2026-08-13
34	UNI-04	34	Mensualidad Agosto 2026	920.00	CTA-LAB-4034-4658	2026-08-14
35	UNI-04	35	Matrícula II-2026	1850.00	CTA-LAB-4035-4795	2026-08-15
36	UNI-04	36	Mensualidad Agosto 2026	920.00	CTA-LAB-4036-4932	2026-08-16
37	UNI-04	37	Matrícula II-2026	1850.00	CTA-LAB-4037-5069	2026-08-17
38	UNI-04	38	Mensualidad Agosto 2026	920.00	CTA-LAB-4038-5206	2026-08-18
39	UNI-04	39	Matrícula II-2026	1850.00	CTA-LAB-4039-5343	2026-08-19
40	UNI-04	40	Mensualidad Agosto 2026	920.00	CTA-LAB-4040-5480	2026-08-20
41	UNI-05	41	Matrícula II-2026	1850.00	CTA-LAB-4041-5617	2026-08-21
42	UNI-05	42	Mensualidad Agosto 2026	920.00	CTA-LAB-4042-5754	2026-08-22
43	UNI-05	43	Matrícula II-2026	1850.00	CTA-LAB-4043-5891	2026-08-23
44	UNI-05	44	Mensualidad Agosto 2026	920.00	CTA-LAB-4044-6028	2026-08-24
45	UNI-05	45	Matrícula II-2026	1850.00	CTA-LAB-4045-6165	2026-08-25
46	UNI-05	46	Mensualidad Agosto 2026	920.00	CTA-LAB-4046-6302	2026-08-26
47	UNI-05	47	Matrícula II-2026	1850.00	CTA-LAB-4047-6439	2026-08-27
48	UNI-05	48	Mensualidad Agosto 2026	920.00	CTA-LAB-4048-6576	2026-08-28
49	UNI-05	49	Matrícula II-2026	1850.00	CTA-LAB-4049-6713	2026-08-29
50	UNI-05	50	Mensualidad Agosto 2026	920.00	CTA-LAB-4050-6850	2026-08-05
51	UNI-06	51	Matrícula II-2026	1850.00	CTA-LAB-4051-6987	2026-08-06
52	UNI-06	52	Mensualidad Agosto 2026	920.00	CTA-LAB-4052-7124	2026-08-07
53	UNI-06	53	Matrícula II-2026	1850.00	CTA-LAB-4053-7261	2026-08-08
54	UNI-06	54	Mensualidad Agosto 2026	920.00	CTA-LAB-4054-7398	2026-08-09
55	UNI-06	55	Matrícula II-2026	1850.00	CTA-LAB-4055-7535	2026-08-10
56	UNI-06	56	Mensualidad Agosto 2026	920.00	CTA-LAB-4056-7672	2026-08-11
57	UNI-06	57	Matrícula II-2026	1850.00	CTA-LAB-4057-7809	2026-08-12
58	UNI-06	58	Mensualidad Agosto 2026	920.00	CTA-LAB-4058-7946	2026-08-13
59	UNI-06	59	Matrícula II-2026	1850.00	CTA-LAB-4059-8083	2026-08-14
60	UNI-06	60	Mensualidad Agosto 2026	920.00	CTA-LAB-4060-8220	2026-08-15
61	UNI-06	8888	Pago sin estudiante válido	-350.00	CTA-LAB-4006-0000	2026-08-15
\.


--
-- Data for Name: universidades; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.universidades (id_universidad, nombre, ciudad, nit_institucional, plan_saas, estado_contrato) FROM stdin;
UNI-01	Universidad del Oriente	Santa Cruz	1028451021	Enterprise	ACTIVO
UNI-02	Universidad Técnica Cruceña	Santa Cruz	1029934018	Enterprise	ACTIVO
UNI-03	Universidad del Valle Sur	Cochabamba	1031120045	Profesional	ACTIVO
UNI-04	Universidad Andina Central	La Paz	1014489022	Enterprise	ACTIVO
UNI-05	Universidad Metropolitana del Este	Santa Cruz	1045582019	Profesional	ACTIVO
UNI-06	Universidad Amazónica de Ciencias	Beni	1052219014	Estándar	ACTIVO
\.


--
-- Name: calificaciones_id_calificacion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.calificaciones_id_calificacion_seq', 123, true);


--
-- Name: estudiantes_id_estudiante_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.estudiantes_id_estudiante_seq', 60, true);


--
-- Name: pagos_id_pago_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pagos_id_pago_seq', 61, true);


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

\unrestrict ooVNOkDWUKbjI2UJXqRc7xtpeaZg7FWn4BYe141w5kbjexB3ZF0fruBTHGQaX0I

