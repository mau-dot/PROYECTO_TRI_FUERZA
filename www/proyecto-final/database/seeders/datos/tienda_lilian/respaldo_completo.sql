--
-- PostgreSQL database dump
--

\restrict hGvLKervtzSvuq2eQKDHw9hriGgFxwAN9C2N6sghnlJzlRfqSAaCdkOfUl0goPt

-- Dumped from database version 17.11 (Debian 17.11-1.pgdg13+2)
-- Dumped by pg_dump version 17.11 (Debian 17.11-1.pgdg13+2)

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
-- Name: alternativas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alternativas (
    id bigint NOT NULL,
    decision_id bigint NOT NULL,
    costeo_id bigint,
    nombre character varying(150) NOT NULL,
    descripcion text,
    inversion numeric(15,2) NOT NULL,
    vida_util smallint NOT NULL,
    valor_salvamento numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    beneficio_anual numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    costo_operacion numeric(15,2),
    provisional boolean DEFAULT false NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: alternativas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alternativas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alternativas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alternativas_id_seq OWNED BY public.alternativas.id;


--
-- Name: cache; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration bigint NOT NULL
);


--
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration bigint NOT NULL
);


--
-- Name: costeo_elementos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.costeo_elementos (
    id bigint NOT NULL,
    costeo_id bigint NOT NULL,
    elemento character varying(20) NOT NULL,
    comportamiento character varying(10) NOT NULL,
    concepto character varying(150) NOT NULL,
    cantidad numeric(12,2) NOT NULL,
    unidad_medida character varying(30),
    costo_unitario numeric(15,2) NOT NULL,
    cuenta_id bigint,
    estimado boolean DEFAULT false NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: costeo_elementos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.costeo_elementos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: costeo_elementos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.costeo_elementos_id_seq OWNED BY public.costeo_elementos.id;


--
-- Name: costeos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.costeos (
    id bigint NOT NULL,
    nombre character varying(150) NOT NULL,
    descripcion text,
    sistema character varying(20) DEFAULT 'estandar'::character varying NOT NULL,
    unidad character varying(60) NOT NULL,
    volumen_anual numeric(12,2) NOT NULL,
    provisional boolean DEFAULT false NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: costeos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.costeos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: costeos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.costeos_id_seq OWNED BY public.costeos.id;


--
-- Name: cuentas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cuentas (
    id bigint NOT NULL,
    codigo character varying(20) NOT NULL,
    nombre character varying(150) NOT NULL,
    padre_id bigint,
    nivel smallint DEFAULT '1'::smallint NOT NULL,
    tipo character varying(20) NOT NULL,
    naturaleza character varying(20) NOT NULL,
    rubro character varying(20),
    activa boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: cuentas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cuentas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cuentas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cuentas_id_seq OWNED BY public.cuentas.id;


--
-- Name: decisiones; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.decisiones (
    id bigint NOT NULL,
    titulo character varying(200) NOT NULL,
    descripcion text,
    tmar numeric(7,4) NOT NULL,
    tasa_isr numeric(5,2) NOT NULL,
    provisional boolean DEFAULT false NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: decisiones_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.decisiones_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: decisiones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.decisiones_id_seq OWNED BY public.decisiones.id;


--
-- Name: detalle_partidas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.detalle_partidas (
    id bigint NOT NULL,
    partida_id bigint NOT NULL,
    cuenta_id bigint NOT NULL,
    concepto character varying(255),
    debe numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    haber numeric(15,2) DEFAULT '0'::numeric NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT detalle_debe_o_haber CHECK ((((debe > (0)::numeric) AND (haber = (0)::numeric)) OR ((haber > (0)::numeric) AND (debe = (0)::numeric))))
);


--
-- Name: detalle_partidas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.detalle_partidas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: detalle_partidas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.detalle_partidas_id_seq OWNED BY public.detalle_partidas.id;


--
-- Name: empresas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.empresas (
    id bigint NOT NULL,
    nombre character varying(150) NOT NULL,
    nombre_comercial character varying(150),
    nit character varying(20),
    nrc character varying(20),
    giro character varying(255) NOT NULL,
    clasificacion character varying(20) NOT NULL,
    tamano character varying(20) NOT NULL,
    direccion character varying(255),
    telefono character varying(20),
    tasa_iva numeric(5,2) DEFAULT '13'::numeric NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: empresas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.empresas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: empresas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.empresas_id_seq OWNED BY public.empresas.id;


--
-- Name: evidenciables; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.evidenciables (
    id bigint NOT NULL,
    evidencia_id bigint NOT NULL,
    evidenciable_type character varying(255) NOT NULL,
    evidenciable_id bigint NOT NULL,
    campo character varying(50) DEFAULT ''::character varying NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: evidenciables_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.evidenciables_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: evidenciables_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.evidenciables_id_seq OWNED BY public.evidenciables.id;


--
-- Name: evidencias; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.evidencias (
    id bigint NOT NULL,
    tipo character varying(30) NOT NULL,
    titulo character varying(150) NOT NULL,
    descripcion text,
    fecha date,
    fuente character varying(150),
    cargo character varying(100),
    archivo_ruta character varying(255),
    archivo_nombre character varying(255),
    archivo_mime character varying(100),
    archivo_tamano integer,
    user_id bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: evidencias_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.evidencias_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: evidencias_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.evidencias_id_seq OWNED BY public.evidencias.id;


--
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    uuid character varying(255) NOT NULL,
    connection character varying(255) NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- Name: job_batches; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.job_batches (
    id character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    total_jobs integer NOT NULL,
    pending_jobs integer NOT NULL,
    failed_jobs integer NOT NULL,
    failed_job_ids text NOT NULL,
    options text,
    cancelled_at integer,
    created_at integer NOT NULL,
    finished_at integer
);


--
-- Name: jobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.jobs (
    id bigint NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    attempts smallint NOT NULL,
    reserved_at integer,
    available_at integer NOT NULL,
    created_at integer NOT NULL
);


--
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- Name: migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


--
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- Name: partidas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.partidas (
    id bigint NOT NULL,
    periodo_id bigint NOT NULL,
    numero integer NOT NULL,
    fecha date NOT NULL,
    tipo character varying(20) DEFAULT 'diario'::character varying NOT NULL,
    concepto character varying(500) NOT NULL,
    user_id bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: partidas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.partidas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: partidas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.partidas_id_seq OWNED BY public.partidas.id;


--
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.password_reset_tokens (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


--
-- Name: periodos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.periodos (
    id bigint NOT NULL,
    empresa_id bigint NOT NULL,
    nombre character varying(100) NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL,
    estado character varying(20) DEFAULT 'abierto'::character varying NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: periodos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.periodos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: periodos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.periodos_id_seq OWNED BY public.periodos.id;


--
-- Name: sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    username character varying(150) NOT NULL,
    email character varying(255) NOT NULL,
    email_verified_at timestamp(0) without time zone,
    password character varying(255) NOT NULL,
    is_admin boolean DEFAULT false NOT NULL,
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: verificaciones_economicas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.verificaciones_economicas (
    id bigint NOT NULL,
    decision_id bigint,
    alternativa_id bigint,
    user_id bigint,
    calculo json NOT NULL,
    manual json NOT NULL,
    resultado json NOT NULL,
    contexto json,
    porcentaje numeric(5,2) DEFAULT '0'::numeric NOT NULL,
    completa boolean DEFAULT false NOT NULL,
    coinciden_todos boolean DEFAULT false NOT NULL,
    provisional boolean DEFAULT true NOT NULL,
    observaciones text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: verificaciones_economicas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.verificaciones_economicas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: verificaciones_economicas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.verificaciones_economicas_id_seq OWNED BY public.verificaciones_economicas.id;


--
-- Name: alternativas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alternativas ALTER COLUMN id SET DEFAULT nextval('public.alternativas_id_seq'::regclass);


--
-- Name: costeo_elementos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.costeo_elementos ALTER COLUMN id SET DEFAULT nextval('public.costeo_elementos_id_seq'::regclass);


--
-- Name: costeos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.costeos ALTER COLUMN id SET DEFAULT nextval('public.costeos_id_seq'::regclass);


--
-- Name: cuentas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cuentas ALTER COLUMN id SET DEFAULT nextval('public.cuentas_id_seq'::regclass);


--
-- Name: decisiones id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.decisiones ALTER COLUMN id SET DEFAULT nextval('public.decisiones_id_seq'::regclass);


--
-- Name: detalle_partidas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.detalle_partidas ALTER COLUMN id SET DEFAULT nextval('public.detalle_partidas_id_seq'::regclass);


--
-- Name: empresas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.empresas ALTER COLUMN id SET DEFAULT nextval('public.empresas_id_seq'::regclass);


--
-- Name: evidenciables id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.evidenciables ALTER COLUMN id SET DEFAULT nextval('public.evidenciables_id_seq'::regclass);


--
-- Name: evidencias id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.evidencias ALTER COLUMN id SET DEFAULT nextval('public.evidencias_id_seq'::regclass);


--
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- Name: partidas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.partidas ALTER COLUMN id SET DEFAULT nextval('public.partidas_id_seq'::regclass);


--
-- Name: periodos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.periodos ALTER COLUMN id SET DEFAULT nextval('public.periodos_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: verificaciones_economicas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.verificaciones_economicas ALTER COLUMN id SET DEFAULT nextval('public.verificaciones_economicas_id_seq'::regclass);


--
-- Data for Name: alternativas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.alternativas (id, decision_id, costeo_id, nombre, descripcion, inversion, vida_util, valor_salvamento, beneficio_anual, costo_operacion, provisional, created_at, updated_at) FROM stdin;
1	1	4	A: Congelador nuevo	Comprar un congelador nuevo: $700 en tienda de electrodomésticos (entrevista, 01/10/2026; pedir la cotización escrita). Vida útil estimada de 10 años y salvamento del 10 % ($70). Beneficio: la propietaria cree que vendería $100 más al día de productos fríos; se usa un supuesto conservador de $25 más al día × 365 días × 22 % de margen bruto = $2,007.50 al año. Costo de operación: costeo Refrigeración A.	700.00	10	70.00	2007.50	\N	t	2026-11-29 23:06:50	2026-11-30 16:03:43
2	1	5	B: Congelador usado	Comprar un congelador usado a un técnico: $500 (entrevista, 01/10/2026; pedir la cotización escrita). Vida restante estimada de 4 años y salvamento de $50. Beneficio conservador: $15 más al día de productos fríos × 365 × 22 % = $1,204.50 al año. Costo de operación: costeo Refrigeración B.	500.00	4	50.00	1204.50	\N	t	2026-11-29 23:06:50	2026-11-30 16:03:43
3	1	6	C: Reparar el congelador actual	Seguir con el congelador actual (defensor): valor de venta hoy $50 + reparación $300 = $350 (entrevista, 01/10/2026). La reparación dura 6 meses, así que se evalúa a 1 año con una segunda reparación incluida en el costo de operación; salvamento $0. No genera ventas adicionales (es la situación de hoy): beneficio $0. Costo de operación: costeo Refrigeración C.	350.00	1	0.00	0.00	\N	t	2026-11-29 23:06:50	2026-11-30 16:03:44
\.


--
-- Data for Name: costeo_elementos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.costeo_elementos (id, costeo_id, elemento, comportamiento, concepto, cantidad, unidad_medida, costo_unitario, cuenta_id, estimado, created_at, updated_at) FROM stdin;
1	1	mod	fijo	Reposición y orden de mercadería en estantes	208.00	horas	1.70	64	t	2026-11-29 22:05:51	2026-11-29 22:05:51
2	1	cif	fijo	Mantenimiento (pintura y tornillería)	1.00	año	40.00	\N	t	2026-11-29 22:05:51	2026-11-29 22:05:51
3	1	cif	fijo	Limpieza e insumos de los estantes	12.00	meses	5.00	\N	t	2026-11-29 22:05:51	2026-11-29 22:05:51
4	1	mpd	variable	Mercadería dañada por exhibición (merma)	12.00	unidades	3.00	54	t	2026-11-29 22:05:51	2026-11-29 22:05:51
5	2	mod	fijo	Reposición y orden de mercadería en estantes	260.00	horas	1.70	64	t	2026-11-29 22:05:51	2026-11-29 22:05:51
6	2	cif	fijo	Mantenimiento (soldadura, pintura y tornillería)	1.00	año	120.00	\N	t	2026-11-29 22:05:51	2026-11-29 22:05:51
7	2	cif	fijo	Limpieza e insumos de los estantes	12.00	meses	5.00	\N	t	2026-11-29 22:05:51	2026-11-29 22:05:51
8	2	mpd	variable	Mercadería dañada por exhibición (merma)	36.00	unidades	3.00	54	t	2026-11-29 22:05:51	2026-11-29 22:05:51
9	3	mod	fijo	Reposición y orden de mercadería en estantes	208.00	horas	1.70	64	t	2026-11-29 22:05:51	2026-11-29 22:05:51
10	3	cif	fijo	Mantenimiento (barniz y reparaciones)	1.00	año	90.00	\N	t	2026-11-29 22:05:51	2026-11-29 22:05:51
11	3	cif	fijo	Limpieza e insumos de los estantes	12.00	meses	5.00	\N	t	2026-11-29 22:05:51	2026-11-29 22:05:51
12	3	mpd	variable	Mercadería dañada por exhibición (merma)	24.00	unidades	3.00	54	t	2026-11-29 22:05:51	2026-11-29 22:05:51
15	4	mpd	variable	Mercadería fría dañada (merma, ~1 %)	12.00	meses	5.00	54	t	2026-11-29 23:06:28	2026-11-30 16:03:10
16	4	mod	fijo	Limpieza y descongelado (la propietaria, 3 h al mes)	36.00	horas	2.14	\N	t	2026-11-29 23:06:28	2026-11-30 16:03:10
13	4	cif	variable	Energía eléctrica del congelador nuevo (ficha técnica × tarifa)	400.00	kWh	0.22	66	t	2026-11-29 23:06:27	2026-11-30 16:03:11
19	5	mpd	variable	Mercadería fría dañada (merma, ~5 %)	12.00	meses	17.00	54	t	2026-11-29 23:06:28	2026-11-30 16:03:12
20	5	mod	fijo	Limpieza y descongelado (la propietaria, 6 h al mes)	72.00	horas	2.14	\N	t	2026-11-29 23:06:28	2026-11-30 16:03:12
17	5	cif	variable	Energía eléctrica del congelador usado (etiqueta × tarifa)	650.00	kWh	0.22	66	t	2026-11-29 23:06:28	2026-11-30 16:03:13
18	5	cif	fijo	Reparación anual (técnico)	1.00	servicio	60.00	\N	t	2026-11-29 23:06:28	2026-11-30 16:03:13
23	6	mpd	variable	Mercadería fría dañada (merma del 10 %, entrevista)	12.00	meses	35.00	54	t	2026-11-29 23:06:29	2026-11-30 16:03:14
24	6	mod	fijo	Limpieza y descongelado (la propietaria, 8 h al mes, entrevista)	96.00	horas	2.14	\N	t	2026-11-29 23:06:29	2026-11-30 16:03:15
21	6	cif	variable	Energía eléctrica del congelador actual (11 años)	950.00	kWh	0.22	66	t	2026-11-29 23:06:28	2026-11-30 16:03:15
22	6	cif	fijo	Segunda reparación a los 6 meses (la reparación dura 6 meses, entrevista)	1.00	servicio	300.00	\N	t	2026-11-29 23:06:29	2026-11-30 16:03:16
14	4	cif	fijo	Mantenimiento preventivo (limpieza de condensador; en garantía)	1.00	servicio	25.00	\N	t	2026-11-29 23:06:27	2026-11-30 16:03:23
\.


--
-- Data for Name: costeos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.costeos (id, nombre, descripcion, sistema, unidad, volumen_anual, provisional, created_at, updated_at) FROM stdin;
1	Alternativa A: estantes metálicos nuevos	6 góndolas metálicas nuevas de 2 m. Inversión supuesta: $1,800; vida útil supuesta: 10 años.	estandar	metro lineal de exhibición	12.00	t	2026-11-29 22:05:51	2026-11-29 22:05:51
2	Alternativa B: estantes metálicos usados	5 estantes metálicos usados de 2 m. Inversión supuesta: $900; vida útil supuesta: 5 años.	estandar	metro lineal de exhibición	10.00	t	2026-11-29 22:05:51	2026-11-29 22:05:51
3	Alternativa C: estantes de madera a la medida	Estantería de madera hecha por un carpintero, 12 m lineales. Inversión supuesta: $1,200; vida útil supuesta: 7 años.	estandar	metro lineal de exhibición	12.00	t	2026-11-29 22:05:51	2026-11-29 22:05:51
4	Refrigeración A: congelador nuevo	Congelador nuevo para la tienda. Precio: $700 en tienda de electrodomésticos (entrevista a la propietaria, 01/10/2026; falta la cotización escrita). Consumo en kWh estimado; tarifa supuesta de $0.22/kWh; merma baja (~1 %) y 3 h al mes de limpieza.	estandar	mes de operación	12.00	t	2026-11-29 23:06:27	2026-11-30 16:03:42
5	Refrigeración B: congelador usado	Congelador usado ofrecido por un técnico a $500 (entrevista a la propietaria, 01/10/2026; falta la cotización escrita). Consumo estimado; una reparación al año; merma ~5 % y 6 h al mes de limpieza.	estandar	mes de operación	12.00	t	2026-11-29 23:06:28	2026-11-30 16:03:42
6	Refrigeración C: reparar el congelador actual	Congelador actual de 11 años (compra 2015). Reparación: $300 (técnico) y dura solo 6 meses, por eso se suma una segunda reparación en el año. Merma del 10 % y 8 h al mes de limpieza que hace la propietaria (entrevista, 01/10/2026).	estandar	mes de operación	12.00	t	2026-11-29 23:06:28	2026-11-30 16:03:42
\.


--
-- Data for Name: cuentas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.cuentas (id, codigo, nombre, padre_id, nivel, tipo, naturaleza, rubro, activa, created_at, updated_at) FROM stdin;
1	1	ACTIVO	\N	1	activo	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
2	11	ACTIVO CORRIENTE	1	2	activo	deudora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
3	1101	Efectivo y equivalentes de efectivo	2	3	activo	deudora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
4	110101	Caja general	3	4	activo	deudora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
5	110102	Caja chica	3	4	activo	deudora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
6	110103	Bancos	3	4	activo	deudora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
7	1102	Cuentas por cobrar comerciales	2	3	activo	deudora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
8	110201	Clientes	7	4	activo	deudora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
9	110202	Documentos por cobrar	7	4	activo	deudora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
10	1103	Estimación para cuentas incobrables	2	3	activo	acreedora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
11	1104	Inventario de mercadería	2	3	activo	deudora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
12	1105	IVA crédito fiscal	2	3	activo	deudora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
13	1106	Pagos anticipados	2	3	activo	deudora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
14	110601	Seguros pagados por anticipado	13	4	activo	deudora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
15	110602	Alquileres pagados por anticipado	13	4	activo	deudora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
16	110603	Pago a cuenta de impuesto sobre la renta	13	4	activo	deudora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
17	12	ACTIVO NO CORRIENTE	1	2	activo	deudora	no_corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
18	1201	Propiedad, planta y equipo	17	3	activo	deudora	no_corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
19	120101	Terrenos	18	4	activo	deudora	no_corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
20	120102	Edificaciones	18	4	activo	deudora	no_corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
21	120103	Mobiliario y equipo	18	4	activo	deudora	no_corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
22	120104	Equipo de transporte	18	4	activo	deudora	no_corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
23	120105	Equipo de cómputo	18	4	activo	deudora	no_corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
24	1202	Depreciación acumulada	17	3	activo	acreedora	no_corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
25	120201	Depreciación acumulada de edificaciones	24	4	activo	acreedora	no_corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
26	120202	Depreciación acumulada de mobiliario y equipo	24	4	activo	acreedora	no_corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
27	120203	Depreciación acumulada de equipo de transporte	24	4	activo	acreedora	no_corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
28	120204	Depreciación acumulada de equipo de cómputo	24	4	activo	acreedora	no_corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
29	2	PASIVO	\N	1	pasivo	acreedora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
30	21	PASIVO CORRIENTE	29	2	pasivo	acreedora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
31	2101	Cuentas por pagar comerciales	30	3	pasivo	acreedora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
32	210101	Proveedores	31	4	pasivo	acreedora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
33	210102	Documentos por pagar	31	4	pasivo	acreedora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
34	2102	Préstamos bancarios a corto plazo	30	3	pasivo	acreedora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
35	2103	Retenciones y descuentos	30	3	pasivo	acreedora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
36	210301	ISSS por pagar	35	4	pasivo	acreedora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
37	210302	AFP por pagar	35	4	pasivo	acreedora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
38	210303	Retención de impuesto sobre la renta	35	4	pasivo	acreedora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
39	2104	IVA débito fiscal	30	3	pasivo	acreedora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
40	2105	Impuesto sobre la renta por pagar	30	3	pasivo	acreedora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
41	2106	Gastos acumulados por pagar	30	3	pasivo	acreedora	corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
42	22	PASIVO NO CORRIENTE	29	2	pasivo	acreedora	no_corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
43	2201	Préstamos bancarios a largo plazo	42	3	pasivo	acreedora	no_corriente	t	2026-11-29 20:56:08	2026-11-29 20:56:08
44	3	PATRIMONIO	\N	1	patrimonio	acreedora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
45	31	CAPITAL CONTABLE	44	2	patrimonio	acreedora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
46	3101	Capital social	45	3	patrimonio	acreedora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
47	3102	Reserva legal	45	3	patrimonio	acreedora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
48	3103	Utilidades acumuladas	45	3	patrimonio	acreedora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
49	3104	Utilidad del ejercicio	45	3	patrimonio	acreedora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
50	3105	Pérdidas acumuladas	45	3	patrimonio	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
51	3106	Pérdida del ejercicio	45	3	patrimonio	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
52	4	CUENTAS DE RESULTADO DEUDORAS	\N	1	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
53	41	COSTOS	52	2	costo	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
54	4101	Costo de venta	53	3	costo	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
55	4102	Compras	53	3	costo	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
56	4103	Gastos sobre compras	53	3	costo	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
57	42	GASTOS DE OPERACIÓN	52	2	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
58	4201	Gastos de venta	57	3	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
59	420101	Sueldos y salarios (ventas)	58	4	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
60	420102	Publicidad y propaganda	58	4	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
61	420103	Depreciación (ventas)	58	4	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
62	420104	Cuentas incobrables	58	4	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
63	4202	Gastos de administración	57	3	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
64	420201	Sueldos y salarios (administración)	63	4	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
65	420202	Cuota patronal ISSS y AFP	63	4	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
66	420203	Energía eléctrica	63	4	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
67	420204	Agua	63	4	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
68	420205	Telefonía e internet	63	4	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
69	420206	Alquileres	63	4	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
70	420207	Papelería y útiles	63	4	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
71	420208	Seguros	63	4	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
72	420209	Depreciación (administración)	63	4	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
73	43	GASTOS NO DE OPERACIÓN	52	2	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
74	4301	Gastos financieros	73	3	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
75	430101	Intereses	74	4	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
76	430102	Comisiones bancarias	74	4	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
77	44	IMPUESTO SOBRE LA RENTA	52	2	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
78	4401	Gasto por impuesto sobre la renta	77	3	gasto	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
79	5	CUENTAS DE RESULTADO ACREEDORAS	\N	1	ingreso	acreedora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
80	51	INGRESOS DE OPERACIÓN	79	2	ingreso	acreedora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
81	5101	Ventas	80	3	ingreso	acreedora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
82	5102	Rebajas y devoluciones sobre ventas	80	3	ingreso	deudora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
83	5103	Rebajas y devoluciones sobre compras	80	3	costo	acreedora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
84	52	OTROS INGRESOS	79	2	ingreso	acreedora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
85	5201	Otros ingresos	84	3	ingreso	acreedora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
86	5202	Intereses ganados	84	3	ingreso	acreedora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
87	6	CUENTA LIQUIDADORA	\N	1	liquidadora	acreedora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
88	61	Pérdidas y ganancias	87	2	liquidadora	acreedora	\N	t	2026-11-29 20:56:08	2026-11-29 20:56:08
\.


--
-- Data for Name: decisiones; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.decisiones (id, titulo, descripcion, tmar, tasa_isr, provisional, created_at, updated_at) FROM stdin;
1	Renovar la refrigeración de la tienda	El congelador de Tienda Lilian tiene 11 años y está en mal estado: tuvo 2 fallas el último año ($200 en reparaciones), se arruina el 10 % de la mercadería fría y la propietaria dedica 8 horas al mes a limpiarlo. Vende unos $100 diarios de productos fríos. Alternativas mutuamente excluyentes: comprar un congelador nuevo ($700), comprar uno usado ($500) o reparar el actual ($300, dura 6 meses). Lo pagaría con ahorros (entrevista del 01/10/2026). TMAR 12 %: rendimiento de sus ahorros (2 % anual, entrevista) más 10 puntos de prima por riesgo de un negocio pequeño. ISR 10 %: tasa marginal estimada para una persona natural con este nivel de renta; hoy no declara renta, verificar con la tabla de la Ley del ISR.	12.0000	10.00	t	2026-11-29 23:06:36	2026-11-30 16:03:44
\.


--
-- Data for Name: detalle_partidas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.detalle_partidas (id, partida_id, cuenta_id, concepto, debe, haber, created_at, updated_at) FROM stdin;
3603	1678	4	Efectivo en caja	1500.00	0.00	2026-11-30 15:58:47	2026-11-30 15:58:47
3604	1678	6	Saldo en cuenta bancaria	3500.00	0.00	2026-11-30 15:58:47	2026-11-30 15:58:47
5286	2479	4	Efectivo en caja	1520.01	0.00	2026-11-30 16:25:06	2026-11-30 16:25:06
5287	2479	6	Saldo en cuenta bancaria	1729.28	0.00	2026-11-30 16:25:06	2026-11-30 16:25:06
5288	2479	11	Mercadería según conteo inicial	7600.00	0.00	2026-11-30 16:25:06	2026-11-30 16:25:06
5289	2479	21	Estantes, vitrina, congelador y refrigeradora (costo de compra)	2070.00	0.00	2026-11-30 16:25:06	2026-11-30 16:25:06
3605	1678	11	Mercadería según conteo inicial	7200.00	0.00	2026-11-30 15:58:47	2026-11-30 15:58:47
3606	1678	21	Estantes, vitrina, congelador y refrigeradora (costo de compra)	2070.00	0.00	2026-11-30 15:58:47	2026-11-30 15:58:47
5290	2479	26	Depreciación acumulada a la fecha	0.00	2024.67	2026-11-30 16:25:06	2026-11-30 16:25:06
5291	2479	41	Energía eléctrica de julio por pagar (parte de la tienda)	0.00	143.16	2026-11-30 16:25:06	2026-11-30 16:25:06
5292	2479	46	Capital de la propietaria	0.00	10751.46	2026-11-30 16:25:06	2026-11-30 16:25:06
5349	2507	55	huevos (cajillas de 30)	187.38	0.00	2026-11-30 16:25:21	2026-11-30 16:25:21
5350	2507	4	Pago de contado	0.00	187.38	2026-11-30 16:25:21	2026-11-30 16:25:21
5405	2535	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	163.53	0.00	2026-11-30 16:25:39	2026-11-30 16:25:39
5406	2535	4	Pago de contado	0.00	163.53	2026-11-30 16:25:39	2026-11-30 16:25:39
5464	2563	55	huevos (cajillas de 30)	150.85	0.00	2026-11-30 16:25:56	2026-11-30 16:25:56
5465	2563	4	Pago de contado	0.00	150.85	2026-11-30 16:25:56	2026-11-30 16:25:56
5523	2591	56	Flete	20.99	0.00	2026-11-30 16:26:10	2026-11-30 16:26:10
5524	2591	4	Pago de contado	0.00	20.99	2026-11-30 16:26:11	2026-11-30 16:26:11
5579	2619	76	Cargo del banco	2.50	0.00	2026-11-30 16:26:24	2026-11-30 16:26:24
5580	2619	6	Débito en cuenta	0.00	2.50	2026-11-30 16:26:24	2026-11-30 16:26:24
5641	2647	55	Big Cola, Cifrut y Agua Cielo	117.74	0.00	2026-11-30 16:26:38	2026-11-30 16:26:38
5642	2647	4	Pago de contado	0.00	117.74	2026-11-30 16:26:38	2026-11-30 16:26:38
5697	2675	55	harina de maíz	177.84	0.00	2026-11-30 16:26:54	2026-11-30 16:26:54
5698	2675	4	Pago de contado	0.00	177.84	2026-11-30 16:26:54	2026-11-30 16:26:54
5756	2703	55	pan dulce y quesadillas	49.62	0.00	2026-11-30 16:27:09	2026-11-30 16:27:09
5757	2703	4	Pago de contado	0.00	49.62	2026-11-30 16:27:09	2026-11-30 16:27:09
5815	2731	56	Flete	16.40	0.00	2026-11-30 16:27:25	2026-11-30 16:27:25
5816	2731	4	Pago de contado	0.00	16.40	2026-11-30 16:27:25	2026-11-30 16:27:25
5871	2759	55	pan dulce y quesadillas	53.16	0.00	2026-11-30 16:27:41	2026-11-30 16:27:41
5872	2759	4	Pago de contado	0.00	53.16	2026-11-30 16:27:41	2026-11-30 16:27:41
3607	1678	26	Depreciación acumulada a la fecha	0.00	2006.00	2026-11-30 15:58:47	2026-11-30 15:58:47
3608	1678	41	Energía eléctrica de diciembre por pagar (parte de la tienda)	0.00	139.44	2026-11-30 15:58:47	2026-11-30 15:58:47
3609	1678	46	Capital de la propietaria	0.00	12124.56	2026-11-30 15:58:47	2026-11-30 15:58:47
3664	1705	55	pan dulce y quesadillas	46.89	0.00	2026-11-30 15:59:00	2026-11-30 15:59:00
4069	1897	55	pan de caja y pastelitos	63.96	0.00	2026-11-30 16:01:37	2026-11-30 16:01:37
4070	1897	4	Pago de contado	0.00	63.96	2026-11-30 16:01:37	2026-11-30 16:01:37
3665	1705	4	Pago de contado	0.00	46.89	2026-11-30 15:59:00	2026-11-30 15:59:00
3714	1730	55	dulces, galletas y confitería	66.91	0.00	2026-11-30 15:59:13	2026-11-30 15:59:13
3715	1730	4	Pago de contado	0.00	66.91	2026-11-30 15:59:13	2026-11-30 15:59:13
3763	1753	56	Flete	20.02	0.00	2026-11-30 15:59:24	2026-11-30 15:59:24
3764	1753	4	Pago de contado	0.00	20.02	2026-11-30 15:59:24	2026-11-30 15:59:24
3810	1775	4	Efectivo de los cortes	1068.91	0.00	2026-11-30 15:59:35	2026-11-30 15:59:35
3811	1775	81	Ventas de mercadería	0.00	1068.91	2026-11-30 15:59:35	2026-11-30 15:59:35
3852	1796	4	Efectivo de los cortes	897.14	0.00	2026-11-30 15:59:46	2026-11-30 15:59:46
3853	1796	81	Ventas de mercadería	0.00	897.14	2026-11-30 15:59:46	2026-11-30 15:59:46
3895	1816	41	Sueldos pagados	733.80	0.00	2026-11-30 15:59:55	2026-11-30 15:59:55
3896	1816	6	Pago por transferencia	0.00	733.80	2026-11-30 15:59:55	2026-11-30 15:59:55
3934	1835	67	Consumo de la tienda (10 %)	3.38	0.00	2026-11-30 16:00:03	2026-11-30 16:00:03
3935	1835	46	Consumo de la casa (90 %): retiro de la propietaria	30.44	0.00	2026-11-30 16:00:03	2026-11-30 16:00:03
3936	1835	4	Pago de contado del recibo completo	0.00	33.82	2026-11-30 16:00:03	2026-11-30 16:00:03
3974	1854	55	pan de caja y pastelitos	68.87	0.00	2026-11-30 16:00:13	2026-11-30 16:00:13
3975	1854	4	Pago de contado	0.00	68.87	2026-11-30 16:00:13	2026-11-30 16:00:13
4010	1872	4	Efectivo de los cortes	1070.68	0.00	2026-11-30 16:00:22	2026-11-30 16:00:22
4011	1872	81	Ventas de mercadería	0.00	1070.68	2026-11-30 16:00:22	2026-11-30 16:00:22
4041	1886	41	Sueldos pagados	733.80	0.00	2026-11-30 16:00:29	2026-11-30 16:00:29
4042	1886	6	Pago por transferencia	0.00	733.80	2026-11-30 16:00:29	2026-11-30 16:00:29
4127	1925	55	detergente, lejía y jabón de lavar	233.35	0.00	2026-11-30 16:01:54	2026-11-30 16:01:54
4128	1925	4	Pago de contado	0.00	233.35	2026-11-30 16:01:54	2026-11-30 16:01:54
4183	1953	55	Big Cola, Cifrut y Agua Cielo	106.02	0.00	2026-11-30 16:02:07	2026-11-30 16:02:07
4184	1953	4	Pago de contado	0.00	106.02	2026-11-30 16:02:07	2026-11-30 16:02:07
4243	1981	55	harina de maíz	159.97	0.00	2026-11-30 16:02:21	2026-11-30 16:02:21
4244	1981	4	Pago de contado	0.00	159.97	2026-11-30 16:02:21	2026-11-30 16:02:21
4301	2009	55	leche, queso, crema y yogur	384.54	0.00	2026-11-30 16:02:34	2026-11-30 16:02:34
4302	2009	4	Pago de contado	0.00	384.54	2026-11-30 16:02:34	2026-11-30 16:02:34
4360	2037	55	pan de caja y pastelitos	56.98	0.00	2026-11-30 16:02:47	2026-11-30 16:02:47
5293	2480	5	Fondo fijo de caja chica	50.00	0.00	2026-11-30 16:25:06	2026-11-30 16:25:06
5294	2480	4	Salida de caja general	0.00	50.00	2026-11-30 16:25:06	2026-11-30 16:25:06
5351	2508	55	leche, queso, crema y yogur	382.34	0.00	2026-11-30 16:25:21	2026-11-30 16:25:21
5352	2508	4	Pago de contado	0.00	382.34	2026-11-30 16:25:21	2026-11-30 16:25:21
5407	2536	4	Efectivo de los cortes	1188.65	0.00	2026-11-30 16:25:40	2026-11-30 16:25:40
5408	2536	81	Ventas de mercadería	0.00	1188.65	2026-11-30 16:25:40	2026-11-30 16:25:40
5466	2564	55	boquitas	53.41	0.00	2026-11-30 16:25:56	2026-11-30 16:25:56
5467	2564	4	Pago de contado	0.00	53.41	2026-11-30 16:25:56	2026-11-30 16:25:56
5525	2592	4	Efectivo de los cortes	1153.43	0.00	2026-11-30 16:26:11	2026-11-30 16:26:11
5526	2592	81	Ventas de mercadería	0.00	1153.43	2026-11-30 16:26:11	2026-11-30 16:26:11
5581	2620	59	2 sueldos de $408.80	817.60	0.00	2026-11-30 16:26:25	2026-11-30 16:26:25
5582	2620	36	ISSS laboral 3 %	0.00	24.52	2026-11-30 16:26:25	2026-11-30 16:26:25
5583	2620	37	AFP laboral 7.25 %	0.00	59.28	2026-11-30 16:26:25	2026-11-30 16:26:25
5584	2620	41	Sueldos netos por pagar	0.00	733.80	2026-11-30 16:26:25	2026-11-30 16:26:25
5643	2648	4	Efectivo de los cortes	1248.53	0.00	2026-11-30 16:26:39	2026-11-30 16:26:39
5644	2648	81	Ventas de mercadería	0.00	1248.53	2026-11-30 16:26:39	2026-11-30 16:26:39
5699	2676	55	champú, jabón de baño y pasta dental	167.14	0.00	2026-11-30 16:26:54	2026-11-30 16:26:54
5700	2676	4	Pago de contado	0.00	167.14	2026-11-30 16:26:54	2026-11-30 16:26:54
5758	2704	4	Efectivo de los cortes	515.16	0.00	2026-11-30 16:27:09	2026-11-30 16:27:09
5759	2704	81	Ventas de mercadería	0.00	515.16	2026-11-30 16:27:09	2026-11-30 16:27:09
5817	2732	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	195.21	0.00	2026-11-30 16:27:26	2026-11-30 16:27:26
5818	2732	4	Pago de contado	0.00	195.21	2026-11-30 16:27:26	2026-11-30 16:27:26
5873	2760	4	Efectivo de los cortes	856.34	0.00	2026-11-30 16:27:41	2026-11-30 16:27:41
5874	2760	81	Ventas de mercadería	0.00	856.34	2026-11-30 16:27:41	2026-11-30 16:27:41
3610	1679	4	COMPRA	600.00	0.00	2026-11-30 15:58:48	2026-11-30 15:58:48
3611	1679	6	COMPRA	0.00	600.00	2026-11-30 15:58:48	2026-11-30 15:58:48
4071	1898	55	tomate, cebolla, chile verde y plátano	88.85	0.00	2026-11-30 16:01:38	2026-11-30 16:01:38
4072	1898	4	Pago de contado	0.00	88.85	2026-11-30 16:01:38	2026-11-30 16:01:38
3666	1706	55	huevos (cajillas de 30)	178.41	0.00	2026-11-30 15:59:01	2026-11-30 15:59:01
3667	1706	4	Pago de contado	0.00	178.41	2026-11-30 15:59:01	2026-11-30 15:59:01
3716	1731	55	harina de maíz	198.66	0.00	2026-11-30 15:59:13	2026-11-30 15:59:13
3717	1731	4	Pago de contado	0.00	198.66	2026-11-30 15:59:13	2026-11-30 15:59:13
3765	1754	4	Efectivo de los cortes	633.05	0.00	2026-11-30 15:59:25	2026-11-30 15:59:25
3766	1754	81	Ventas de mercadería	0.00	633.05	2026-11-30 15:59:25	2026-11-30 15:59:25
3812	1776	55	pan dulce y quesadillas	54.10	0.00	2026-11-30 15:59:35	2026-11-30 15:59:35
3813	1776	4	Pago de contado	0.00	54.10	2026-11-30 15:59:35	2026-11-30 15:59:35
3854	1797	55	boquitas	63.38	0.00	2026-11-30 15:59:47	2026-11-30 15:59:47
3855	1797	4	Pago de contado	0.00	63.38	2026-11-30 15:59:47	2026-11-30 15:59:47
3897	1817	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	175.40	0.00	2026-11-30 15:59:55	2026-11-30 15:59:55
3898	1817	4	Pago de contado	0.00	175.40	2026-11-30 15:59:55	2026-11-30 15:59:55
3937	1836	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	152.72	0.00	2026-11-30 16:00:04	2026-11-30 16:00:04
3938	1836	4	Pago de contado	0.00	152.72	2026-11-30 16:00:04	2026-11-30 16:00:04
3976	1855	55	arroz, frijol, sal, azúcar y aceite	282.96	0.00	2026-11-30 16:00:14	2026-11-30 16:00:14
3977	1855	4	Pago de contado	0.00	282.96	2026-11-30 16:00:14	2026-11-30 16:00:14
4012	1873	55	pan de caja y pastelitos	50.73	0.00	2026-11-30 16:00:22	2026-11-30 16:00:22
4013	1873	4	Pago de contado	0.00	50.73	2026-11-30 16:00:22	2026-11-30 16:00:22
4043	1887	36	ISSS laboral y patronal	85.84	0.00	2026-11-30 16:00:29	2026-11-30 16:00:29
4044	1887	37	AFP laboral y patronal	130.82	0.00	2026-11-30 16:00:29	2026-11-30 16:00:29
4045	1887	6	Pago en línea	0.00	216.66	2026-11-30 16:00:29	2026-11-30 16:00:29
4129	1926	4	Efectivo de los cortes	900.87	0.00	2026-11-30 16:01:54	2026-11-30 16:01:54
4130	1926	81	Ventas de mercadería	0.00	900.87	2026-11-30 16:01:54	2026-11-30 16:01:54
4185	1954	55	pan dulce y quesadillas	41.17	0.00	2026-11-30 16:02:08	2026-11-30 16:02:08
4186	1954	4	Pago de contado	0.00	41.17	2026-11-30 16:02:08	2026-11-30 16:02:08
4245	1982	55	dulces, galletas y confitería	65.45	0.00	2026-11-30 16:02:21	2026-11-30 16:02:21
4246	1982	4	Pago de contado	0.00	65.45	2026-11-30 16:02:21	2026-11-30 16:02:21
4303	2010	4	Reintegro	40.58	0.00	2026-11-30 16:02:35	2026-11-30 16:02:35
4304	2010	83	Pan vencido (10 % de lo comprado)	0.00	40.58	2026-11-30 16:02:35	2026-11-30 16:02:35
4361	2037	4	Pago de contado	0.00	56.98	2026-11-30 16:02:47	2026-11-30 16:02:47
4417	2064	55	leche, queso, crema y yogur	376.14	0.00	2026-11-30 16:03:02	2026-11-30 16:03:02
5295	2481	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	143.94	0.00	2026-11-30 16:25:07	2026-11-30 16:25:07
5296	2481	4	Pago de contado	0.00	143.94	2026-11-30 16:25:07	2026-11-30 16:25:07
5353	2509	55	boquitas	64.56	0.00	2026-11-30 16:25:22	2026-11-30 16:25:22
5354	2509	4	Pago de contado	0.00	64.56	2026-11-30 16:25:22	2026-11-30 16:25:22
5409	2537	55	pan de caja y pastelitos	63.99	0.00	2026-11-30 16:25:40	2026-11-30 16:25:40
5410	2537	4	Pago de contado	0.00	63.99	2026-11-30 16:25:40	2026-11-30 16:25:40
5468	2565	66	Consumo de la tienda del mes anterior (60 %)	144.18	0.00	2026-11-30 16:25:57	2026-11-30 16:25:57
5469	2565	46	Consumo de la casa (40 %): retiro de la propietaria	96.12	0.00	2026-11-30 16:25:57	2026-11-30 16:25:57
5470	2565	4	Pago de contado del recibo completo	0.00	240.30	2026-11-30 16:25:57	2026-11-30 16:25:57
5527	2593	55	Big Cola, Cifrut y Agua Cielo	90.50	0.00	2026-11-30 16:26:12	2026-11-30 16:26:12
5528	2593	4	Pago de contado	0.00	90.50	2026-11-30 16:26:12	2026-11-30 16:26:12
5585	2621	65	Cuota patronal	132.86	0.00	2026-11-30 16:26:26	2026-11-30 16:26:26
5586	2621	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-30 16:26:26	2026-11-30 16:26:26
5587	2621	37	AFP patronal 8.75 %	0.00	71.54	2026-11-30 16:26:26	2026-11-30 16:26:26
5645	2649	55	pan dulce y quesadillas	54.69	0.00	2026-11-30 16:26:39	2026-11-30 16:26:39
5646	2649	4	Pago de contado	0.00	54.69	2026-11-30 16:26:39	2026-11-30 16:26:39
5701	2677	5	Reposición	95.82	0.00	2026-11-30 16:26:55	2026-11-30 16:26:55
5702	2677	4	Salida de caja general	0.00	95.82	2026-11-30 16:26:55	2026-11-30 16:26:55
5760	2705	55	leche, queso, crema y yogur	338.84	0.00	2026-11-30 16:27:10	2026-11-30 16:27:10
5761	2705	4	Pago de contado	0.00	338.84	2026-11-30 16:27:10	2026-11-30 16:27:10
5819	2733	55	pan de caja y pastelitos	51.18	0.00	2026-11-30 16:27:26	2026-11-30 16:27:26
5820	2733	4	Pago de contado	0.00	51.18	2026-11-30 16:27:26	2026-11-30 16:27:26
5875	2761	55	leche, queso, crema y yogur	368.58	0.00	2026-11-30 16:27:42	2026-11-30 16:27:42
5876	2761	4	Pago de contado	0.00	368.58	2026-11-30 16:27:42	2026-11-30 16:27:42
3612	1680	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	209.52	0.00	2026-11-30 15:58:48	2026-11-30 15:58:48
3613	1680	4	Pago de contado	0.00	209.52	2026-11-30 15:58:48	2026-11-30 15:58:48
3668	1707	55	leche, queso, crema y yogur	364.98	0.00	2026-11-30 15:59:01	2026-11-30 15:59:01
3669	1707	4	Pago de contado	0.00	364.98	2026-11-30 15:59:01	2026-11-30 15:59:01
4073	1899	56	Flete	18.47	0.00	2026-11-30 16:01:38	2026-11-30 16:01:38
4074	1899	4	Pago de contado	0.00	18.47	2026-11-30 16:01:38	2026-11-30 16:01:38
3718	1732	55	champú, jabón de baño y pasta dental	130.95	0.00	2026-11-30 15:59:14	2026-11-30 15:59:14
3719	1732	4	Pago de contado	0.00	130.95	2026-11-30 15:59:14	2026-11-30 15:59:14
3767	1755	55	arroz, frijol, sal, azúcar y aceite	596.31	0.00	2026-11-30 15:59:25	2026-11-30 15:59:25
3768	1755	4	Pago de contado	0.00	596.31	2026-11-30 15:59:25	2026-11-30 15:59:25
3814	1777	55	huevos (cajillas de 30)	161.08	0.00	2026-11-30 15:59:36	2026-11-30 15:59:36
3815	1777	4	Pago de contado	0.00	161.08	2026-11-30 15:59:36	2026-11-30 15:59:36
3856	1798	70	Bolsas y papelería (parte de la tienda)	46.43	0.00	2026-11-30 15:59:47	2026-11-30 15:59:47
3857	1798	4	Pago de contado	0.00	46.43	2026-11-30 15:59:47	2026-11-30 15:59:47
3899	1818	55	pan de caja y pastelitos	67.96	0.00	2026-11-30 15:59:56	2026-11-30 15:59:56
3900	1818	4	Pago de contado	0.00	67.96	2026-11-30 15:59:56	2026-11-30 15:59:56
3939	1837	55	jamón, salchichas y mortadela	201.61	0.00	2026-11-30 16:00:05	2026-11-30 16:00:05
3940	1837	4	Pago de contado	0.00	201.61	2026-11-30 16:00:05	2026-11-30 16:00:05
3978	1856	56	Flete	16.62	0.00	2026-11-30 16:00:14	2026-11-30 16:00:14
3979	1856	4	Pago de contado	0.00	16.62	2026-11-30 16:00:14	2026-11-30 16:00:14
4014	1874	55	huevos (cajillas de 30)	177.56	0.00	2026-11-30 16:00:23	2026-11-30 16:00:23
4015	1874	4	Pago de contado	0.00	177.56	2026-11-30 16:00:23	2026-11-30 16:00:23
4046	1888	61	3 meses de $2.67	8.00	0.00	2026-11-30 16:00:30	2026-11-30 16:00:30
4047	1888	26	Depreciación del periodo	0.00	8.00	2026-11-30 16:00:30	2026-11-30 16:00:30
4131	1927	55	boquitas y galletas	109.35	0.00	2026-11-30 16:01:55	2026-11-30 16:01:55
4132	1927	4	Pago de contado	0.00	109.35	2026-11-30 16:01:55	2026-11-30 16:01:55
4187	1955	4	Efectivo de los cortes	847.43	0.00	2026-11-30 16:02:08	2026-11-30 16:02:08
4188	1955	81	Ventas de mercadería	0.00	847.43	2026-11-30 16:02:08	2026-11-30 16:02:08
4247	1983	67	Consumo de la tienda (10 %)	3.11	0.00	2026-11-30 16:02:22	2026-11-30 16:02:22
4248	1983	46	Consumo de la casa (90 %): retiro de la propietaria	27.94	0.00	2026-11-30 16:02:22	2026-11-30 16:02:22
4249	1983	4	Pago de contado del recibo completo	0.00	31.05	2026-11-30 16:02:22	2026-11-30 16:02:22
4305	2011	4	Efectivo de los cortes	807.96	0.00	2026-11-30 16:02:35	2026-11-30 16:02:35
4306	2011	81	Ventas de mercadería	0.00	807.96	2026-11-30 16:02:35	2026-11-30 16:02:35
4362	2038	55	tomate, cebolla, chile verde y plátano	117.53	0.00	2026-11-30 16:02:48	2026-11-30 16:02:48
4363	2038	4	Pago de contado	0.00	117.53	2026-11-30 16:02:48	2026-11-30 16:02:48
4418	2064	4	Pago de contado	0.00	376.14	2026-11-30 16:03:02	2026-11-30 16:03:02
4469	2090	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	141.79	0.00	2026-11-30 16:03:13	2026-11-30 16:03:13
4470	2090	4	Pago de contado	0.00	141.79	2026-11-30 16:03:13	2026-11-30 16:03:13
5297	2482	55	pan de caja y pastelitos	67.89	0.00	2026-11-30 16:25:07	2026-11-30 16:25:07
5298	2482	4	Pago de contado	0.00	67.89	2026-11-30 16:25:07	2026-11-30 16:25:07
5355	2510	55	detergente, lejía y jabón de lavar	200.58	0.00	2026-11-30 16:25:23	2026-11-30 16:25:23
5356	2510	4	Pago de contado	0.00	200.58	2026-11-30 16:25:23	2026-11-30 16:25:23
5411	2538	55	huevos (cajillas de 30)	148.53	0.00	2026-11-30 16:25:41	2026-11-30 16:25:41
5412	2538	4	Pago de contado	0.00	148.53	2026-11-30 16:25:41	2026-11-30 16:25:41
5471	2566	55	boquitas y galletas	126.60	0.00	2026-11-30 16:25:58	2026-11-30 16:25:58
5472	2566	4	Pago de contado	0.00	126.60	2026-11-30 16:25:58	2026-11-30 16:25:58
5529	2594	55	huevos (cajillas de 30)	182.01	0.00	2026-11-30 16:26:12	2026-11-30 16:26:12
5530	2594	4	Pago de contado	0.00	182.01	2026-11-30 16:26:12	2026-11-30 16:26:12
5588	2622	41	Sueldos pagados	733.80	0.00	2026-11-30 16:26:26	2026-11-30 16:26:26
5589	2622	6	Pago por transferencia	0.00	733.80	2026-11-30 16:26:26	2026-11-30 16:26:26
5647	2650	55	huevos (cajillas de 30)	154.22	0.00	2026-11-30 16:26:40	2026-11-30 16:26:40
5648	2650	4	Pago de contado	0.00	154.22	2026-11-30 16:26:40	2026-11-30 16:26:40
5703	2678	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	131.16	0.00	2026-11-30 16:26:55	2026-11-30 16:26:55
5704	2678	4	Pago de contado	0.00	131.16	2026-11-30 16:26:55	2026-11-30 16:26:55
5762	2706	55	huevos (cajillas de 30)	159.26	0.00	2026-11-30 16:27:11	2026-11-30 16:27:11
5763	2706	4	Pago de contado	0.00	159.26	2026-11-30 16:27:11	2026-11-30 16:27:11
5821	2734	56	Flete	15.65	0.00	2026-11-30 16:27:27	2026-11-30 16:27:27
5822	2734	4	Pago de contado	0.00	15.65	2026-11-30 16:27:27	2026-11-30 16:27:27
5877	2762	55	boquitas	63.12	0.00	2026-11-30 16:27:42	2026-11-30 16:27:42
5878	2762	4	Pago de contado	0.00	63.12	2026-11-30 16:27:42	2026-11-30 16:27:42
4075	1900	4	Efectivo de los cortes	482.91	0.00	2026-11-30 16:01:39	2026-11-30 16:01:39
4076	1900	81	Ventas de mercadería	0.00	482.91	2026-11-30 16:01:39	2026-11-30 16:01:39
4133	1928	55	tomate, cebolla, chile verde y plátano	128.94	0.00	2026-11-30 16:01:55	2026-11-30 16:01:55
4134	1928	4	Pago de contado	0.00	128.94	2026-11-30 16:01:55	2026-11-30 16:01:55
3614	1681	55	pan de caja y pastelitos	56.73	0.00	2026-11-30 15:58:49	2026-11-30 15:58:49
3615	1681	4	Pago de contado	0.00	56.73	2026-11-30 15:58:49	2026-11-30 15:58:49
3670	1708	55	boquitas	54.27	0.00	2026-11-30 15:59:02	2026-11-30 15:59:02
3671	1708	4	Pago de contado	0.00	54.27	2026-11-30 15:59:02	2026-11-30 15:59:02
3720	1733	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	232.95	0.00	2026-11-30 15:59:14	2026-11-30 15:59:14
3721	1733	4	Pago de contado	0.00	232.95	2026-11-30 15:59:14	2026-11-30 15:59:14
3769	1756	55	Big Cola, Cifrut y Agua Cielo	113.52	0.00	2026-11-30 15:59:26	2026-11-30 15:59:26
3770	1756	4	Pago de contado	0.00	113.52	2026-11-30 15:59:26	2026-11-30 15:59:26
3816	1778	55	leche, queso, crema y yogur	344.60	0.00	2026-11-30 15:59:36	2026-11-30 15:59:36
3817	1778	4	Pago de contado	0.00	344.60	2026-11-30 15:59:36	2026-11-30 15:59:36
3858	1799	55	boquitas y galletas	139.59	0.00	2026-11-30 15:59:47	2026-11-30 15:59:47
3859	1799	4	Pago de contado	0.00	139.59	2026-11-30 15:59:47	2026-11-30 15:59:47
3901	1819	55	tomate, cebolla, chile verde y plátano	92.01	0.00	2026-11-30 15:59:56	2026-11-30 15:59:56
3902	1819	4	Pago de contado	0.00	92.01	2026-11-30 15:59:56	2026-11-30 15:59:56
3941	1838	70	Bolsas y limpieza (parte de la tienda)	48.94	0.00	2026-11-30 16:00:05	2026-11-30 16:00:05
3942	1838	4	Pago de contado	0.00	48.94	2026-11-30 16:00:05	2026-11-30 16:00:05
3980	1857	4	Efectivo de los cortes	1117.88	0.00	2026-11-30 16:00:15	2026-11-30 16:00:15
3981	1857	81	Ventas de mercadería	0.00	1117.88	2026-11-30 16:00:15	2026-11-30 16:00:15
4016	1875	55	Big Cola, Cifrut y Agua Cielo	105.41	0.00	2026-11-30 16:00:23	2026-11-30 16:00:23
4017	1875	4	Pago de contado	0.00	105.41	2026-11-30 16:00:23	2026-11-30 16:00:23
4048	1889	66	Consumo de la tienda de marzo	149.01	0.00	2026-11-30 16:00:30	2026-11-30 16:00:30
4049	1889	41	Se paga en el siguiente periodo	0.00	149.01	2026-11-30 16:00:30	2026-11-30 16:00:30
4189	1956	55	leche, queso, crema y yogur	333.22	0.00	2026-11-30 16:02:09	2026-11-30 16:02:09
4190	1956	4	Pago de contado	0.00	333.22	2026-11-30 16:02:09	2026-11-30 16:02:09
4250	1984	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	124.54	0.00	2026-11-30 16:02:22	2026-11-30 16:02:22
4251	1984	4	Pago de contado	0.00	124.54	2026-11-30 16:02:22	2026-11-30 16:02:22
4307	2012	55	boquitas	60.95	0.00	2026-11-30 16:02:36	2026-11-30 16:02:36
4308	2012	4	Pago de contado	0.00	60.95	2026-11-30 16:02:36	2026-11-30 16:02:36
4364	2039	56	Flete	16.68	0.00	2026-11-30 16:02:48	2026-11-30 16:02:48
4365	2039	4	Pago de contado	0.00	16.68	2026-11-30 16:02:48	2026-11-30 16:02:48
4419	2065	55	boquitas	60.58	0.00	2026-11-30 16:03:02	2026-11-30 16:03:02
4420	2065	4	Pago de contado	0.00	60.58	2026-11-30 16:03:02	2026-11-30 16:03:02
4471	2091	4	Efectivo de los cortes	1037.85	0.00	2026-11-30 16:03:13	2026-11-30 16:03:13
5299	2483	55	tomate, cebolla, chile verde y plátano	126.55	0.00	2026-11-30 16:25:08	2026-11-30 16:25:08
5300	2483	4	Pago de contado	0.00	126.55	2026-11-30 16:25:08	2026-11-30 16:25:08
5357	2511	4	Efectivo de los cortes	778.43	0.00	2026-11-30 16:25:23	2026-11-30 16:25:23
5358	2511	81	Ventas de mercadería	0.00	778.43	2026-11-30 16:25:23	2026-11-30 16:25:23
5413	2539	55	Big Cola, Cifrut y Agua Cielo	92.00	0.00	2026-11-30 16:25:42	2026-11-30 16:25:42
5414	2539	4	Pago de contado	0.00	92.00	2026-11-30 16:25:42	2026-11-30 16:25:42
3616	1682	55	tomate, cebolla, chile verde y plátano	128.15	0.00	2026-11-30 15:58:50	2026-11-30 15:58:50
3617	1682	4	Pago de contado	0.00	128.15	2026-11-30 15:58:50	2026-11-30 15:58:50
5473	2567	4	Efectivo de los cortes	926.78	0.00	2026-11-30 16:25:58	2026-11-30 16:25:58
5474	2567	81	Ventas de mercadería	0.00	926.78	2026-11-30 16:25:58	2026-11-30 16:25:58
5531	2595	55	pan dulce y quesadillas	41.80	0.00	2026-11-30 16:26:13	2026-11-30 16:26:13
5532	2595	4	Pago de contado	0.00	41.80	2026-11-30 16:26:13	2026-11-30 16:26:13
5590	2623	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	169.26	0.00	2026-11-30 16:26:27	2026-11-30 16:26:27
3672	1709	55	detergente, lejía y jabón de lavar	236.26	0.00	2026-11-30 15:59:02	2026-11-30 15:59:02
3673	1709	4	Pago de contado	0.00	236.26	2026-11-30 15:59:02	2026-11-30 15:59:02
5591	2623	4	Pago de contado	0.00	169.26	2026-11-30 16:26:27	2026-11-30 16:26:27
5649	2651	55	leche, queso, crema y yogur	328.12	0.00	2026-11-30 16:26:41	2026-11-30 16:26:41
5650	2651	4	Pago de contado	0.00	328.12	2026-11-30 16:26:41	2026-11-30 16:26:41
5705	2679	4	Efectivo de los cortes	1232.33	0.00	2026-11-30 16:26:56	2026-11-30 16:26:56
5706	2679	81	Ventas de mercadería	0.00	1232.33	2026-11-30 16:26:56	2026-11-30 16:26:56
5764	2707	55	boquitas	56.45	0.00	2026-11-30 16:27:11	2026-11-30 16:27:11
5765	2707	4	Pago de contado	0.00	56.45	2026-11-30 16:27:11	2026-11-30 16:27:11
3722	1734	4	Efectivo de los cortes	1227.29	0.00	2026-11-30 15:59:15	2026-11-30 15:59:15
3723	1734	81	Ventas de mercadería	0.00	1227.29	2026-11-30 15:59:15	2026-11-30 15:59:15
5823	2735	55	frijol, sal, leche, popcorn y papel higiénico	36.75	0.00	2026-11-30 16:27:27	2026-11-30 16:27:27
5824	2735	4	Pago de contado	0.00	36.75	2026-11-30 16:27:27	2026-11-30 16:27:27
5879	2763	55	Coca-Cola 1.25 L y azúcar Del Cañal (7 productos)	92.82	0.00	2026-11-30 16:27:43	2026-11-30 16:27:43
5880	2763	4	Pago de contado	0.00	92.82	2026-11-30 16:27:43	2026-11-30 16:27:43
4077	1901	55	arroz, frijol, sal, azúcar y aceite	450.48	0.00	2026-11-30 16:01:40	2026-11-30 16:01:40
4078	1901	4	Pago de contado	0.00	450.48	2026-11-30 16:01:40	2026-11-30 16:01:40
4135	1929	55	café instantáneo	101.89	0.00	2026-11-30 16:01:55	2026-11-30 16:01:55
4136	1929	4	Pago de contado	0.00	101.89	2026-11-30 16:01:55	2026-11-30 16:01:55
3771	1757	56	Flete	21.47	0.00	2026-11-30 15:59:26	2026-11-30 15:59:26
3772	1757	4	Pago de contado	0.00	21.47	2026-11-30 15:59:26	2026-11-30 15:59:26
3818	1779	55	boquitas	56.12	0.00	2026-11-30 15:59:37	2026-11-30 15:59:37
3819	1779	4	Pago de contado	0.00	56.12	2026-11-30 15:59:37	2026-11-30 15:59:37
3860	1800	55	jamón, salchichas y mortadela	169.62	0.00	2026-11-30 15:59:48	2026-11-30 15:59:48
3861	1800	4	Pago de contado	0.00	169.62	2026-11-30 15:59:48	2026-11-30 15:59:48
3903	1820	56	Flete	20.98	0.00	2026-11-30 15:59:57	2026-11-30 15:59:57
3904	1820	4	Pago de contado	0.00	20.98	2026-11-30 15:59:57	2026-11-30 15:59:57
3943	1839	55	pan de caja y pastelitos	66.75	0.00	2026-11-30 16:00:05	2026-11-30 16:00:05
3944	1839	4	Pago de contado	0.00	66.75	2026-11-30 16:00:05	2026-11-30 16:00:05
3982	1858	55	Big Cola, Cifrut y Agua Cielo	89.70	0.00	2026-11-30 16:00:15	2026-11-30 16:00:15
3983	1858	4	Pago de contado	0.00	89.70	2026-11-30 16:00:15	2026-11-30 16:00:15
4018	1876	55	pan dulce y quesadillas	54.27	0.00	2026-11-30 16:00:24	2026-11-30 16:00:24
4019	1876	4	Pago de contado	0.00	54.27	2026-11-30 16:00:24	2026-11-30 16:00:24
4050	1890	54	\N	7200.00	0.00	2026-11-30 16:00:31	2026-11-30 16:00:31
4051	1890	11	\N	0.00	7200.00	2026-11-30 16:00:31	2026-11-30 16:00:31
4191	1957	55	boquitas	56.43	0.00	2026-11-30 16:02:09	2026-11-30 16:02:09
4192	1957	4	Pago de contado	0.00	56.43	2026-11-30 16:02:09	2026-11-30 16:02:09
4252	1985	55	jamón, salchichas y mortadela	198.29	0.00	2026-11-30 16:02:23	2026-11-30 16:02:23
4253	1985	4	Pago de contado	0.00	198.29	2026-11-30 16:02:23	2026-11-30 16:02:23
4309	2013	70	Bolsas y papelería (parte de la tienda)	41.84	0.00	2026-11-30 16:02:36	2026-11-30 16:02:36
4310	2013	4	Pago de contado	0.00	41.84	2026-11-30 16:02:36	2026-11-30 16:02:36
4366	2040	4	Efectivo de los cortes	486.05	0.00	2026-11-30 16:02:49	2026-11-30 16:02:49
4367	2040	81	Ventas de mercadería	0.00	486.05	2026-11-30 16:02:49	2026-11-30 16:02:49
4421	2066	55	detergente, lejía y jabón de lavar	202.52	0.00	2026-11-30 16:03:03	2026-11-30 16:03:03
4422	2066	4	Pago de contado	0.00	202.52	2026-11-30 16:03:03	2026-11-30 16:03:03
4472	2091	81	Ventas de mercadería	0.00	1037.85	2026-11-30 16:03:13	2026-11-30 16:03:13
4522	2115	4	Efectivo de los cortes	608.05	0.00	2026-11-30 16:03:23	2026-11-30 16:03:23
4523	2115	81	Ventas de mercadería	0.00	608.05	2026-11-30 16:03:23	2026-11-30 16:03:23
4567	2136	55	detergente, lejía y jabón de lavar	239.62	0.00	2026-11-30 16:03:35	2026-11-30 16:03:35
4568	2136	4	Pago de contado	0.00	239.62	2026-11-30 16:03:35	2026-11-30 16:03:35
4607	2156	55	jamón, salchichas y mortadela	187.59	0.00	2026-11-30 16:03:43	2026-11-30 16:03:43
5301	2484	56	Flete	17.37	0.00	2026-11-30 16:25:09	2026-11-30 16:25:09
5302	2484	4	Pago de contado	0.00	17.37	2026-11-30 16:25:09	2026-11-30 16:25:09
5359	2512	55	boquitas y galletas	114.93	0.00	2026-11-30 16:25:24	2026-11-30 16:25:24
5360	2512	4	Pago de contado	0.00	114.93	2026-11-30 16:25:24	2026-11-30 16:25:24
5415	2540	55	pan dulce y quesadillas	53.47	0.00	2026-11-30 16:25:42	2026-11-30 16:25:42
5416	2540	4	Pago de contado	0.00	53.47	2026-11-30 16:25:42	2026-11-30 16:25:42
5475	2568	55	harina de maíz	201.10	0.00	2026-11-30 16:25:59	2026-11-30 16:25:59
5476	2568	4	Pago de contado	0.00	201.10	2026-11-30 16:25:59	2026-11-30 16:25:59
5533	2596	55	leche, queso, crema y yogur	347.91	0.00	2026-11-30 16:26:13	2026-11-30 16:26:13
5534	2596	4	Pago de contado	0.00	347.91	2026-11-30 16:26:13	2026-11-30 16:26:13
5592	2624	55	pan de caja y pastelitos	55.75	0.00	2026-11-30 16:26:27	2026-11-30 16:26:27
5593	2624	4	Pago de contado	0.00	55.75	2026-11-30 16:26:27	2026-11-30 16:26:27
5651	2652	55	boquitas	63.71	0.00	2026-11-30 16:26:41	2026-11-30 16:26:41
5652	2652	4	Pago de contado	0.00	63.71	2026-11-30 16:26:41	2026-11-30 16:26:41
3618	1683	56	Flete	20.89	0.00	2026-11-30 15:58:50	2026-11-30 15:58:50
3619	1683	4	Pago de contado	0.00	20.89	2026-11-30 15:58:50	2026-11-30 15:58:50
5707	2680	55	pan de caja y pastelitos	56.75	0.00	2026-11-30 16:26:56	2026-11-30 16:26:56
5708	2680	4	Pago de contado	0.00	56.75	2026-11-30 16:26:56	2026-11-30 16:26:56
5766	2708	66	Consumo de la tienda del mes anterior (60 %)	142.32	0.00	2026-11-30 16:27:12	2026-11-30 16:27:12
5767	2708	46	Consumo de la casa (40 %): retiro de la propietaria	94.88	0.00	2026-11-30 16:27:12	2026-11-30 16:27:12
5768	2708	4	Pago de contado del recibo completo	0.00	237.20	2026-11-30 16:27:12	2026-11-30 16:27:12
5825	2736	55	pollo Pollo Indio, Tang y chocobitos	60.54	0.00	2026-11-30 16:27:28	2026-11-30 16:27:28
5826	2736	4	Pago de contado	0.00	60.54	2026-11-30 16:27:28	2026-11-30 16:27:28
5881	2764	4	Efectivo de los cortes	747.04	0.00	2026-11-30 16:27:43	2026-11-30 16:27:43
5882	2764	81	Ventas de mercadería	0.00	747.04	2026-11-30 16:27:43	2026-11-30 16:27:43
4079	1902	55	Big Cola, Cifrut y Agua Cielo	109.52	0.00	2026-11-30 16:01:40	2026-11-30 16:01:40
4080	1902	4	Pago de contado	0.00	109.52	2026-11-30 16:01:40	2026-11-30 16:01:40
4137	1930	56	Flete	21.56	0.00	2026-11-30 16:01:56	2026-11-30 16:01:56
4138	1930	4	Pago de contado	0.00	21.56	2026-11-30 16:01:56	2026-11-30 16:01:56
3674	1710	4	Efectivo de los cortes	758.85	0.00	2026-11-30 15:59:03	2026-11-30 15:59:03
3675	1710	81	Ventas de mercadería	0.00	758.85	2026-11-30 15:59:03	2026-11-30 15:59:03
3724	1735	55	pan de caja y pastelitos	57.04	0.00	2026-11-30 15:59:15	2026-11-30 15:59:15
3725	1735	4	Pago de contado	0.00	57.04	2026-11-30 15:59:15	2026-11-30 15:59:15
3773	1758	55	pan dulce y quesadillas	52.19	0.00	2026-11-30 15:59:27	2026-11-30 15:59:27
3774	1758	4	Pago de contado	0.00	52.19	2026-11-30 15:59:27	2026-11-30 15:59:27
3820	1780	55	detergente, lejía y jabón de lavar	243.92	0.00	2026-11-30 15:59:37	2026-11-30 15:59:37
3821	1780	4	Pago de contado	0.00	243.92	2026-11-30 15:59:37	2026-11-30 15:59:37
3862	1801	55	dulces, galletas y confitería	83.48	0.00	2026-11-30 15:59:48	2026-11-30 15:59:48
3863	1801	4	Pago de contado	0.00	83.48	2026-11-30 15:59:48	2026-11-30 15:59:48
3905	1821	4	Efectivo de los cortes	566.73	0.00	2026-11-30 15:59:57	2026-11-30 15:59:57
3906	1821	81	Ventas de mercadería	0.00	566.73	2026-11-30 15:59:57	2026-11-30 15:59:57
3945	1840	36	ISSS laboral y patronal	85.84	0.00	2026-11-30 16:00:06	2026-11-30 16:00:06
3946	1840	37	AFP laboral y patronal	130.82	0.00	2026-11-30 16:00:06	2026-11-30 16:00:06
3947	1840	6	Pago en línea	0.00	216.66	2026-11-30 16:00:06	2026-11-30 16:00:06
3984	1859	55	huevos (cajillas de 30)	173.63	0.00	2026-11-30 16:00:16	2026-11-30 16:00:16
3985	1859	4	Pago de contado	0.00	173.63	2026-11-30 16:00:16	2026-11-30 16:00:16
4020	1877	4	Efectivo de los cortes	855.59	0.00	2026-11-30 16:00:24	2026-11-30 16:00:24
4021	1877	81	Ventas de mercadería	0.00	855.59	2026-11-30 16:00:24	2026-11-30 16:00:24
4052	1891	54	\N	19884.55	0.00	2026-11-30 16:00:31	2026-11-30 16:00:31
4053	1891	55	\N	0.00	19884.55	2026-11-30 16:00:31	2026-11-30 16:00:31
4193	1958	4	Efectivo de los cortes	617.74	0.00	2026-11-30 16:02:10	2026-11-30 16:02:10
4194	1958	81	Ventas de mercadería	0.00	617.74	2026-11-30 16:02:10	2026-11-30 16:02:10
4254	1986	70	Bolsas y limpieza (parte de la tienda)	42.30	0.00	2026-11-30 16:02:23	2026-11-30 16:02:23
4255	1986	4	Pago de contado	0.00	42.30	2026-11-30 16:02:23	2026-11-30 16:02:23
4311	2014	55	boquitas y galletas	125.39	0.00	2026-11-30 16:02:37	2026-11-30 16:02:37
4312	2014	4	Pago de contado	0.00	125.39	2026-11-30 16:02:37	2026-11-30 16:02:37
4368	2041	55	arroz, frijol, sal, azúcar y aceite	320.72	0.00	2026-11-30 16:02:49	2026-11-30 16:02:49
4369	2041	4	Pago de contado	0.00	320.72	2026-11-30 16:02:49	2026-11-30 16:02:49
4423	2067	4	Efectivo de los cortes	1018.28	0.00	2026-11-30 16:03:03	2026-11-30 16:03:03
4424	2067	81	Ventas de mercadería	0.00	1018.28	2026-11-30 16:03:03	2026-11-30 16:03:03
4473	2092	55	pan de caja y pastelitos	53.37	0.00	2026-11-30 16:03:13	2026-11-30 16:03:13
4474	2092	4	Pago de contado	0.00	53.37	2026-11-30 16:03:13	2026-11-30 16:03:13
5303	2485	4	Efectivo de los cortes	720.85	0.00	2026-11-30 16:25:09	2026-11-30 16:25:09
5304	2485	81	Ventas de mercadería	0.00	720.85	2026-11-30 16:25:09	2026-11-30 16:25:09
5361	2513	55	tomate, cebolla, chile verde y plátano	119.50	0.00	2026-11-30 16:25:25	2026-11-30 16:25:25
5362	2513	4	Pago de contado	0.00	119.50	2026-11-30 16:25:25	2026-11-30 16:25:25
5417	2541	4	Efectivo de los cortes	731.09	0.00	2026-11-30 16:25:43	2026-11-30 16:25:43
5418	2541	81	Ventas de mercadería	0.00	731.09	2026-11-30 16:25:43	2026-11-30 16:25:43
5477	2569	55	dulces, galletas y confitería	92.97	0.00	2026-11-30 16:26:00	2026-11-30 16:26:00
5478	2569	4	Pago de contado	0.00	92.97	2026-11-30 16:26:00	2026-11-30 16:26:00
5535	2597	4	Reintegro	43.65	0.00	2026-11-30 16:26:13	2026-11-30 16:26:13
5536	2597	83	Pan vencido (10 % de lo comprado)	0.00	43.65	2026-11-30 16:26:13	2026-11-30 16:26:13
5594	2625	55	tomate, cebolla, chile verde y plátano	96.65	0.00	2026-11-30 16:26:28	2026-11-30 16:26:28
5595	2625	4	Pago de contado	0.00	96.65	2026-11-30 16:26:28	2026-11-30 16:26:28
5653	2653	55	detergente, lejía y jabón de lavar	193.11	0.00	2026-11-30 16:26:41	2026-11-30 16:26:41
5654	2653	4	Pago de contado	0.00	193.11	2026-11-30 16:26:41	2026-11-30 16:26:41
5709	2681	55	huevos (cajillas de 30)	184.25	0.00	2026-11-30 16:26:56	2026-11-30 16:26:56
5710	2681	4	Pago de contado	0.00	184.25	2026-11-30 16:26:56	2026-11-30 16:26:56
5769	2709	55	boquitas y galletas	113.72	0.00	2026-11-30 16:27:12	2026-11-30 16:27:12
5770	2709	4	Pago de contado	0.00	113.72	2026-11-30 16:27:12	2026-11-30 16:27:12
5827	2737	55	pasta dental Colgate, detergente Ultraklin y jabón Protex	57.97	0.00	2026-11-30 16:27:28	2026-11-30 16:27:28
5828	2737	4	Pago de contado	0.00	57.97	2026-11-30 16:27:28	2026-11-30 16:27:28
5883	2765	46	Retiro de la propietaria	800.00	0.00	2026-11-30 16:27:44	2026-11-30 16:27:44
5884	2765	4	Salida de efectivo	0.00	800.00	2026-11-30 16:27:44	2026-11-30 16:27:44
3620	1684	4	Efectivo de los cortes	508.08	0.00	2026-11-30 15:58:51	2026-11-30 15:58:51
3621	1684	81	Ventas de mercadería	0.00	508.08	2026-11-30 15:58:51	2026-11-30 15:58:51
4081	1903	56	Flete	18.83	0.00	2026-11-30 16:01:41	2026-11-30 16:01:41
4082	1903	4	Pago de contado	0.00	18.83	2026-11-30 16:01:41	2026-11-30 16:01:41
4139	1931	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	169.26	0.00	2026-11-30 16:01:56	2026-11-30 16:01:56
4140	1931	4	Pago de contado	0.00	169.26	2026-11-30 16:01:56	2026-11-30 16:01:56
3676	1711	55	boquitas y galletas	138.07	0.00	2026-11-30 15:59:03	2026-11-30 15:59:03
3677	1711	4	Pago de contado	0.00	138.07	2026-11-30 15:59:03	2026-11-30 15:59:03
3726	1736	55	huevos (cajillas de 30)	184.82	0.00	2026-11-30 15:59:15	2026-11-30 15:59:15
3727	1736	4	Pago de contado	0.00	184.82	2026-11-30 15:59:15	2026-11-30 15:59:15
3775	1759	4	Efectivo de los cortes	521.63	0.00	2026-11-30 15:59:27	2026-11-30 15:59:27
3776	1759	81	Ventas de mercadería	0.00	521.63	2026-11-30 15:59:27	2026-11-30 15:59:27
3822	1781	4	Efectivo de los cortes	879.57	0.00	2026-11-30 15:59:37	2026-11-30 15:59:37
3823	1781	81	Ventas de mercadería	0.00	879.57	2026-11-30 15:59:37	2026-11-30 15:59:37
3864	1802	55	harina de maíz	190.20	0.00	2026-11-30 15:59:49	2026-11-30 15:59:49
3865	1802	4	Pago de contado	0.00	190.20	2026-11-30 15:59:49	2026-11-30 15:59:49
3907	1822	55	arroz, frijol, sal, azúcar y aceite	515.92	0.00	2026-11-30 15:59:57	2026-11-30 15:59:57
3908	1822	4	Pago de contado	0.00	515.92	2026-11-30 15:59:57	2026-11-30 15:59:57
3948	1841	55	Big Cola, Cifrut y Agua Cielo	92.91	0.00	2026-11-30 16:00:06	2026-11-30 16:00:06
3949	1841	4	Pago de contado	0.00	92.91	2026-11-30 16:00:06	2026-11-30 16:00:06
3986	1860	55	pan dulce y quesadillas	46.07	0.00	2026-11-30 16:00:16	2026-11-30 16:00:16
3987	1860	4	Pago de contado	0.00	46.07	2026-11-30 16:00:16	2026-11-30 16:00:16
4022	1878	55	leche, queso, crema y yogur	343.45	0.00	2026-11-30 16:00:25	2026-11-30 16:00:25
4023	1878	4	Pago de contado	0.00	343.45	2026-11-30 16:00:25	2026-11-30 16:00:25
4054	1892	54	\N	229.81	0.00	2026-11-30 16:00:31	2026-11-30 16:00:31
4055	1892	56	\N	0.00	229.81	2026-11-30 16:00:31	2026-11-30 16:00:31
4195	1959	46	Retiro de la propietaria	800.00	0.00	2026-11-30 16:02:10	2026-11-30 16:02:10
4196	1959	4	Salida de efectivo	0.00	800.00	2026-11-30 16:02:10	2026-11-30 16:02:10
4256	1987	55	pan de caja y pastelitos	59.84	0.00	2026-11-30 16:02:24	2026-11-30 16:02:24
4257	1987	4	Pago de contado	0.00	59.84	2026-11-30 16:02:24	2026-11-30 16:02:24
4313	2015	55	jamón, salchichas y mortadela	213.40	0.00	2026-11-30 16:02:37	2026-11-30 16:02:37
4314	2015	4	Pago de contado	0.00	213.40	2026-11-30 16:02:37	2026-11-30 16:02:37
4370	2042	55	Big Cola, Cifrut y Agua Cielo	108.17	0.00	2026-11-30 16:02:50	2026-11-30 16:02:50
4371	2042	4	Pago de contado	0.00	108.17	2026-11-30 16:02:50	2026-11-30 16:02:50
4425	2068	55	boquitas y galletas	133.86	0.00	2026-11-30 16:03:03	2026-11-30 16:03:03
4426	2068	4	Pago de contado	0.00	133.86	2026-11-30 16:03:03	2026-11-30 16:03:03
4475	2093	55	huevos (cajillas de 30)	183.56	0.00	2026-11-30 16:03:14	2026-11-30 16:03:14
4476	2093	4	Pago de contado	0.00	183.56	2026-11-30 16:03:14	2026-11-30 16:03:14
5305	2486	55	arroz, frijol, sal, azúcar y aceite	415.72	0.00	2026-11-30 16:25:10	2026-11-30 16:25:10
5306	2486	4	Pago de contado	0.00	415.72	2026-11-30 16:25:10	2026-11-30 16:25:10
5363	2514	55	café instantáneo	111.92	0.00	2026-11-30 16:25:25	2026-11-30 16:25:25
5364	2514	4	Pago de contado	0.00	111.92	2026-11-30 16:25:25	2026-11-30 16:25:25
5419	2542	55	leche, queso, crema y yogur	403.10	0.00	2026-11-30 16:25:43	2026-11-30 16:25:43
5420	2542	4	Pago de contado	0.00	403.10	2026-11-30 16:25:43	2026-11-30 16:25:43
5479	2570	67	Consumo de la tienda (10 %)	3.18	0.00	2026-11-30 16:26:00	2026-11-30 16:26:00
5480	2570	46	Consumo de la casa (90 %): retiro de la propietaria	28.66	0.00	2026-11-30 16:26:00	2026-11-30 16:26:00
5481	2570	4	Pago de contado del recibo completo	0.00	31.84	2026-11-30 16:26:00	2026-11-30 16:26:00
5537	2598	4	Efectivo de los cortes	933.02	0.00	2026-11-30 16:26:14	2026-11-30 16:26:14
5538	2598	81	Ventas de mercadería	0.00	933.02	2026-11-30 16:26:14	2026-11-30 16:26:14
5596	2626	56	Flete	16.41	0.00	2026-11-30 16:26:28	2026-11-30 16:26:28
5597	2626	4	Pago de contado	0.00	16.41	2026-11-30 16:26:28	2026-11-30 16:26:28
5655	2654	4	Efectivo de los cortes	748.97	0.00	2026-11-30 16:26:42	2026-11-30 16:26:42
5656	2654	81	Ventas de mercadería	0.00	748.97	2026-11-30 16:26:42	2026-11-30 16:26:42
5711	2682	55	Big Cola, Cifrut y Agua Cielo	109.14	0.00	2026-11-30 16:26:57	2026-11-30 16:26:57
5712	2682	4	Pago de contado	0.00	109.14	2026-11-30 16:26:57	2026-11-30 16:26:57
5771	2710	4	Efectivo de los cortes	823.70	0.00	2026-11-30 16:27:13	2026-11-30 16:27:13
5772	2710	81	Ventas de mercadería	0.00	823.70	2026-11-30 16:27:13	2026-11-30 16:27:13
5829	2738	4	Efectivo de los cortes	1125.98	0.00	2026-11-30 16:27:29	2026-11-30 16:27:29
5830	2738	81	Ventas de mercadería	0.00	1125.98	2026-11-30 16:27:29	2026-11-30 16:27:29
5885	2766	6	Depósito con boleta	1400.00	0.00	2026-11-30 16:27:44	2026-11-30 16:27:44
5886	2766	4	Salida de efectivo	0.00	1400.00	2026-11-30 16:27:44	2026-11-30 16:27:44
4083	1904	55	pan dulce y quesadillas	40.61	0.00	2026-11-30 16:01:42	2026-11-30 16:01:42
4084	1904	4	Pago de contado	0.00	40.61	2026-11-30 16:01:42	2026-11-30 16:01:42
4141	1932	55	pan de caja y pastelitos	67.73	0.00	2026-11-30 16:01:57	2026-11-30 16:01:57
4142	1932	4	Pago de contado	0.00	67.73	2026-11-30 16:01:57	2026-11-30 16:01:57
4197	1960	6	Depósito con boleta	550.00	0.00	2026-11-30 16:02:11	2026-11-30 16:02:11
4198	1960	4	Salida de efectivo	0.00	550.00	2026-11-30 16:02:11	2026-11-30 16:02:11
4258	1988	36	ISSS laboral y patronal	85.84	0.00	2026-11-30 16:02:24	2026-11-30 16:02:24
4259	1988	37	AFP laboral y patronal	130.82	0.00	2026-11-30 16:02:24	2026-11-30 16:02:24
4260	1988	6	Pago en línea	0.00	216.66	2026-11-30 16:02:24	2026-11-30 16:02:24
4315	2016	55	dulces, galletas y confitería	77.92	0.00	2026-11-30 16:02:37	2026-11-30 16:02:37
3622	1685	55	arroz, frijol, sal, azúcar y aceite	286.13	0.00	2026-11-30 15:58:51	2026-11-30 15:58:51
3623	1685	4	Pago de contado	0.00	286.13	2026-11-30 15:58:51	2026-11-30 15:58:51
3678	1712	55	tomate, cebolla, chile verde y plátano	117.08	0.00	2026-11-30 15:59:04	2026-11-30 15:59:04
3679	1712	4	Pago de contado	0.00	117.08	2026-11-30 15:59:04	2026-11-30 15:59:04
4316	2016	4	Pago de contado	0.00	77.92	2026-11-30 16:02:37	2026-11-30 16:02:37
4372	2043	56	Flete	21.67	0.00	2026-11-30 16:02:50	2026-11-30 16:02:50
4373	2043	4	Pago de contado	0.00	21.67	2026-11-30 16:02:50	2026-11-30 16:02:50
4427	2069	55	tomate, cebolla, chile verde y plátano	117.14	0.00	2026-11-30 16:03:04	2026-11-30 16:03:04
4428	2069	4	Pago de contado	0.00	117.14	2026-11-30 16:03:04	2026-11-30 16:03:04
4477	2094	55	Big Cola, Cifrut y Agua Cielo	123.37	0.00	2026-11-30 16:03:14	2026-11-30 16:03:14
4478	2094	4	Pago de contado	0.00	123.37	2026-11-30 16:03:14	2026-11-30 16:03:14
4524	2116	55	leche, queso, crema y yogur	348.00	0.00	2026-11-30 16:03:24	2026-11-30 16:03:24
4525	2116	4	Pago de contado	0.00	348.00	2026-11-30 16:03:24	2026-11-30 16:03:24
4569	2137	4	Efectivo de los cortes	827.36	0.00	2026-11-30 16:03:35	2026-11-30 16:03:35
4570	2137	81	Ventas de mercadería	0.00	827.36	2026-11-30 16:03:35	2026-11-30 16:03:35
4608	2156	4	Pago de contado	0.00	187.59	2026-11-30 16:03:43	2026-11-30 16:03:43
4639	2172	76	Cargo del banco	2.50	0.00	2026-11-30 16:03:52	2026-11-30 16:03:52
4640	2172	6	Débito en cuenta	0.00	2.50	2026-11-30 16:03:52	2026-11-30 16:03:52
4085	1905	4	Efectivo de los cortes	576.34	0.00	2026-11-30 16:01:42	2026-11-30 16:01:42
4086	1905	81	Ventas de mercadería	0.00	576.34	2026-11-30 16:01:42	2026-11-30 16:01:42
4143	1933	55	arroz, frijol, sal, azúcar y aceite	470.86	0.00	2026-11-30 16:01:57	2026-11-30 16:01:57
4144	1933	4	Pago de contado	0.00	470.86	2026-11-30 16:01:57	2026-11-30 16:01:57
3624	1686	55	Big Cola, Cifrut y Agua Cielo	92.57	0.00	2026-11-30 15:58:52	2026-11-30 15:58:52
3625	1686	4	Pago de contado	0.00	92.57	2026-11-30 15:58:52	2026-11-30 15:58:52
4199	1961	76	Cargo del banco	2.50	0.00	2026-11-30 16:02:11	2026-11-30 16:02:11
4200	1961	6	Débito en cuenta	0.00	2.50	2026-11-30 16:02:11	2026-11-30 16:02:11
4261	1989	55	Big Cola, Cifrut y Agua Cielo	103.28	0.00	2026-11-30 16:02:26	2026-11-30 16:02:26
4262	1989	4	Pago de contado	0.00	103.28	2026-11-30 16:02:26	2026-11-30 16:02:26
4317	2017	55	harina de maíz	188.73	0.00	2026-11-30 16:02:38	2026-11-30 16:02:38
4318	2017	4	Pago de contado	0.00	188.73	2026-11-30 16:02:38	2026-11-30 16:02:38
4374	2044	55	pan dulce y quesadillas	48.21	0.00	2026-11-30 16:02:51	2026-11-30 16:02:51
4375	2044	4	Pago de contado	0.00	48.21	2026-11-30 16:02:51	2026-11-30 16:02:51
4429	2070	55	café instantáneo	106.67	0.00	2026-11-30 16:03:05	2026-11-30 16:03:05
4430	2070	4	Pago de contado	0.00	106.67	2026-11-30 16:03:05	2026-11-30 16:03:05
4479	2095	55	pan dulce y quesadillas	53.74	0.00	2026-11-30 16:03:15	2026-11-30 16:03:15
4480	2095	4	Pago de contado	0.00	53.74	2026-11-30 16:03:15	2026-11-30 16:03:15
4526	2117	55	huevos (cajillas de 30)	162.78	0.00	2026-11-30 16:03:25	2026-11-30 16:03:25
4527	2117	4	Pago de contado	0.00	162.78	2026-11-30 16:03:25	2026-11-30 16:03:25
4571	2138	55	boquitas y galletas	135.26	0.00	2026-11-30 16:03:36	2026-11-30 16:03:36
4572	2138	4	Pago de contado	0.00	135.26	2026-11-30 16:03:36	2026-11-30 16:03:36
4609	2157	55	dulces, galletas y confitería	67.43	0.00	2026-11-30 16:03:44	2026-11-30 16:03:44
4610	2157	4	Pago de contado	0.00	67.43	2026-11-30 16:03:44	2026-11-30 16:03:44
4641	2173	59	2 sueldos de $408.80	817.60	0.00	2026-11-30 16:03:53	2026-11-30 16:03:53
4642	2173	36	ISSS laboral 3 %	0.00	24.52	2026-11-30 16:03:53	2026-11-30 16:03:53
3680	1713	55	café instantáneo	121.17	0.00	2026-11-30 15:59:04	2026-11-30 15:59:04
3681	1713	4	Pago de contado	0.00	121.17	2026-11-30 15:59:04	2026-11-30 15:59:04
4643	2173	37	AFP laboral 7.25 %	0.00	59.28	2026-11-30 16:03:53	2026-11-30 16:03:53
4644	2173	41	Sueldos netos por pagar	0.00	733.80	2026-11-30 16:03:53	2026-11-30 16:03:53
5307	2487	55	Big Cola, Cifrut y Agua Cielo	94.68	0.00	2026-11-30 16:25:10	2026-11-30 16:25:10
5308	2487	4	Pago de contado	0.00	94.68	2026-11-30 16:25:10	2026-11-30 16:25:10
5365	2515	56	Flete	20.15	0.00	2026-11-30 16:25:26	2026-11-30 16:25:26
5366	2515	4	Pago de contado	0.00	20.15	2026-11-30 16:25:26	2026-11-30 16:25:26
3728	1737	55	Big Cola, Cifrut y Agua Cielo	119.52	0.00	2026-11-30 15:59:16	2026-11-30 15:59:16
3729	1737	4	Pago de contado	0.00	119.52	2026-11-30 15:59:16	2026-11-30 15:59:16
5421	2543	55	boquitas	69.80	0.00	2026-11-30 16:25:44	2026-11-30 16:25:44
5422	2543	4	Pago de contado	0.00	69.80	2026-11-30 16:25:44	2026-11-30 16:25:44
5482	2571	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	143.83	0.00	2026-11-30 16:26:01	2026-11-30 16:26:01
5483	2571	4	Pago de contado	0.00	143.83	2026-11-30 16:26:01	2026-11-30 16:26:01
5539	2599	55	boquitas	63.18	0.00	2026-11-30 16:26:14	2026-11-30 16:26:14
5540	2599	4	Pago de contado	0.00	63.18	2026-11-30 16:26:14	2026-11-30 16:26:14
5598	2627	4	Efectivo de los cortes	470.47	0.00	2026-11-30 16:26:28	2026-11-30 16:26:28
5599	2627	81	Ventas de mercadería	0.00	470.47	2026-11-30 16:26:28	2026-11-30 16:26:28
5657	2655	55	boquitas y galletas	105.30	0.00	2026-11-30 16:26:42	2026-11-30 16:26:42
5658	2655	4	Pago de contado	0.00	105.30	2026-11-30 16:26:42	2026-11-30 16:26:42
3777	1760	55	leche, queso, crema y yogur	395.29	0.00	2026-11-30 15:59:28	2026-11-30 15:59:28
5713	2683	55	pan dulce y quesadillas	41.72	0.00	2026-11-30 16:26:57	2026-11-30 16:26:57
5714	2683	4	Pago de contado	0.00	41.72	2026-11-30 16:26:57	2026-11-30 16:26:57
5773	2711	55	harina de maíz	163.31	0.00	2026-11-30 16:27:13	2026-11-30 16:27:13
5774	2711	4	Pago de contado	0.00	163.31	2026-11-30 16:27:13	2026-11-30 16:27:13
5831	2739	55	huevos (cajillas de 30)	186.00	0.00	2026-11-30 16:27:29	2026-11-30 16:27:29
5832	2739	4	Pago de contado	0.00	186.00	2026-11-30 16:27:29	2026-11-30 16:27:29
5887	2767	76	Cargo del banco	2.50	0.00	2026-11-30 16:27:44	2026-11-30 16:27:44
5888	2767	6	Débito en cuenta	0.00	2.50	2026-11-30 16:27:45	2026-11-30 16:27:45
4087	1906	55	leche, queso, crema y yogur	321.43	0.00	2026-11-30 16:01:43	2026-11-30 16:01:43
4088	1906	4	Pago de contado	0.00	321.43	2026-11-30 16:01:43	2026-11-30 16:01:43
4145	1934	56	Flete	15.08	0.00	2026-11-30 16:01:58	2026-11-30 16:01:58
4146	1934	4	Pago de contado	0.00	15.08	2026-11-30 16:01:58	2026-11-30 16:01:58
4201	1962	59	2 sueldos de $408.80	817.60	0.00	2026-11-30 16:02:12	2026-11-30 16:02:12
4202	1962	36	ISSS laboral 3 %	0.00	24.52	2026-11-30 16:02:12	2026-11-30 16:02:12
3626	1687	56	Flete	17.69	0.00	2026-11-30 15:58:52	2026-11-30 15:58:52
3627	1687	4	Pago de contado	0.00	17.69	2026-11-30 15:58:52	2026-11-30 15:58:52
4203	1962	37	AFP laboral 7.25 %	0.00	59.28	2026-11-30 16:02:12	2026-11-30 16:02:12
4204	1962	41	Sueldos netos por pagar	0.00	733.80	2026-11-30 16:02:12	2026-11-30 16:02:12
4263	1990	4	Efectivo de los cortes	1213.90	0.00	2026-11-30 16:02:26	2026-11-30 16:02:26
4264	1990	81	Ventas de mercadería	0.00	1213.90	2026-11-30 16:02:26	2026-11-30 16:02:26
4319	2018	55	champú, jabón de baño y pasta dental	153.26	0.00	2026-11-30 16:02:38	2026-11-30 16:02:38
4320	2018	4	Pago de contado	0.00	153.26	2026-11-30 16:02:38	2026-11-30 16:02:38
4376	2045	4	Efectivo de los cortes	486.44	0.00	2026-11-30 16:02:51	2026-11-30 16:02:51
4377	2045	81	Ventas de mercadería	0.00	486.44	2026-11-30 16:02:51	2026-11-30 16:02:51
4431	2071	56	Flete	19.83	0.00	2026-11-30 16:03:05	2026-11-30 16:03:05
4432	2071	4	Pago de contado	0.00	19.83	2026-11-30 16:03:05	2026-11-30 16:03:05
4481	2096	4	Efectivo de los cortes	1007.84	0.00	2026-11-30 16:03:15	2026-11-30 16:03:15
4482	2096	81	Ventas de mercadería	0.00	1007.84	2026-11-30 16:03:15	2026-11-30 16:03:15
4528	2118	55	boquitas	55.15	0.00	2026-11-30 16:03:25	2026-11-30 16:03:25
4529	2118	4	Pago de contado	0.00	55.15	2026-11-30 16:03:25	2026-11-30 16:03:25
4573	2139	55	tomate, cebolla, chile verde y plátano	115.46	0.00	2026-11-30 16:03:36	2026-11-30 16:03:36
4574	2139	4	Pago de contado	0.00	115.46	2026-11-30 16:03:36	2026-11-30 16:03:36
4611	2158	55	harina de maíz	183.56	0.00	2026-11-30 16:03:44	2026-11-30 16:03:44
4612	2158	4	Pago de contado	0.00	183.56	2026-11-30 16:03:44	2026-11-30 16:03:44
4645	2174	65	Cuota patronal	132.86	0.00	2026-11-30 16:03:53	2026-11-30 16:03:53
4646	2174	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-30 16:03:53	2026-11-30 16:03:53
4647	2174	37	AFP patronal 8.75 %	0.00	71.54	2026-11-30 16:03:53	2026-11-30 16:03:53
5309	2488	56	Flete	18.25	0.00	2026-11-30 16:25:11	2026-11-30 16:25:11
5310	2488	4	Pago de contado	0.00	18.25	2026-11-30 16:25:11	2026-11-30 16:25:11
5367	2516	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	146.90	0.00	2026-11-30 16:25:27	2026-11-30 16:25:27
5368	2516	4	Pago de contado	0.00	146.90	2026-11-30 16:25:27	2026-11-30 16:25:27
5423	2544	55	boquitas y galletas	123.88	0.00	2026-11-30 16:25:44	2026-11-30 16:25:44
5424	2544	4	Pago de contado	0.00	123.88	2026-11-30 16:25:44	2026-11-30 16:25:44
5484	2572	55	jamón, salchichas y mortadela	194.89	0.00	2026-11-30 16:26:01	2026-11-30 16:26:01
5485	2572	4	Pago de contado	0.00	194.89	2026-11-30 16:26:01	2026-11-30 16:26:01
5541	2600	70	Bolsas y papelería (parte de la tienda)	42.98	0.00	2026-11-30 16:26:15	2026-11-30 16:26:15
5542	2600	5	Pago con caja chica	0.00	42.98	2026-11-30 16:26:15	2026-11-30 16:26:15
5600	2628	55	arroz, frijol, sal, azúcar y aceite	580.88	0.00	2026-11-30 16:26:29	2026-11-30 16:26:29
5601	2628	4	Pago de contado	0.00	580.88	2026-11-30 16:26:29	2026-11-30 16:26:29
5659	2656	55	tomate, cebolla, chile verde y plátano	97.46	0.00	2026-11-30 16:26:43	2026-11-30 16:26:43
5660	2656	4	Pago de contado	0.00	97.46	2026-11-30 16:26:43	2026-11-30 16:26:43
5715	2684	4	Efectivo de los cortes	699.65	0.00	2026-11-30 16:26:58	2026-11-30 16:26:58
5716	2684	81	Ventas de mercadería	0.00	699.65	2026-11-30 16:26:58	2026-11-30 16:26:58
5775	2712	55	dulces, galletas y confitería	94.24	0.00	2026-11-30 16:27:13	2026-11-30 16:27:13
5776	2712	4	Pago de contado	0.00	94.24	2026-11-30 16:27:13	2026-11-30 16:27:13
5833	2740	55	Big Cola 625 ml y 360 ml	15.30	0.00	2026-11-30 16:27:30	2026-11-30 16:27:30
5834	2740	4	Pago de contado	0.00	15.30	2026-11-30 16:27:30	2026-11-30 16:27:30
5889	2768	59	2 sueldos de $408.80	817.60	0.00	2026-11-30 16:27:45	2026-11-30 16:27:45
3682	1714	56	Flete	20.00	0.00	2026-11-30 15:59:04	2026-11-30 15:59:04
3683	1714	4	Pago de contado	0.00	20.00	2026-11-30 15:59:04	2026-11-30 15:59:04
3730	1738	55	pan dulce y quesadillas	40.30	0.00	2026-11-30 15:59:16	2026-11-30 15:59:16
3731	1738	4	Pago de contado	0.00	40.30	2026-11-30 15:59:16	2026-11-30 15:59:16
5890	2768	36	ISSS laboral 3 %	0.00	24.52	2026-11-30 16:27:45	2026-11-30 16:27:45
5891	2768	37	AFP laboral 7.25 %	0.00	59.28	2026-11-30 16:27:45	2026-11-30 16:27:45
5892	2768	41	Sueldos netos por pagar	0.00	733.80	2026-11-30 16:27:45	2026-11-30 16:27:45
3778	1760	4	Pago de contado	0.00	395.29	2026-11-30 15:59:28	2026-11-30 15:59:28
3824	1782	55	boquitas y galletas	104.04	0.00	2026-11-30 15:59:38	2026-11-30 15:59:38
4089	1907	55	huevos (cajillas de 30)	155.36	0.00	2026-11-30 16:01:43	2026-11-30 16:01:43
4090	1907	4	Pago de contado	0.00	155.36	2026-11-30 16:01:43	2026-11-30 16:01:43
4147	1935	4	Efectivo de los cortes	1231.56	0.00	2026-11-30 16:01:59	2026-11-30 16:01:59
4148	1935	81	Ventas de mercadería	0.00	1231.56	2026-11-30 16:01:59	2026-11-30 16:01:59
4205	1963	65	Cuota patronal	132.86	0.00	2026-11-30 16:02:12	2026-11-30 16:02:12
4206	1963	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-30 16:02:12	2026-11-30 16:02:12
4207	1963	37	AFP patronal 8.75 %	0.00	71.54	2026-11-30 16:02:12	2026-11-30 16:02:12
4265	1991	55	pan dulce y quesadillas	44.96	0.00	2026-11-30 16:02:27	2026-11-30 16:02:27
4266	1991	4	Pago de contado	0.00	44.96	2026-11-30 16:02:27	2026-11-30 16:02:27
4321	2019	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	169.88	0.00	2026-11-30 16:02:39	2026-11-30 16:02:39
4322	2019	4	Pago de contado	0.00	169.88	2026-11-30 16:02:39	2026-11-30 16:02:39
4378	2046	55	leche, queso, crema y yogur	371.32	0.00	2026-11-30 16:02:52	2026-11-30 16:02:52
4379	2046	4	Pago de contado	0.00	371.32	2026-11-30 16:02:52	2026-11-30 16:02:52
4433	2072	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	235.59	0.00	2026-11-30 16:03:06	2026-11-30 16:03:06
4434	2072	4	Pago de contado	0.00	235.59	2026-11-30 16:03:06	2026-11-30 16:03:06
4483	2097	55	leche, queso, crema y yogur	337.53	0.00	2026-11-30 16:03:15	2026-11-30 16:03:15
4484	2097	4	Pago de contado	0.00	337.53	2026-11-30 16:03:15	2026-11-30 16:03:15
4530	2119	66	Consumo de la tienda del mes anterior (60 %)	144.87	0.00	2026-11-30 16:03:26	2026-11-30 16:03:26
4531	2119	46	Consumo de la casa (40 %): retiro de la propietaria	96.58	0.00	2026-11-30 16:03:26	2026-11-30 16:03:26
4532	2119	4	Pago de contado del recibo completo	0.00	241.45	2026-11-30 16:03:26	2026-11-30 16:03:26
4575	2140	55	café instantáneo	121.50	0.00	2026-11-30 16:03:37	2026-11-30 16:03:37
4576	2140	4	Pago de contado	0.00	121.50	2026-11-30 16:03:37	2026-11-30 16:03:37
4613	2159	55	champú, jabón de baño y pasta dental	161.16	0.00	2026-11-30 16:03:45	2026-11-30 16:03:45
4614	2159	4	Pago de contado	0.00	161.16	2026-11-30 16:03:45	2026-11-30 16:03:45
4648	2175	41	Sueldos pagados	733.80	0.00	2026-11-30 16:03:54	2026-11-30 16:03:54
4649	2175	6	Pago por transferencia	0.00	733.80	2026-11-30 16:03:54	2026-11-30 16:03:54
5311	2489	55	pan dulce y quesadillas	40.43	0.00	2026-11-30 16:25:11	2026-11-30 16:25:11
5312	2489	4	Pago de contado	0.00	40.43	2026-11-30 16:25:11	2026-11-30 16:25:11
5369	2517	55	pan de caja y pastelitos	65.76	0.00	2026-11-30 16:25:27	2026-11-30 16:25:27
5370	2517	4	Pago de contado	0.00	65.76	2026-11-30 16:25:27	2026-11-30 16:25:27
5425	2545	4	Efectivo de los cortes	1135.35	0.00	2026-11-30 16:25:45	2026-11-30 16:25:45
5426	2545	81	Ventas de mercadería	0.00	1135.35	2026-11-30 16:25:45	2026-11-30 16:25:45
5486	2573	70	Bolsas y limpieza (parte de la tienda)	43.29	0.00	2026-11-30 16:26:02	2026-11-30 16:26:02
5487	2573	5	Pago con caja chica	0.00	43.29	2026-11-30 16:26:02	2026-11-30 16:26:02
5543	2601	55	boquitas y galletas	111.80	0.00	2026-11-30 16:26:15	2026-11-30 16:26:15
5544	2601	4	Pago de contado	0.00	111.80	2026-11-30 16:26:15	2026-11-30 16:26:15
5602	2629	55	Big Cola, Cifrut y Agua Cielo	103.76	0.00	2026-11-30 16:26:29	2026-11-30 16:26:29
5603	2629	4	Pago de contado	0.00	103.76	2026-11-30 16:26:29	2026-11-30 16:26:29
5661	2657	55	café instantáneo	98.20	0.00	2026-11-30 16:26:43	2026-11-30 16:26:43
5662	2657	4	Pago de contado	0.00	98.20	2026-11-30 16:26:43	2026-11-30 16:26:43
5717	2685	55	leche, queso, crema y yogur	381.53	0.00	2026-11-30 16:26:58	2026-11-30 16:26:58
5718	2685	4	Pago de contado	0.00	381.53	2026-11-30 16:26:58	2026-11-30 16:26:58
5777	2713	67	Consumo de la tienda (10 %)	2.95	0.00	2026-11-30 16:27:14	2026-11-30 16:27:14
5778	2713	46	Consumo de la casa (90 %): retiro de la propietaria	26.50	0.00	2026-11-30 16:27:14	2026-11-30 16:27:14
5779	2713	4	Pago de contado del recibo completo	0.00	29.45	2026-11-30 16:27:14	2026-11-30 16:27:14
5835	2741	55	pan dulce y galletas (pre-pedido N.º 18297)	22.40	0.00	2026-11-30 16:27:30	2026-11-30 16:27:30
5836	2741	4	Pago de contado	0.00	22.40	2026-11-30 16:27:30	2026-11-30 16:27:30
5893	2769	65	Cuota patronal	132.86	0.00	2026-11-30 16:27:46	2026-11-30 16:27:46
5894	2769	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-30 16:27:46	2026-11-30 16:27:46
5895	2769	37	AFP patronal 8.75 %	0.00	71.54	2026-11-30 16:27:46	2026-11-30 16:27:46
4091	1908	55	boquitas	56.38	0.00	2026-11-30 16:01:44	2026-11-30 16:01:44
4092	1908	4	Pago de contado	0.00	56.38	2026-11-30 16:01:44	2026-11-30 16:01:44
4149	1936	55	Big Cola, Cifrut y Agua Cielo	112.44	0.00	2026-11-30 16:01:59	2026-11-30 16:01:59
4150	1936	4	Pago de contado	0.00	112.44	2026-11-30 16:01:59	2026-11-30 16:01:59
4208	1964	41	Sueldos pagados	733.80	0.00	2026-11-30 16:02:13	2026-11-30 16:02:13
4209	1964	6	Pago por transferencia	0.00	733.80	2026-11-30 16:02:13	2026-11-30 16:02:13
4267	1992	55	huevos (cajillas de 30)	163.04	0.00	2026-11-30 16:02:27	2026-11-30 16:02:27
4268	1992	4	Pago de contado	0.00	163.04	2026-11-30 16:02:27	2026-11-30 16:02:27
4323	2020	4	Efectivo de los cortes	1233.01	0.00	2026-11-30 16:02:39	2026-11-30 16:02:39
4324	2020	81	Ventas de mercadería	0.00	1233.01	2026-11-30 16:02:39	2026-11-30 16:02:39
4380	2047	55	huevos (cajillas de 30)	183.22	0.00	2026-11-30 16:02:52	2026-11-30 16:02:52
4381	2047	4	Pago de contado	0.00	183.22	2026-11-30 16:02:52	2026-11-30 16:02:52
4435	2073	55	pan de caja y pastelitos	52.55	0.00	2026-11-30 16:03:06	2026-11-30 16:03:06
4436	2073	4	Pago de contado	0.00	52.55	2026-11-30 16:03:06	2026-11-30 16:03:06
4485	2098	55	boquitas	55.53	0.00	2026-11-30 16:03:16	2026-11-30 16:03:16
4486	2098	4	Pago de contado	0.00	55.53	2026-11-30 16:03:16	2026-11-30 16:03:16
3628	1688	55	pan dulce y quesadillas	54.20	0.00	2026-11-30 15:58:53	2026-11-30 15:58:53
3629	1688	4	Pago de contado	0.00	54.20	2026-11-30 15:58:53	2026-11-30 15:58:53
4533	2120	55	boquitas y galletas	118.75	0.00	2026-11-30 16:03:26	2026-11-30 16:03:26
4534	2120	4	Pago de contado	0.00	118.75	2026-11-30 16:03:26	2026-11-30 16:03:26
4577	2141	56	Flete	18.55	0.00	2026-11-30 16:03:37	2026-11-30 16:03:37
4578	2141	4	Pago de contado	0.00	18.55	2026-11-30 16:03:37	2026-11-30 16:03:37
4615	2160	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	225.82	0.00	2026-11-30 16:03:45	2026-11-30 16:03:45
4616	2160	4	Pago de contado	0.00	225.82	2026-11-30 16:03:45	2026-11-30 16:03:45
4650	2176	36	ISSS laboral y patronal	85.84	0.00	2026-11-30 16:03:54	2026-11-30 16:03:54
4651	2176	37	AFP laboral y patronal	130.82	0.00	2026-11-30 16:03:54	2026-11-30 16:03:54
4652	2176	6	Pago en línea	0.00	216.66	2026-11-30 16:03:54	2026-11-30 16:03:54
5313	2490	4	Efectivo de los cortes	504.97	0.00	2026-11-30 16:25:12	2026-11-30 16:25:12
5314	2490	81	Ventas de mercadería	0.00	504.97	2026-11-30 16:25:12	2026-11-30 16:25:12
5371	2518	55	arroz, frijol, sal, azúcar y aceite	542.15	0.00	2026-11-30 16:25:28	2026-11-30 16:25:28
5372	2518	4	Pago de contado	0.00	542.15	2026-11-30 16:25:28	2026-11-30 16:25:28
5427	2546	46	Retiro de la propietaria	800.00	0.00	2026-11-30 16:25:46	2026-11-30 16:25:46
5428	2546	4	Salida de efectivo	0.00	800.00	2026-11-30 16:25:46	2026-11-30 16:25:46
5488	2574	55	pan de caja y pastelitos	62.30	0.00	2026-11-30 16:26:02	2026-11-30 16:26:02
5489	2574	4	Pago de contado	0.00	62.30	2026-11-30 16:26:02	2026-11-30 16:26:02
5545	2602	55	jamón, salchichas y mortadela	202.12	0.00	2026-11-30 16:26:16	2026-11-30 16:26:16
5546	2602	4	Pago de contado	0.00	202.12	2026-11-30 16:26:16	2026-11-30 16:26:16
5604	2630	56	Flete	20.83	0.00	2026-11-30 16:26:30	2026-11-30 16:26:30
5605	2630	4	Pago de contado	0.00	20.83	2026-11-30 16:26:30	2026-11-30 16:26:30
5663	2658	56	Flete	19.54	0.00	2026-11-30 16:26:44	2026-11-30 16:26:44
5664	2658	4	Pago de contado	0.00	19.54	2026-11-30 16:26:44	2026-11-30 16:26:44
5719	2686	55	boquitas	51.34	0.00	2026-11-30 16:26:59	2026-11-30 16:26:59
5720	2686	4	Pago de contado	0.00	51.34	2026-11-30 16:26:59	2026-11-30 16:26:59
5780	2714	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	125.26	0.00	2026-11-30 16:27:15	2026-11-30 16:27:15
5781	2714	4	Pago de contado	0.00	125.26	2026-11-30 16:27:15	2026-11-30 16:27:15
5837	2742	55	leche, queso, crema y yogur	377.71	0.00	2026-11-30 16:27:31	2026-11-30 16:27:31
5838	2742	4	Pago de contado	0.00	377.71	2026-11-30 16:27:31	2026-11-30 16:27:31
5896	2770	41	Sueldos pagados	733.80	0.00	2026-11-30 16:27:46	2026-11-30 16:27:46
5897	2770	6	Pago por transferencia	0.00	733.80	2026-11-30 16:27:46	2026-11-30 16:27:46
3684	1715	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	153.73	0.00	2026-11-30 15:59:05	2026-11-30 15:59:05
4093	1909	41	Cancela la parte de la tienda registrada al cierre (60 %)	149.01	0.00	2026-11-30 16:01:45	2026-11-30 16:01:45
4094	1909	46	Consumo de la casa (40 %): retiro de la propietaria	99.34	0.00	2026-11-30 16:01:45	2026-11-30 16:01:45
4095	1909	4	Pago de contado del recibo completo	0.00	248.35	2026-11-30 16:01:45	2026-11-30 16:01:45
4151	1937	55	huevos (cajillas de 30)	177.31	0.00	2026-11-30 16:02:00	2026-11-30 16:02:00
4152	1937	4	Pago de contado	0.00	177.31	2026-11-30 16:02:00	2026-11-30 16:02:00
4210	1965	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	241.30	0.00	2026-11-30 16:02:13	2026-11-30 16:02:13
4211	1965	4	Pago de contado	0.00	241.30	2026-11-30 16:02:13	2026-11-30 16:02:13
4269	1993	55	leche, queso, crema y yogur	392.87	0.00	2026-11-30 16:02:28	2026-11-30 16:02:28
4270	1993	4	Pago de contado	0.00	392.87	2026-11-30 16:02:28	2026-11-30 16:02:28
4325	2021	55	pan de caja y pastelitos	54.95	0.00	2026-11-30 16:02:40	2026-11-30 16:02:40
4326	2021	4	Pago de contado	0.00	54.95	2026-11-30 16:02:40	2026-11-30 16:02:40
4382	2048	55	boquitas	69.32	0.00	2026-11-30 16:02:53	2026-11-30 16:02:53
3630	1689	4	Efectivo de los cortes	730.69	0.00	2026-11-30 15:58:53	2026-11-30 15:58:53
3631	1689	81	Ventas de mercadería	0.00	730.69	2026-11-30 15:58:53	2026-11-30 15:58:53
4383	2048	4	Pago de contado	0.00	69.32	2026-11-30 16:02:53	2026-11-30 16:02:53
4437	2074	55	arroz, frijol, sal, azúcar y aceite	334.12	0.00	2026-11-30 16:03:07	2026-11-30 16:03:07
4438	2074	4	Pago de contado	0.00	334.12	2026-11-30 16:03:07	2026-11-30 16:03:07
4487	2099	4	Efectivo de los cortes	597.14	0.00	2026-11-30 16:03:16	2026-11-30 16:03:16
4488	2099	81	Ventas de mercadería	0.00	597.14	2026-11-30 16:03:16	2026-11-30 16:03:16
4535	2121	4	Efectivo de los cortes	870.57	0.00	2026-11-30 16:03:27	2026-11-30 16:03:27
4536	2121	81	Ventas de mercadería	0.00	870.57	2026-11-30 16:03:27	2026-11-30 16:03:27
4579	2142	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	144.59	0.00	2026-11-30 16:03:37	2026-11-30 16:03:37
3685	1715	4	Pago de contado	0.00	153.73	2026-11-30 15:59:05	2026-11-30 15:59:05
3732	1739	4	Efectivo de los cortes	757.02	0.00	2026-11-30 15:59:17	2026-11-30 15:59:17
4580	2142	4	Pago de contado	0.00	144.59	2026-11-30 16:03:37	2026-11-30 16:03:37
4617	2161	4	Efectivo de los cortes	1145.24	0.00	2026-11-30 16:03:46	2026-11-30 16:03:46
4618	2161	81	Ventas de mercadería	0.00	1145.24	2026-11-30 16:03:46	2026-11-30 16:03:46
4653	2177	61	4 meses de $2.67	10.67	0.00	2026-11-30 16:03:54	2026-11-30 16:03:54
4654	2177	26	Depreciación del periodo	0.00	10.67	2026-11-30 16:03:54	2026-11-30 16:03:54
5315	2491	55	leche, queso, crema y yogur	362.58	0.00	2026-11-30 16:25:13	2026-11-30 16:25:13
5316	2491	4	Pago de contado	0.00	362.58	2026-11-30 16:25:13	2026-11-30 16:25:13
5373	2519	56	Flete	21.20	0.00	2026-11-30 16:25:29	2026-11-30 16:25:29
5374	2519	4	Pago de contado	0.00	21.20	2026-11-30 16:25:29	2026-11-30 16:25:29
5429	2547	6	Depósito con boleta	800.00	0.00	2026-11-30 16:25:46	2026-11-30 16:25:46
5430	2547	4	Salida de efectivo	0.00	800.00	2026-11-30 16:25:46	2026-11-30 16:25:46
5490	2575	36	ISSS laboral y patronal	85.84	0.00	2026-11-30 16:26:02	2026-11-30 16:26:02
5491	2575	37	AFP laboral y patronal	130.82	0.00	2026-11-30 16:26:03	2026-11-30 16:26:03
5492	2575	6	Pago en línea	0.00	216.66	2026-11-30 16:26:03	2026-11-30 16:26:03
5547	2603	55	dulces, galletas y confitería	81.97	0.00	2026-11-30 16:26:16	2026-11-30 16:26:16
5548	2603	4	Pago de contado	0.00	81.97	2026-11-30 16:26:16	2026-11-30 16:26:16
5606	2631	55	pan dulce y quesadillas	42.84	0.00	2026-11-30 16:26:30	2026-11-30 16:26:30
5607	2631	4	Pago de contado	0.00	42.84	2026-11-30 16:26:30	2026-11-30 16:26:30
5665	2659	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	153.77	0.00	2026-11-30 16:26:45	2026-11-30 16:26:45
5666	2659	4	Pago de contado	0.00	153.77	2026-11-30 16:26:45	2026-11-30 16:26:45
5721	2687	55	boquitas y galletas	109.63	0.00	2026-11-30 16:26:59	2026-11-30 16:26:59
5722	2687	4	Pago de contado	0.00	109.63	2026-11-30 16:26:59	2026-11-30 16:26:59
5782	2715	55	jamón, salchichas y mortadela	162.62	0.00	2026-11-30 16:27:15	2026-11-30 16:27:15
5783	2715	4	Pago de contado	0.00	162.62	2026-11-30 16:27:15	2026-11-30 16:27:15
5839	2743	4	Reintegro	39.58	0.00	2026-11-30 16:27:31	2026-11-30 16:27:31
5840	2743	83	Pan vencido (10 % de lo comprado)	0.00	39.58	2026-11-30 16:27:31	2026-11-30 16:27:31
3733	1739	81	Ventas de mercadería	0.00	757.02	2026-11-30 15:59:17	2026-11-30 15:59:17
3779	1761	55	huevos (cajillas de 30)	170.80	0.00	2026-11-30 15:59:28	2026-11-30 15:59:28
5898	2771	36	ISSS laboral y patronal	85.84	0.00	2026-11-30 16:27:47	2026-11-30 16:27:47
5899	2771	37	AFP laboral y patronal	130.82	0.00	2026-11-30 16:27:47	2026-11-30 16:27:47
5900	2771	6	Pago en línea	0.00	216.66	2026-11-30 16:27:47	2026-11-30 16:27:47
3780	1761	4	Pago de contado	0.00	170.80	2026-11-30 15:59:28	2026-11-30 15:59:28
3825	1782	4	Pago de contado	0.00	104.04	2026-11-30 15:59:38	2026-11-30 15:59:38
3866	1803	55	champú, jabón de baño y pasta dental	156.28	0.00	2026-11-30 15:59:49	2026-11-30 15:59:49
4096	1910	55	boquitas y galletas	127.53	0.00	2026-11-30 16:01:45	2026-11-30 16:01:45
4097	1910	4	Pago de contado	0.00	127.53	2026-11-30 16:01:45	2026-11-30 16:01:45
4153	1938	55	pan dulce y quesadillas	45.69	0.00	2026-11-30 16:02:00	2026-11-30 16:02:00
4154	1938	4	Pago de contado	0.00	45.69	2026-11-30 16:02:00	2026-11-30 16:02:00
4212	1966	55	pan de caja y pastelitos	62.12	0.00	2026-11-30 16:02:14	2026-11-30 16:02:14
4213	1966	4	Pago de contado	0.00	62.12	2026-11-30 16:02:14	2026-11-30 16:02:14
4271	1994	55	boquitas	63.65	0.00	2026-11-30 16:02:28	2026-11-30 16:02:28
4272	1994	4	Pago de contado	0.00	63.65	2026-11-30 16:02:28	2026-11-30 16:02:28
3632	1690	55	leche, queso, crema y yogur	325.93	0.00	2026-11-30 15:58:53	2026-11-30 15:58:53
3633	1690	4	Pago de contado	0.00	325.93	2026-11-30 15:58:53	2026-11-30 15:58:53
4327	2022	55	huevos (cajillas de 30)	156.28	0.00	2026-11-30 16:02:40	2026-11-30 16:02:40
4328	2022	4	Pago de contado	0.00	156.28	2026-11-30 16:02:40	2026-11-30 16:02:40
4384	2049	66	Consumo de la tienda del mes anterior (60 %)	149.46	0.00	2026-11-30 16:02:53	2026-11-30 16:02:53
4385	2049	46	Consumo de la casa (40 %): retiro de la propietaria	99.64	0.00	2026-11-30 16:02:53	2026-11-30 16:02:53
4386	2049	4	Pago de contado del recibo completo	0.00	249.10	2026-11-30 16:02:53	2026-11-30 16:02:53
4439	2075	56	Flete	18.48	0.00	2026-11-30 16:03:07	2026-11-30 16:03:07
4440	2075	4	Pago de contado	0.00	18.48	2026-11-30 16:03:07	2026-11-30 16:03:07
4489	2100	46	Retiro de la propietaria	800.00	0.00	2026-11-30 16:03:16	2026-11-30 16:03:16
4490	2100	4	Salida de efectivo	0.00	800.00	2026-11-30 16:03:16	2026-11-30 16:03:16
4537	2122	55	harina de maíz	193.32	0.00	2026-11-30 16:03:27	2026-11-30 16:03:27
4538	2122	4	Pago de contado	0.00	193.32	2026-11-30 16:03:27	2026-11-30 16:03:27
4581	2143	55	pan de caja y pastelitos	59.18	0.00	2026-11-30 16:03:38	2026-11-30 16:03:38
4582	2143	4	Pago de contado	0.00	59.18	2026-11-30 16:03:38	2026-11-30 16:03:38
4619	2162	55	pan de caja y pastelitos	69.42	0.00	2026-11-30 16:03:47	2026-11-30 16:03:47
4620	2162	4	Pago de contado	0.00	69.42	2026-11-30 16:03:47	2026-11-30 16:03:47
4655	2178	66	Consumo de la tienda de julio	143.16	0.00	2026-11-30 16:03:55	2026-11-30 16:03:55
4656	2178	41	Se paga en el siguiente periodo	0.00	143.16	2026-11-30 16:03:55	2026-11-30 16:03:55
5317	2492	55	huevos (cajillas de 30)	166.92	0.00	2026-11-30 16:25:13	2026-11-30 16:25:13
3686	1716	55	pan de caja y pastelitos	64.36	0.00	2026-11-30 15:59:06	2026-11-30 15:59:06
3687	1716	4	Pago de contado	0.00	64.36	2026-11-30 15:59:06	2026-11-30 15:59:06
5318	2492	4	Pago de contado	0.00	166.92	2026-11-30 16:25:13	2026-11-30 16:25:13
5375	2520	4	Efectivo de los cortes	1229.17	0.00	2026-11-30 16:25:29	2026-11-30 16:25:29
5376	2520	81	Ventas de mercadería	0.00	1229.17	2026-11-30 16:25:29	2026-11-30 16:25:29
5431	2548	76	Cargo del banco	2.50	0.00	2026-11-30 16:25:47	2026-11-30 16:25:47
5432	2548	6	Débito en cuenta	0.00	2.50	2026-11-30 16:25:47	2026-11-30 16:25:47
5493	2576	55	Big Cola, Cifrut y Agua Cielo	113.81	0.00	2026-11-30 16:26:03	2026-11-30 16:26:03
5494	2576	4	Pago de contado	0.00	113.81	2026-11-30 16:26:03	2026-11-30 16:26:03
5549	2604	55	harina de maíz	176.35	0.00	2026-11-30 16:26:17	2026-11-30 16:26:17
5550	2604	4	Pago de contado	0.00	176.35	2026-11-30 16:26:17	2026-11-30 16:26:17
5608	2632	4	Efectivo de los cortes	768.12	0.00	2026-11-30 16:26:31	2026-11-30 16:26:31
5609	2632	81	Ventas de mercadería	0.00	768.12	2026-11-30 16:26:31	2026-11-30 16:26:31
5667	2660	55	pan de caja y pastelitos	59.58	0.00	2026-11-30 16:26:46	2026-11-30 16:26:46
5668	2660	4	Pago de contado	0.00	59.58	2026-11-30 16:26:46	2026-11-30 16:26:46
5723	2688	4	Efectivo de los cortes	1003.43	0.00	2026-11-30 16:27:00	2026-11-30 16:27:00
5724	2688	81	Ventas de mercadería	0.00	1003.43	2026-11-30 16:27:00	2026-11-30 16:27:00
5784	2716	55	YES Cool sabor fresa y banano (50 unidades)	12.00	0.00	2026-11-30 16:27:16	2026-11-30 16:27:16
5785	2716	4	Pago de contado	0.00	12.00	2026-11-30 16:27:16	2026-11-30 16:27:16
5841	2744	4	Efectivo de los cortes	895.88	0.00	2026-11-30 16:27:32	2026-11-30 16:27:32
5842	2744	81	Ventas de mercadería	0.00	895.88	2026-11-30 16:27:32	2026-11-30 16:27:32
5901	2772	61	4 meses de $2.67	10.67	0.00	2026-11-30 16:27:48	2026-11-30 16:27:48
5902	2772	26	Depreciación del periodo	0.00	10.67	2026-11-30 16:27:48	2026-11-30 16:27:48
3734	1740	55	leche, queso, crema y yogur	358.72	0.00	2026-11-30 15:59:17	2026-11-30 15:59:17
4098	1911	4	Efectivo de los cortes	839.77	0.00	2026-11-30 16:01:45	2026-11-30 16:01:45
4099	1911	81	Ventas de mercadería	0.00	839.77	2026-11-30 16:01:45	2026-11-30 16:01:45
4155	1939	55	leche, queso, crema y yogur	371.32	0.00	2026-11-30 16:02:00	2026-11-30 16:02:00
4156	1939	4	Pago de contado	0.00	371.32	2026-11-30 16:02:00	2026-11-30 16:02:00
4214	1967	55	tomate, cebolla, chile verde y plátano	126.46	0.00	2026-11-30 16:02:14	2026-11-30 16:02:14
4215	1967	4	Pago de contado	0.00	126.46	2026-11-30 16:02:14	2026-11-30 16:02:14
4273	1995	55	detergente, lejía y jabón de lavar	234.16	0.00	2026-11-30 16:02:29	2026-11-30 16:02:29
4274	1995	4	Pago de contado	0.00	234.16	2026-11-30 16:02:29	2026-11-30 16:02:29
4329	2023	55	Big Cola, Cifrut y Agua Cielo	129.31	0.00	2026-11-30 16:02:41	2026-11-30 16:02:41
4330	2023	4	Pago de contado	0.00	129.31	2026-11-30 16:02:41	2026-11-30 16:02:41
4387	2050	55	boquitas y galletas	125.91	0.00	2026-11-30 16:02:54	2026-11-30 16:02:54
4388	2050	4	Pago de contado	0.00	125.91	2026-11-30 16:02:54	2026-11-30 16:02:54
4441	2076	4	Efectivo de los cortes	1093.96	0.00	2026-11-30 16:03:08	2026-11-30 16:03:08
4442	2076	81	Ventas de mercadería	0.00	1093.96	2026-11-30 16:03:08	2026-11-30 16:03:08
4491	2101	6	Depósito con boleta	900.00	0.00	2026-11-30 16:03:17	2026-11-30 16:03:17
4492	2101	4	Salida de efectivo	0.00	900.00	2026-11-30 16:03:17	2026-11-30 16:03:17
4539	2123	55	dulces, galletas y confitería	74.92	0.00	2026-11-30 16:03:28	2026-11-30 16:03:28
4540	2123	4	Pago de contado	0.00	74.92	2026-11-30 16:03:28	2026-11-30 16:03:28
4583	2144	55	arroz, frijol, sal, azúcar y aceite	594.60	0.00	2026-11-30 16:03:38	2026-11-30 16:03:38
4584	2144	4	Pago de contado	0.00	594.60	2026-11-30 16:03:38	2026-11-30 16:03:38
5319	2493	55	boquitas	58.40	0.00	2026-11-30 16:25:14	2026-11-30 16:25:14
5320	2493	4	Pago de contado	0.00	58.40	2026-11-30 16:25:14	2026-11-30 16:25:14
5377	2521	55	Big Cola, Cifrut y Agua Cielo	129.14	0.00	2026-11-30 16:25:30	2026-11-30 16:25:30
5378	2521	4	Pago de contado	0.00	129.14	2026-11-30 16:25:30	2026-11-30 16:25:30
5433	2549	59	2 sueldos de $408.80	817.60	0.00	2026-11-30 16:25:47	2026-11-30 16:25:47
5434	2549	36	ISSS laboral 3 %	0.00	24.52	2026-11-30 16:25:47	2026-11-30 16:25:47
5435	2549	37	AFP laboral 7.25 %	0.00	59.28	2026-11-30 16:25:47	2026-11-30 16:25:47
5436	2549	41	Sueldos netos por pagar	0.00	733.80	2026-11-30 16:25:47	2026-11-30 16:25:47
5495	2577	4	Efectivo de los cortes	1015.46	0.00	2026-11-30 16:26:03	2026-11-30 16:26:03
3634	1691	55	huevos (cajillas de 30)	163.60	0.00	2026-11-30 15:58:54	2026-11-30 15:58:54
5496	2577	81	Ventas de mercadería	0.00	1015.46	2026-11-30 16:26:03	2026-11-30 16:26:03
5551	2605	55	champú, jabón de baño y pasta dental	167.11	0.00	2026-11-30 16:26:17	2026-11-30 16:26:17
5552	2605	4	Pago de contado	0.00	167.11	2026-11-30 16:26:17	2026-11-30 16:26:17
5610	2633	55	leche, queso, crema y yogur	348.77	0.00	2026-11-30 16:26:31	2026-11-30 16:26:31
5611	2633	4	Pago de contado	0.00	348.77	2026-11-30 16:26:31	2026-11-30 16:26:31
5669	2661	55	arroz, frijol, sal, azúcar y aceite	477.69	0.00	2026-11-30 16:26:46	2026-11-30 16:26:46
5670	2661	4	Pago de contado	0.00	477.69	2026-11-30 16:26:46	2026-11-30 16:26:46
5725	2689	46	Retiro de la propietaria	800.00	0.00	2026-11-30 16:27:00	2026-11-30 16:27:00
5726	2689	4	Salida de efectivo	0.00	800.00	2026-11-30 16:27:00	2026-11-30 16:27:00
5786	2717	70	Bolsas y limpieza (parte de la tienda)	50.87	0.00	2026-11-30 16:27:16	2026-11-30 16:27:16
5787	2717	5	Pago con caja chica	0.00	50.87	2026-11-30 16:27:16	2026-11-30 16:27:16
5843	2745	55	boquitas	55.06	0.00	2026-11-30 16:27:32	2026-11-30 16:27:32
5844	2745	4	Pago de contado	0.00	55.06	2026-11-30 16:27:32	2026-11-30 16:27:32
5903	2773	66	Consumo de la tienda de noviembre	141.99	0.00	2026-11-30 16:27:48	2026-11-30 16:27:48
5904	2773	41	Se paga en el siguiente periodo	0.00	141.99	2026-11-30 16:27:48	2026-11-30 16:27:48
4621	2163	55	huevos (cajillas de 30)	147.71	0.00	2026-11-30 16:03:47	2026-11-30 16:03:47
4622	2163	4	Pago de contado	0.00	147.71	2026-11-30 16:03:47	2026-11-30 16:03:47
4657	2179	54	\N	7400.00	0.00	2026-11-30 16:03:55	2026-11-30 16:03:55
3635	1691	4	Pago de contado	0.00	163.60	2026-11-30 15:58:54	2026-11-30 15:58:54
3688	1717	55	arroz, frijol, sal, azúcar y aceite	260.09	0.00	2026-11-30 15:59:07	2026-11-30 15:59:07
3689	1717	4	Pago de contado	0.00	260.09	2026-11-30 15:59:07	2026-11-30 15:59:07
3735	1740	4	Pago de contado	0.00	358.72	2026-11-30 15:59:17	2026-11-30 15:59:17
3781	1762	55	boquitas	55.28	0.00	2026-11-30 15:59:29	2026-11-30 15:59:29
3782	1762	4	Pago de contado	0.00	55.28	2026-11-30 15:59:29	2026-11-30 15:59:29
3826	1783	55	tomate, cebolla, chile verde y plátano	119.45	0.00	2026-11-30 15:59:39	2026-11-30 15:59:39
3827	1783	4	Pago de contado	0.00	119.45	2026-11-30 15:59:39	2026-11-30 15:59:39
3867	1803	4	Pago de contado	0.00	156.28	2026-11-30 15:59:49	2026-11-30 15:59:49
3909	1823	55	Big Cola, Cifrut y Agua Cielo	110.41	0.00	2026-11-30 15:59:58	2026-11-30 15:59:58
3910	1823	4	Pago de contado	0.00	110.41	2026-11-30 15:59:58	2026-11-30 15:59:58
3950	1842	4	Efectivo de los cortes	1109.28	0.00	2026-11-30 16:00:07	2026-11-30 16:00:07
3951	1842	81	Ventas de mercadería	0.00	1109.28	2026-11-30 16:00:07	2026-11-30 16:00:07
3988	1861	55	leche, queso, crema y yogur	365.87	0.00	2026-11-30 16:00:17	2026-11-30 16:00:17
3989	1861	4	Pago de contado	0.00	365.87	2026-11-30 16:00:17	2026-11-30 16:00:17
4024	1879	55	boquitas	69.01	0.00	2026-11-30 16:00:25	2026-11-30 16:00:25
4100	1912	55	harina de maíz	163.47	0.00	2026-11-30 16:01:46	2026-11-30 16:01:46
4101	1912	4	Pago de contado	0.00	163.47	2026-11-30 16:01:46	2026-11-30 16:01:46
4157	1940	4	Reintegro	42.94	0.00	2026-11-30 16:02:01	2026-11-30 16:02:01
4158	1940	83	Pan vencido (10 % de lo comprado)	0.00	42.94	2026-11-30 16:02:01	2026-11-30 16:02:01
3636	1692	55	boquitas	65.14	0.00	2026-11-30 15:58:54	2026-11-30 15:58:54
3637	1692	4	Pago de contado	0.00	65.14	2026-11-30 15:58:54	2026-11-30 15:58:54
4216	1968	56	Flete	18.32	0.00	2026-11-30 16:02:14	2026-11-30 16:02:14
4217	1968	4	Pago de contado	0.00	18.32	2026-11-30 16:02:14	2026-11-30 16:02:14
4275	1996	4	Efectivo de los cortes	752.96	0.00	2026-11-30 16:02:29	2026-11-30 16:02:29
4276	1996	81	Ventas de mercadería	0.00	752.96	2026-11-30 16:02:29	2026-11-30 16:02:29
4331	2024	55	pan dulce y quesadillas	48.64	0.00	2026-11-30 16:02:41	2026-11-30 16:02:41
4332	2024	4	Pago de contado	0.00	48.64	2026-11-30 16:02:41	2026-11-30 16:02:41
4389	2051	4	Efectivo de los cortes	972.52	0.00	2026-11-30 16:02:54	2026-11-30 16:02:54
4390	2051	81	Ventas de mercadería	0.00	972.52	2026-11-30 16:02:54	2026-11-30 16:02:54
4443	2077	55	Big Cola, Cifrut y Agua Cielo	121.43	0.00	2026-11-30 16:03:08	2026-11-30 16:03:08
4444	2077	4	Pago de contado	0.00	121.43	2026-11-30 16:03:08	2026-11-30 16:03:08
4493	2102	76	Cargo del banco	2.50	0.00	2026-11-30 16:03:17	2026-11-30 16:03:17
4494	2102	6	Débito en cuenta	0.00	2.50	2026-11-30 16:03:17	2026-11-30 16:03:17
4541	2124	67	Consumo de la tienda (10 %)	3.09	0.00	2026-11-30 16:03:28	2026-11-30 16:03:28
4542	2124	46	Consumo de la casa (90 %): retiro de la propietaria	27.83	0.00	2026-11-30 16:03:28	2026-11-30 16:03:28
5321	2494	41	Cancela la parte de la tienda registrada al cierre (60 %)	143.16	0.00	2026-11-30 16:25:14	2026-11-30 16:25:14
5322	2494	46	Consumo de la casa (40 %): retiro de la propietaria	95.44	0.00	2026-11-30 16:25:14	2026-11-30 16:25:14
5323	2494	4	Pago de contado del recibo completo	0.00	238.60	2026-11-30 16:25:14	2026-11-30 16:25:14
5379	2522	55	huevos (cajillas de 30)	150.73	0.00	2026-11-30 16:25:31	2026-11-30 16:25:31
5380	2522	4	Pago de contado	0.00	150.73	2026-11-30 16:25:31	2026-11-30 16:25:31
5437	2550	65	Cuota patronal	132.86	0.00	2026-11-30 16:25:48	2026-11-30 16:25:48
5438	2550	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-30 16:25:48	2026-11-30 16:25:48
5439	2550	37	AFP patronal 8.75 %	0.00	71.54	2026-11-30 16:25:48	2026-11-30 16:25:48
5497	2578	55	pan dulce y quesadillas	51.58	0.00	2026-11-30 16:26:04	2026-11-30 16:26:04
5498	2578	4	Pago de contado	0.00	51.58	2026-11-30 16:26:04	2026-11-30 16:26:04
5553	2606	5	Reposición	86.27	0.00	2026-11-30 16:26:17	2026-11-30 16:26:17
5554	2606	4	Salida de caja general	0.00	86.27	2026-11-30 16:26:18	2026-11-30 16:26:18
5612	2634	55	huevos (cajillas de 30)	163.83	0.00	2026-11-30 16:26:31	2026-11-30 16:26:31
5613	2634	4	Pago de contado	0.00	163.83	2026-11-30 16:26:31	2026-11-30 16:26:31
5671	2662	56	Flete	21.18	0.00	2026-11-30 16:26:47	2026-11-30 16:26:47
5672	2662	4	Pago de contado	0.00	21.18	2026-11-30 16:26:47	2026-11-30 16:26:47
5727	2690	6	Depósito con boleta	900.00	0.00	2026-11-30 16:27:01	2026-11-30 16:27:01
5728	2690	4	Salida de efectivo	0.00	900.00	2026-11-30 16:27:01	2026-11-30 16:27:01
5788	2718	55	pan de caja y pastelitos	68.17	0.00	2026-11-30 16:27:18	2026-11-30 16:27:18
5789	2718	4	Pago de contado	0.00	68.17	2026-11-30 16:27:18	2026-11-30 16:27:18
5845	2746	70	Bolsas y papelería (parte de la tienda)	47.51	0.00	2026-11-30 16:27:33	2026-11-30 16:27:33
5846	2746	5	Pago con caja chica	0.00	47.51	2026-11-30 16:27:33	2026-11-30 16:27:33
5905	2774	54	\N	7600.00	0.00	2026-11-30 16:27:49	2026-11-30 16:27:49
5906	2774	11	\N	0.00	7600.00	2026-11-30 16:27:49	2026-11-30 16:27:49
4543	2124	4	Pago de contado del recibo completo	0.00	30.92	2026-11-30 16:03:28	2026-11-30 16:03:28
4585	2145	56	Flete	18.32	0.00	2026-11-30 16:03:39	2026-11-30 16:03:39
4586	2145	4	Pago de contado	0.00	18.32	2026-11-30 16:03:39	2026-11-30 16:03:39
3690	1718	56	Flete	21.31	0.00	2026-11-30 15:59:07	2026-11-30 15:59:07
3691	1718	4	Pago de contado	0.00	21.31	2026-11-30 15:59:07	2026-11-30 15:59:07
3736	1741	55	boquitas	63.51	0.00	2026-11-30 15:59:17	2026-11-30 15:59:17
3737	1741	4	Pago de contado	0.00	63.51	2026-11-30 15:59:17	2026-11-30 15:59:17
3783	1763	66	Consumo de la tienda del mes anterior (60 %)	141.69	0.00	2026-11-30 15:59:29	2026-11-30 15:59:29
3784	1763	46	Consumo de la casa (40 %): retiro de la propietaria	94.46	0.00	2026-11-30 15:59:29	2026-11-30 15:59:29
3785	1763	4	Pago de contado del recibo completo	0.00	236.15	2026-11-30 15:59:29	2026-11-30 15:59:29
3828	1784	55	café instantáneo	97.06	0.00	2026-11-30 15:59:40	2026-11-30 15:59:40
3829	1784	4	Pago de contado	0.00	97.06	2026-11-30 15:59:40	2026-11-30 15:59:40
3868	1804	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	254.77	0.00	2026-11-30 15:59:49	2026-11-30 15:59:49
3869	1804	4	Pago de contado	0.00	254.77	2026-11-30 15:59:50	2026-11-30 15:59:50
4102	1913	55	dulces, galletas y confitería	80.56	0.00	2026-11-30 16:01:47	2026-11-30 16:01:47
4103	1913	4	Pago de contado	0.00	80.56	2026-11-30 16:01:47	2026-11-30 16:01:47
4159	1941	4	Efectivo de los cortes	831.56	0.00	2026-11-30 16:02:01	2026-11-30 16:02:01
4160	1941	81	Ventas de mercadería	0.00	831.56	2026-11-30 16:02:01	2026-11-30 16:02:01
4218	1969	4	Efectivo de los cortes	602.74	0.00	2026-11-30 16:02:15	2026-11-30 16:02:15
4219	1969	81	Ventas de mercadería	0.00	602.74	2026-11-30 16:02:15	2026-11-30 16:02:15
4277	1997	55	boquitas y galletas	112.77	0.00	2026-11-30 16:02:30	2026-11-30 16:02:30
4278	1997	4	Pago de contado	0.00	112.77	2026-11-30 16:02:30	2026-11-30 16:02:30
4333	2025	4	Efectivo de los cortes	771.36	0.00	2026-11-30 16:02:42	2026-11-30 16:02:42
4334	2025	81	Ventas de mercadería	0.00	771.36	2026-11-30 16:02:42	2026-11-30 16:02:42
4391	2052	55	harina de maíz	163.79	0.00	2026-11-30 16:02:54	2026-11-30 16:02:54
4392	2052	4	Pago de contado	0.00	163.79	2026-11-30 16:02:54	2026-11-30 16:02:54
4445	2078	55	huevos (cajillas de 30)	181.34	0.00	2026-11-30 16:03:09	2026-11-30 16:03:09
4446	2078	4	Pago de contado	0.00	181.34	2026-11-30 16:03:09	2026-11-30 16:03:09
4495	2103	59	2 sueldos de $408.80	817.60	0.00	2026-11-30 16:03:18	2026-11-30 16:03:18
4496	2103	36	ISSS laboral 3 %	0.00	24.52	2026-11-30 16:03:18	2026-11-30 16:03:18
4497	2103	37	AFP laboral 7.25 %	0.00	59.28	2026-11-30 16:03:18	2026-11-30 16:03:18
4498	2103	41	Sueldos netos por pagar	0.00	733.80	2026-11-30 16:03:18	2026-11-30 16:03:18
4544	2125	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	159.00	0.00	2026-11-30 16:03:29	2026-11-30 16:03:29
4545	2125	4	Pago de contado	0.00	159.00	2026-11-30 16:03:29	2026-11-30 16:03:29
5324	2495	55	boquitas y galletas	125.71	0.00	2026-11-30 16:25:14	2026-11-30 16:25:14
5325	2495	4	Pago de contado	0.00	125.71	2026-11-30 16:25:14	2026-11-30 16:25:14
5381	2523	55	pan dulce y quesadillas	48.36	0.00	2026-11-30 16:25:31	2026-11-30 16:25:31
5382	2523	4	Pago de contado	0.00	48.36	2026-11-30 16:25:31	2026-11-30 16:25:31
5440	2551	41	Sueldos pagados	733.80	0.00	2026-11-30 16:25:49	2026-11-30 16:25:49
5441	2551	6	Pago por transferencia	0.00	733.80	2026-11-30 16:25:49	2026-11-30 16:25:49
5499	2579	55	huevos (cajillas de 30)	171.22	0.00	2026-11-30 16:26:04	2026-11-30 16:26:04
5500	2579	4	Pago de contado	0.00	171.22	2026-11-30 16:26:04	2026-11-30 16:26:04
5555	2607	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	187.42	0.00	2026-11-30 16:26:18	2026-11-30 16:26:18
5556	2607	4	Pago de contado	0.00	187.42	2026-11-30 16:26:18	2026-11-30 16:26:18
5614	2635	55	boquitas	50.11	0.00	2026-11-30 16:26:32	2026-11-30 16:26:32
5615	2635	4	Pago de contado	0.00	50.11	2026-11-30 16:26:32	2026-11-30 16:26:32
5673	2663	4	Efectivo de los cortes	1325.29	0.00	2026-11-30 16:26:47	2026-11-30 16:26:47
5674	2663	81	Ventas de mercadería	0.00	1325.29	2026-11-30 16:26:47	2026-11-30 16:26:47
5729	2691	76	Cargo del banco	2.50	0.00	2026-11-30 16:27:02	2026-11-30 16:27:02
5730	2691	6	Débito en cuenta	0.00	2.50	2026-11-30 16:27:02	2026-11-30 16:27:02
5790	2719	36	ISSS laboral y patronal	85.84	0.00	2026-11-30 16:27:18	2026-11-30 16:27:18
5791	2719	37	AFP laboral y patronal	130.82	0.00	2026-11-30 16:27:18	2026-11-30 16:27:18
5792	2719	6	Pago en línea	0.00	216.66	2026-11-30 16:27:18	2026-11-30 16:27:18
5847	2747	55	jamón, salchichas y mortadela	207.39	0.00	2026-11-30 16:27:34	2026-11-30 16:27:34
5848	2747	4	Pago de contado	0.00	207.39	2026-11-30 16:27:34	2026-11-30 16:27:34
5907	2775	54	\N	27187.27	0.00	2026-11-30 16:27:49	2026-11-30 16:27:49
5908	2775	55	\N	0.00	27187.27	2026-11-30 16:27:49	2026-11-30 16:27:49
3638	1693	41	Cancela la parte de la tienda registrada al cierre (60 %)	139.44	0.00	2026-11-30 15:58:55	2026-11-30 15:58:55
3639	1693	46	Consumo de la casa (40 %): retiro de la propietaria	92.96	0.00	2026-11-30 15:58:55	2026-11-30 15:58:55
4587	2146	4	Efectivo de los cortes	1226.18	0.00	2026-11-30 16:03:39	2026-11-30 16:03:39
3640	1693	4	Pago de contado del recibo completo	0.00	232.40	2026-11-30 15:58:55	2026-11-30 15:58:55
4104	1914	67	Consumo de la tienda (10 %)	3.05	0.00	2026-11-30 16:01:47	2026-11-30 16:01:47
4105	1914	46	Consumo de la casa (90 %): retiro de la propietaria	27.45	0.00	2026-11-30 16:01:47	2026-11-30 16:01:47
4106	1914	4	Pago de contado del recibo completo	0.00	30.50	2026-11-30 16:01:47	2026-11-30 16:01:47
4161	1942	55	boquitas	52.17	0.00	2026-11-30 16:02:02	2026-11-30 16:02:02
4162	1942	4	Pago de contado	0.00	52.17	2026-11-30 16:02:02	2026-11-30 16:02:02
4220	1970	55	arroz, frijol, sal, azúcar y aceite	356.10	0.00	2026-11-30 16:02:15	2026-11-30 16:02:15
4221	1970	4	Pago de contado	0.00	356.10	2026-11-30 16:02:15	2026-11-30 16:02:15
4279	1998	55	tomate, cebolla, chile verde y plátano	119.72	0.00	2026-11-30 16:02:30	2026-11-30 16:02:30
4280	1998	4	Pago de contado	0.00	119.72	2026-11-30 16:02:30	2026-11-30 16:02:30
4335	2026	55	leche, queso, crema y yogur	361.40	0.00	2026-11-30 16:02:42	2026-11-30 16:02:42
4336	2026	4	Pago de contado	0.00	361.40	2026-11-30 16:02:42	2026-11-30 16:02:42
4393	2053	55	dulces, galletas y confitería	67.37	0.00	2026-11-30 16:02:55	2026-11-30 16:02:55
4394	2053	4	Pago de contado	0.00	67.37	2026-11-30 16:02:55	2026-11-30 16:02:55
4447	2079	55	pan dulce y quesadillas	54.16	0.00	2026-11-30 16:03:09	2026-11-30 16:03:09
4448	2079	4	Pago de contado	0.00	54.16	2026-11-30 16:03:09	2026-11-30 16:03:09
4499	2104	65	Cuota patronal	132.86	0.00	2026-11-30 16:03:18	2026-11-30 16:03:18
4500	2104	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-30 16:03:18	2026-11-30 16:03:18
4501	2104	37	AFP patronal 8.75 %	0.00	71.54	2026-11-30 16:03:18	2026-11-30 16:03:18
3641	1694	55	boquitas y galletas	118.67	0.00	2026-11-30 15:58:55	2026-11-30 15:58:55
3642	1694	4	Pago de contado	0.00	118.67	2026-11-30 15:58:55	2026-11-30 15:58:55
3692	1719	4	Efectivo de los cortes	1323.71	0.00	2026-11-30 15:59:08	2026-11-30 15:59:08
3693	1719	81	Ventas de mercadería	0.00	1323.71	2026-11-30 15:59:08	2026-11-30 15:59:08
3738	1742	55	boquitas y galletas	114.33	0.00	2026-11-30 15:59:18	2026-11-30 15:59:18
3739	1742	4	Pago de contado	0.00	114.33	2026-11-30 15:59:18	2026-11-30 15:59:18
3786	1764	55	boquitas y galletas	120.55	0.00	2026-11-30 15:59:30	2026-11-30 15:59:30
5326	2496	4	Efectivo de los cortes	794.75	0.00	2026-11-30 16:25:15	2026-11-30 16:25:15
5327	2496	81	Ventas de mercadería	0.00	794.75	2026-11-30 16:25:15	2026-11-30 16:25:15
5383	2524	55	leche, queso, crema y yogur	388.34	0.00	2026-11-30 16:25:32	2026-11-30 16:25:32
5384	2524	4	Pago de contado	0.00	388.34	2026-11-30 16:25:32	2026-11-30 16:25:32
5442	2552	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	198.09	0.00	2026-11-30 16:25:49	2026-11-30 16:25:49
5443	2552	4	Pago de contado	0.00	198.09	2026-11-30 16:25:49	2026-11-30 16:25:49
5501	2580	55	leche, queso, crema y yogur	407.46	0.00	2026-11-30 16:26:04	2026-11-30 16:26:04
5502	2580	4	Pago de contado	0.00	407.46	2026-11-30 16:26:04	2026-11-30 16:26:04
5557	2608	4	Efectivo de los cortes	962.73	0.00	2026-11-30 16:26:19	2026-11-30 16:26:19
5558	2608	81	Ventas de mercadería	0.00	962.73	2026-11-30 16:26:19	2026-11-30 16:26:19
5616	2636	66	Consumo de la tienda del mes anterior (60 %)	141.45	0.00	2026-11-30 16:26:32	2026-11-30 16:26:32
5617	2636	46	Consumo de la casa (40 %): retiro de la propietaria	94.30	0.00	2026-11-30 16:26:32	2026-11-30 16:26:32
5618	2636	4	Pago de contado del recibo completo	0.00	235.75	2026-11-30 16:26:32	2026-11-30 16:26:32
5675	2664	55	Big Cola, Cifrut y Agua Cielo	109.34	0.00	2026-11-30 16:26:47	2026-11-30 16:26:47
5676	2664	4	Pago de contado	0.00	109.34	2026-11-30 16:26:47	2026-11-30 16:26:47
5731	2692	59	2 sueldos de $408.80	817.60	0.00	2026-11-30 16:27:02	2026-11-30 16:27:02
5732	2692	36	ISSS laboral 3 %	0.00	24.52	2026-11-30 16:27:02	2026-11-30 16:27:02
5733	2692	37	AFP laboral 7.25 %	0.00	59.28	2026-11-30 16:27:02	2026-11-30 16:27:02
5734	2692	41	Sueldos netos por pagar	0.00	733.80	2026-11-30 16:27:02	2026-11-30 16:27:02
5793	2720	55	Big Cola, Cifrut y Agua Cielo	89.54	0.00	2026-11-30 16:27:19	2026-11-30 16:27:19
5794	2720	4	Pago de contado	0.00	89.54	2026-11-30 16:27:19	2026-11-30 16:27:19
5849	2748	55	boquitas	101.85	0.00	2026-11-30 16:27:34	2026-11-30 16:27:34
5850	2748	4	Pago de contado	0.00	101.85	2026-11-30 16:27:34	2026-11-30 16:27:34
5909	2776	54	\N	300.39	0.00	2026-11-30 16:27:51	2026-11-30 16:27:51
3787	1764	4	Pago de contado	0.00	120.55	2026-11-30 15:59:30	2026-11-30 15:59:30
3830	1785	56	Flete	16.45	0.00	2026-11-30 15:59:40	2026-11-30 15:59:40
5910	2776	56	\N	0.00	300.39	2026-11-30 16:27:51	2026-11-30 16:27:51
3831	1785	4	Pago de contado	0.00	16.45	2026-11-30 15:59:40	2026-11-30 15:59:40
3870	1805	4	Efectivo de los cortes	1065.85	0.00	2026-11-30 15:59:50	2026-11-30 15:59:50
4546	2126	55	jamón, salchichas y mortadela	197.54	0.00	2026-11-30 16:03:29	2026-11-30 16:03:29
3871	1805	81	Ventas de mercadería	0.00	1065.85	2026-11-30 15:59:50	2026-11-30 15:59:50
3911	1824	56	Flete	15.50	0.00	2026-11-30 15:59:58	2026-11-30 15:59:58
3912	1824	4	Pago de contado	0.00	15.50	2026-11-30 15:59:58	2026-11-30 15:59:58
3952	1843	55	pan dulce y quesadillas	50.86	0.00	2026-11-30 16:00:07	2026-11-30 16:00:07
3953	1843	4	Pago de contado	0.00	50.86	2026-11-30 16:00:07	2026-11-30 16:00:07
3990	1862	4	Reintegro	45.36	0.00	2026-11-30 16:00:17	2026-11-30 16:00:17
3991	1862	83	Pan vencido (10 % de lo comprado)	0.00	45.36	2026-11-30 16:00:17	2026-11-30 16:00:17
4107	1915	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	143.59	0.00	2026-11-30 16:01:48	2026-11-30 16:01:48
4108	1915	4	Pago de contado	0.00	143.59	2026-11-30 16:01:48	2026-11-30 16:01:48
4163	1943	70	Bolsas y papelería (parte de la tienda)	41.72	0.00	2026-11-30 16:02:02	2026-11-30 16:02:02
4164	1943	4	Pago de contado	0.00	41.72	2026-11-30 16:02:02	2026-11-30 16:02:02
4222	1971	55	Big Cola, Cifrut y Agua Cielo	108.42	0.00	2026-11-30 16:02:16	2026-11-30 16:02:16
4223	1971	4	Pago de contado	0.00	108.42	2026-11-30 16:02:16	2026-11-30 16:02:16
4281	1999	55	café instantáneo	119.93	0.00	2026-11-30 16:02:31	2026-11-30 16:02:31
4282	1999	4	Pago de contado	0.00	119.93	2026-11-30 16:02:31	2026-11-30 16:02:31
4337	2027	55	boquitas	66.82	0.00	2026-11-30 16:02:42	2026-11-30 16:02:42
4338	2027	4	Pago de contado	0.00	66.82	2026-11-30 16:02:42	2026-11-30 16:02:42
4395	2054	67	Consumo de la tienda (10 %)	3.16	0.00	2026-11-30 16:02:55	2026-11-30 16:02:55
4396	2054	46	Consumo de la casa (90 %): retiro de la propietaria	28.48	0.00	2026-11-30 16:02:55	2026-11-30 16:02:55
4397	2054	4	Pago de contado del recibo completo	0.00	31.64	2026-11-30 16:02:55	2026-11-30 16:02:55
4449	2080	55	leche, queso, crema y yogur	355.05	0.00	2026-11-30 16:03:09	2026-11-30 16:03:09
4450	2080	4	Pago de contado	0.00	355.05	2026-11-30 16:03:09	2026-11-30 16:03:09
3643	1695	4	Efectivo de los cortes	738.71	0.00	2026-11-30 15:58:56	2026-11-30 15:58:56
3644	1695	81	Ventas de mercadería	0.00	738.71	2026-11-30 15:58:56	2026-11-30 15:58:56
4502	2105	41	Sueldos pagados	733.80	0.00	2026-11-30 16:03:19	2026-11-30 16:03:19
4503	2105	6	Pago por transferencia	0.00	733.80	2026-11-30 16:03:19	2026-11-30 16:03:19
4547	2126	4	Pago de contado	0.00	197.54	2026-11-30 16:03:29	2026-11-30 16:03:29
4588	2146	81	Ventas de mercadería	0.00	1226.18	2026-11-30 16:03:39	2026-11-30 16:03:39
5328	2497	55	harina de maíz	172.40	0.00	2026-11-30 16:25:15	2026-11-30 16:25:15
5329	2497	4	Pago de contado	0.00	172.40	2026-11-30 16:25:15	2026-11-30 16:25:15
5385	2525	4	Reintegro	43.08	0.00	2026-11-30 16:25:32	2026-11-30 16:25:32
5386	2525	83	Pan vencido (10 % de lo comprado)	0.00	43.08	2026-11-30 16:25:32	2026-11-30 16:25:32
5444	2553	55	pan de caja y pastelitos	67.50	0.00	2026-11-30 16:25:50	2026-11-30 16:25:50
5445	2553	4	Pago de contado	0.00	67.50	2026-11-30 16:25:50	2026-11-30 16:25:50
5503	2581	55	boquitas	53.34	0.00	2026-11-30 16:26:05	2026-11-30 16:26:05
5504	2581	4	Pago de contado	0.00	53.34	2026-11-30 16:26:05	2026-11-30 16:26:05
5559	2609	55	pan de caja y pastelitos	60.03	0.00	2026-11-30 16:26:19	2026-11-30 16:26:19
5560	2609	4	Pago de contado	0.00	60.03	2026-11-30 16:26:19	2026-11-30 16:26:19
3694	1720	55	Big Cola, Cifrut y Agua Cielo	87.66	0.00	2026-11-30 15:59:08	2026-11-30 15:59:08
3695	1720	4	Pago de contado	0.00	87.66	2026-11-30 15:59:08	2026-11-30 15:59:08
5619	2637	55	boquitas y galletas	137.37	0.00	2026-11-30 16:26:33	2026-11-30 16:26:33
5620	2637	4	Pago de contado	0.00	137.37	2026-11-30 16:26:33	2026-11-30 16:26:33
5677	2665	55	huevos (cajillas de 30)	160.79	0.00	2026-11-30 16:26:48	2026-11-30 16:26:48
5678	2665	4	Pago de contado	0.00	160.79	2026-11-30 16:26:48	2026-11-30 16:26:48
5735	2693	65	Cuota patronal	132.86	0.00	2026-11-30 16:27:03	2026-11-30 16:27:03
5736	2693	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-30 16:27:03	2026-11-30 16:27:03
5737	2693	37	AFP patronal 8.75 %	0.00	71.54	2026-11-30 16:27:03	2026-11-30 16:27:03
5795	2721	4	Efectivo de los cortes	1132.19	0.00	2026-11-30 16:27:19	2026-11-30 16:27:19
5796	2721	81	Ventas de mercadería	0.00	1132.19	2026-11-30 16:27:19	2026-11-30 16:27:19
5851	2749	55	dulces y galletas	20.50	0.00	2026-11-30 16:27:35	2026-11-30 16:27:35
5852	2749	4	Pago de contado	0.00	20.50	2026-11-30 16:27:35	2026-11-30 16:27:35
5911	2777	83	\N	168.16	0.00	2026-11-30 16:27:51	2026-11-30 16:27:51
5912	2777	54	\N	0.00	168.16	2026-11-30 16:27:51	2026-11-30 16:27:51
3740	1743	4	Efectivo de los cortes	973.28	0.00	2026-11-30 15:59:19	2026-11-30 15:59:19
3741	1743	81	Ventas de mercadería	0.00	973.28	2026-11-30 15:59:19	2026-11-30 15:59:19
4623	2164	55	Big Cola, Cifrut y Agua Cielo	104.61	0.00	2026-11-30 16:03:47	2026-11-30 16:03:47
3788	1765	4	Efectivo de los cortes	898.05	0.00	2026-11-30 15:59:30	2026-11-30 15:59:30
3789	1765	81	Ventas de mercadería	0.00	898.05	2026-11-30 15:59:30	2026-11-30 15:59:30
3832	1786	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	155.53	0.00	2026-11-30 15:59:41	2026-11-30 15:59:41
3833	1786	4	Pago de contado	0.00	155.53	2026-11-30 15:59:41	2026-11-30 15:59:41
3872	1806	55	pan de caja y pastelitos	51.08	0.00	2026-11-30 15:59:51	2026-11-30 15:59:51
3873	1806	4	Pago de contado	0.00	51.08	2026-11-30 15:59:51	2026-11-30 15:59:51
3913	1825	55	pan dulce y quesadillas	48.09	0.00	2026-11-30 15:59:59	2026-11-30 15:59:59
3914	1825	4	Pago de contado	0.00	48.09	2026-11-30 15:59:59	2026-11-30 15:59:59
3954	1844	55	huevos (cajillas de 30)	150.91	0.00	2026-11-30 16:00:08	2026-11-30 16:00:08
3955	1844	4	Pago de contado	0.00	150.91	2026-11-30 16:00:08	2026-11-30 16:00:08
3992	1863	4	Efectivo de los cortes	843.19	0.00	2026-11-30 16:00:18	2026-11-30 16:00:18
3993	1863	81	Ventas de mercadería	0.00	843.19	2026-11-30 16:00:18	2026-11-30 16:00:18
4109	1916	55	jamón, salchichas y mortadela	214.95	0.00	2026-11-30 16:01:48	2026-11-30 16:01:48
4110	1916	4	Pago de contado	0.00	214.95	2026-11-30 16:01:48	2026-11-30 16:01:48
4165	1944	55	boquitas y galletas	134.98	0.00	2026-11-30 16:02:03	2026-11-30 16:02:03
4166	1944	4	Pago de contado	0.00	134.98	2026-11-30 16:02:03	2026-11-30 16:02:03
4224	1972	56	Flete	15.46	0.00	2026-11-30 16:02:16	2026-11-30 16:02:16
4225	1972	4	Pago de contado	0.00	15.46	2026-11-30 16:02:16	2026-11-30 16:02:16
4283	2000	56	Flete	19.32	0.00	2026-11-30 16:02:31	2026-11-30 16:02:31
4284	2000	4	Pago de contado	0.00	19.32	2026-11-30 16:02:31	2026-11-30 16:02:31
4339	2028	55	boquitas y galletas	131.28	0.00	2026-11-30 16:02:43	2026-11-30 16:02:43
4340	2028	4	Pago de contado	0.00	131.28	2026-11-30 16:02:43	2026-11-30 16:02:43
4398	2055	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	187.22	0.00	2026-11-30 16:02:55	2026-11-30 16:02:55
4399	2055	4	Pago de contado	0.00	187.22	2026-11-30 16:02:55	2026-11-30 16:02:55
4451	2081	4	Reintegro	42.48	0.00	2026-11-30 16:03:10	2026-11-30 16:03:10
4452	2081	83	Pan vencido (10 % de lo comprado)	0.00	42.48	2026-11-30 16:03:10	2026-11-30 16:03:10
4504	2106	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	177.56	0.00	2026-11-30 16:03:19	2026-11-30 16:03:19
4505	2106	4	Pago de contado	0.00	177.56	2026-11-30 16:03:19	2026-11-30 16:03:19
4548	2127	70	Bolsas y limpieza (parte de la tienda)	46.15	0.00	2026-11-30 16:03:30	2026-11-30 16:03:30
4549	2127	4	Pago de contado	0.00	46.15	2026-11-30 16:03:30	2026-11-30 16:03:30
4589	2147	55	Big Cola, Cifrut y Agua Cielo	93.12	0.00	2026-11-30 16:03:39	2026-11-30 16:03:39
4590	2147	4	Pago de contado	0.00	93.12	2026-11-30 16:03:39	2026-11-30 16:03:39
5330	2498	55	dulces, galletas y confitería	93.07	0.00	2026-11-30 16:25:15	2026-11-30 16:25:15
5331	2498	4	Pago de contado	0.00	93.07	2026-11-30 16:25:15	2026-11-30 16:25:15
5387	2526	4	Efectivo de los cortes	742.56	0.00	2026-11-30 16:25:33	2026-11-30 16:25:33
5388	2526	81	Ventas de mercadería	0.00	742.56	2026-11-30 16:25:33	2026-11-30 16:25:33
5446	2554	55	tomate, cebolla, chile verde y plátano	100.18	0.00	2026-11-30 16:25:51	2026-11-30 16:25:51
5447	2554	4	Pago de contado	0.00	100.18	2026-11-30 16:25:51	2026-11-30 16:25:51
5505	2582	55	detergente, lejía y jabón de lavar	231.90	0.00	2026-11-30 16:26:06	2026-11-30 16:26:06
5506	2582	4	Pago de contado	0.00	231.90	2026-11-30 16:26:06	2026-11-30 16:26:06
5561	2610	55	huevos (cajillas de 30)	160.52	0.00	2026-11-30 16:26:20	2026-11-30 16:26:20
5562	2610	4	Pago de contado	0.00	160.52	2026-11-30 16:26:20	2026-11-30 16:26:20
3645	1696	55	harina de maíz	198.11	0.00	2026-11-30 15:58:56	2026-11-30 15:58:56
3646	1696	4	Pago de contado	0.00	198.11	2026-11-30 15:58:56	2026-11-30 15:58:56
5621	2638	4	Efectivo de los cortes	741.70	0.00	2026-11-30 16:26:34	2026-11-30 16:26:34
5622	2638	81	Ventas de mercadería	0.00	741.70	2026-11-30 16:26:34	2026-11-30 16:26:34
5679	2666	55	pan dulce y quesadillas	40.28	0.00	2026-11-30 16:26:49	2026-11-30 16:26:49
5680	2666	4	Pago de contado	0.00	40.28	2026-11-30 16:26:49	2026-11-30 16:26:49
5738	2694	41	Sueldos pagados	733.80	0.00	2026-11-30 16:27:03	2026-11-30 16:27:03
5739	2694	6	Pago por transferencia	0.00	733.80	2026-11-30 16:27:04	2026-11-30 16:27:04
5797	2722	55	pan dulce y quesadillas	51.20	0.00	2026-11-30 16:27:20	2026-11-30 16:27:20
5798	2722	4	Pago de contado	0.00	51.20	2026-11-30 16:27:20	2026-11-30 16:27:20
3696	1721	55	huevos (cajillas de 30)	150.88	0.00	2026-11-30 15:59:09	2026-11-30 15:59:09
3697	1721	4	Pago de contado	0.00	150.88	2026-11-30 15:59:09	2026-11-30 15:59:09
5853	2750	55	harina de maíz	170.60	0.00	2026-11-30 16:27:35	2026-11-30 16:27:35
5854	2750	4	Pago de contado	0.00	170.60	2026-11-30 16:27:35	2026-11-30 16:27:35
5913	2778	11	Conteo físico	7500.00	0.00	2026-11-30 16:27:52	2026-11-30 16:27:52
5914	2778	54	\N	0.00	7500.00	2026-11-30 16:27:52	2026-11-30 16:27:52
3742	1744	46	Retiro de la propietaria	800.00	0.00	2026-11-30 15:59:19	2026-11-30 15:59:19
3743	1744	4	Salida de efectivo	0.00	800.00	2026-11-30 15:59:19	2026-11-30 15:59:19
4624	2164	4	Pago de contado	0.00	104.61	2026-11-30 16:03:47	2026-11-30 16:03:47
3790	1766	55	harina de maíz	166.28	0.00	2026-11-30 15:59:31	2026-11-30 15:59:31
3791	1766	4	Pago de contado	0.00	166.28	2026-11-30 15:59:31	2026-11-30 15:59:31
3834	1787	55	pan de caja y pastelitos	58.77	0.00	2026-11-30 15:59:42	2026-11-30 15:59:42
3835	1787	4	Pago de contado	0.00	58.77	2026-11-30 15:59:42	2026-11-30 15:59:42
3874	1807	55	huevos (cajillas de 30)	173.25	0.00	2026-11-30 15:59:51	2026-11-30 15:59:51
3875	1807	4	Pago de contado	0.00	173.25	2026-11-30 15:59:51	2026-11-30 15:59:51
3915	1826	4	Efectivo de los cortes	474.48	0.00	2026-11-30 15:59:59	2026-11-30 15:59:59
3916	1826	81	Ventas de mercadería	0.00	474.48	2026-11-30 15:59:59	2026-11-30 15:59:59
3956	1845	55	leche, queso, crema y yogur	389.49	0.00	2026-11-30 16:00:08	2026-11-30 16:00:08
3957	1845	4	Pago de contado	0.00	389.49	2026-11-30 16:00:08	2026-11-30 16:00:08
3994	1864	55	boquitas	50.85	0.00	2026-11-30 16:00:18	2026-11-30 16:00:18
3995	1864	4	Pago de contado	0.00	50.85	2026-11-30 16:00:18	2026-11-30 16:00:18
4111	1917	70	Bolsas y limpieza (parte de la tienda)	43.00	0.00	2026-11-30 16:01:49	2026-11-30 16:01:49
4112	1917	4	Pago de contado	0.00	43.00	2026-11-30 16:01:49	2026-11-30 16:01:49
4167	1945	55	jamón, salchichas y mortadela	189.85	0.00	2026-11-30 16:02:03	2026-11-30 16:02:03
4168	1945	4	Pago de contado	0.00	189.85	2026-11-30 16:02:03	2026-11-30 16:02:03
4226	1973	55	pan dulce y quesadillas	42.98	0.00	2026-11-30 16:02:17	2026-11-30 16:02:17
4227	1973	4	Pago de contado	0.00	42.98	2026-11-30 16:02:17	2026-11-30 16:02:17
4285	2001	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	253.67	0.00	2026-11-30 16:02:31	2026-11-30 16:02:31
4286	2001	4	Pago de contado	0.00	253.67	2026-11-30 16:02:31	2026-11-30 16:02:31
4341	2029	4	Efectivo de los cortes	1025.85	0.00	2026-11-30 16:02:43	2026-11-30 16:02:43
4342	2029	81	Ventas de mercadería	0.00	1025.85	2026-11-30 16:02:43	2026-11-30 16:02:43
4400	2056	55	jamón, salchichas y mortadela	182.49	0.00	2026-11-30 16:02:56	2026-11-30 16:02:56
4401	2056	4	Pago de contado	0.00	182.49	2026-11-30 16:02:56	2026-11-30 16:02:56
4453	2082	4	Efectivo de los cortes	942.39	0.00	2026-11-30 16:03:10	2026-11-30 16:03:10
4454	2082	81	Ventas de mercadería	0.00	942.39	2026-11-30 16:03:10	2026-11-30 16:03:10
4506	2107	55	pan de caja y pastelitos	60.76	0.00	2026-11-30 16:03:20	2026-11-30 16:03:20
4507	2107	4	Pago de contado	0.00	60.76	2026-11-30 16:03:20	2026-11-30 16:03:20
4550	2128	55	pan de caja y pastelitos	60.43	0.00	2026-11-30 16:03:30	2026-11-30 16:03:30
4551	2128	4	Pago de contado	0.00	60.43	2026-11-30 16:03:30	2026-11-30 16:03:30
5332	2499	67	Consumo de la tienda (10 %)	3.27	0.00	2026-11-30 16:25:16	2026-11-30 16:25:16
5333	2499	46	Consumo de la casa (90 %): retiro de la propietaria	29.40	0.00	2026-11-30 16:25:16	2026-11-30 16:25:16
5334	2499	4	Pago de contado del recibo completo	0.00	32.67	2026-11-30 16:25:16	2026-11-30 16:25:16
5389	2527	55	boquitas	66.65	0.00	2026-11-30 16:25:33	2026-11-30 16:25:33
5390	2527	4	Pago de contado	0.00	66.65	2026-11-30 16:25:33	2026-11-30 16:25:33
5448	2555	56	Flete	16.12	0.00	2026-11-30 16:25:52	2026-11-30 16:25:52
5449	2555	4	Pago de contado	0.00	16.12	2026-11-30 16:25:52	2026-11-30 16:25:52
5507	2583	4	Efectivo de los cortes	992.05	0.00	2026-11-30 16:26:06	2026-11-30 16:26:06
5508	2583	81	Ventas de mercadería	0.00	992.05	2026-11-30 16:26:06	2026-11-30 16:26:06
5563	2611	55	Big Cola, Cifrut y Agua Cielo	115.66	0.00	2026-11-30 16:26:20	2026-11-30 16:26:20
5564	2611	4	Pago de contado	0.00	115.66	2026-11-30 16:26:20	2026-11-30 16:26:20
5623	2639	55	harina de maíz	182.99	0.00	2026-11-30 16:26:34	2026-11-30 16:26:34
5624	2639	4	Pago de contado	0.00	182.99	2026-11-30 16:26:34	2026-11-30 16:26:34
5681	2667	55	leche, queso, crema y yogur	337.79	0.00	2026-11-30 16:26:49	2026-11-30 16:26:49
5682	2667	4	Pago de contado	0.00	337.79	2026-11-30 16:26:49	2026-11-30 16:26:49
3647	1697	55	dulces, galletas y confitería	75.66	0.00	2026-11-30 15:58:56	2026-11-30 15:58:56
3648	1697	4	Pago de contado	0.00	75.66	2026-11-30 15:58:56	2026-11-30 15:58:56
5740	2695	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	243.25	0.00	2026-11-30 16:27:04	2026-11-30 16:27:04
5741	2695	4	Pago de contado	0.00	243.25	2026-11-30 16:27:04	2026-11-30 16:27:04
5799	2723	55	huevos (cajillas de 30)	170.16	0.00	2026-11-30 16:27:20	2026-11-30 16:27:20
5800	2723	4	Pago de contado	0.00	170.16	2026-11-30 16:27:20	2026-11-30 16:27:20
5855	2751	55	champú Pantene Keratina (pedido N.º 2746493)	18.03	0.00	2026-11-30 16:27:36	2026-11-30 16:27:36
5856	2751	4	Pago de contado	0.00	18.03	2026-11-30 16:27:36	2026-11-30 16:27:36
3698	1722	55	pan dulce y quesadillas	45.59	0.00	2026-11-30 15:59:09	2026-11-30 15:59:09
3699	1722	4	Pago de contado	0.00	45.59	2026-11-30 15:59:09	2026-11-30 15:59:09
4591	2148	55	huevos (cajillas de 30)	177.21	0.00	2026-11-30 16:03:40	2026-11-30 16:03:40
4592	2148	4	Pago de contado	0.00	177.21	2026-11-30 16:03:40	2026-11-30 16:03:40
3744	1745	6	Depósito con boleta	1750.00	0.00	2026-11-30 15:59:20	2026-11-30 15:59:20
3745	1745	4	Salida de efectivo	0.00	1750.00	2026-11-30 15:59:20	2026-11-30 15:59:20
3792	1767	55	dulces, galletas y confitería	86.20	0.00	2026-11-30 15:59:31	2026-11-30 15:59:31
3793	1767	4	Pago de contado	0.00	86.20	2026-11-30 15:59:31	2026-11-30 15:59:31
3836	1788	55	arroz, frijol, sal, azúcar y aceite	464.00	0.00	2026-11-30 15:59:42	2026-11-30 15:59:42
3837	1788	4	Pago de contado	0.00	464.00	2026-11-30 15:59:42	2026-11-30 15:59:42
3876	1808	55	Big Cola, Cifrut y Agua Cielo	108.18	0.00	2026-11-30 15:59:52	2026-11-30 15:59:52
3877	1808	4	Pago de contado	0.00	108.18	2026-11-30 15:59:52	2026-11-30 15:59:52
3917	1827	55	leche, queso, crema y yogur	353.53	0.00	2026-11-30 15:59:59	2026-11-30 15:59:59
3918	1827	4	Pago de contado	0.00	353.53	2026-11-30 15:59:59	2026-11-30 15:59:59
3958	1846	55	boquitas	66.72	0.00	2026-11-30 16:00:09	2026-11-30 16:00:09
3959	1846	4	Pago de contado	0.00	66.72	2026-11-30 16:00:09	2026-11-30 16:00:09
3996	1865	70	Bolsas y papelería (parte de la tienda)	43.59	0.00	2026-11-30 16:00:19	2026-11-30 16:00:19
4113	1918	55	pan de caja y pastelitos	53.39	0.00	2026-11-30 16:01:49	2026-11-30 16:01:49
4114	1918	4	Pago de contado	0.00	53.39	2026-11-30 16:01:49	2026-11-30 16:01:49
4169	1946	55	dulces, galletas y confitería	90.98	0.00	2026-11-30 16:02:04	2026-11-30 16:02:04
4170	1946	4	Pago de contado	0.00	90.98	2026-11-30 16:02:04	2026-11-30 16:02:04
4228	1974	4	Efectivo de los cortes	624.56	0.00	2026-11-30 16:02:17	2026-11-30 16:02:17
4229	1974	81	Ventas de mercadería	0.00	624.56	2026-11-30 16:02:17	2026-11-30 16:02:17
4287	2002	55	pan de caja y pastelitos	52.18	0.00	2026-11-30 16:02:32	2026-11-30 16:02:32
4288	2002	4	Pago de contado	0.00	52.18	2026-11-30 16:02:32	2026-11-30 16:02:32
4343	2030	46	Retiro de la propietaria	800.00	0.00	2026-11-30 16:02:44	2026-11-30 16:02:44
4344	2030	4	Salida de efectivo	0.00	800.00	2026-11-30 16:02:44	2026-11-30 16:02:44
4402	2057	70	Bolsas y limpieza (parte de la tienda)	42.25	0.00	2026-11-30 16:02:56	2026-11-30 16:02:56
4403	2057	4	Pago de contado	0.00	42.25	2026-11-30 16:02:56	2026-11-30 16:02:56
3649	1698	67	Consumo de la tienda (10 %)	3.08	0.00	2026-11-30 15:58:57	2026-11-30 15:58:57
3650	1698	46	Consumo de la casa (90 %): retiro de la propietaria	27.67	0.00	2026-11-30 15:58:57	2026-11-30 15:58:57
3651	1698	4	Pago de contado del recibo completo	0.00	30.75	2026-11-30 15:58:57	2026-11-30 15:58:57
3700	1723	55	leche, queso, crema y yogur	325.67	0.00	2026-11-30 15:59:09	2026-11-30 15:59:09
3701	1723	4	Pago de contado	0.00	325.67	2026-11-30 15:59:09	2026-11-30 15:59:09
3746	1746	76	Cargo del banco	2.50	0.00	2026-11-30 15:59:20	2026-11-30 15:59:20
3747	1746	6	Débito en cuenta	0.00	2.50	2026-11-30 15:59:20	2026-11-30 15:59:20
3794	1768	67	Consumo de la tienda (10 %)	3.34	0.00	2026-11-30 15:59:32	2026-11-30 15:59:32
3795	1768	46	Consumo de la casa (90 %): retiro de la propietaria	30.10	0.00	2026-11-30 15:59:32	2026-11-30 15:59:32
3796	1768	4	Pago de contado del recibo completo	0.00	33.44	2026-11-30 15:59:32	2026-11-30 15:59:32
3838	1789	56	Flete	17.81	0.00	2026-11-30 15:59:43	2026-11-30 15:59:43
3839	1789	4	Pago de contado	0.00	17.81	2026-11-30 15:59:43	2026-11-30 15:59:43
3878	1809	55	pan dulce y quesadillas	50.42	0.00	2026-11-30 15:59:52	2026-11-30 15:59:52
3879	1809	4	Pago de contado	0.00	50.42	2026-11-30 15:59:52	2026-11-30 15:59:52
3919	1828	55	huevos (cajillas de 30)	148.43	0.00	2026-11-30 16:00:00	2026-11-30 16:00:00
3920	1828	4	Pago de contado	0.00	148.43	2026-11-30 16:00:00	2026-11-30 16:00:00
3960	1847	55	detergente, lejía y jabón de lavar	236.09	0.00	2026-11-30 16:00:09	2026-11-30 16:00:09
3961	1847	4	Pago de contado	0.00	236.09	2026-11-30 16:00:09	2026-11-30 16:00:09
3997	1865	4	Pago de contado	0.00	43.59	2026-11-30 16:00:19	2026-11-30 16:00:19
4025	1879	4	Pago de contado	0.00	69.01	2026-11-30 16:00:25	2026-11-30 16:00:25
4056	1893	83	\N	129.66	0.00	2026-11-30 16:00:32	2026-11-30 16:00:32
4057	1893	54	\N	0.00	129.66	2026-11-30 16:00:32	2026-11-30 16:00:32
4455	2083	55	boquitas	65.54	0.00	2026-11-30 16:03:10	2026-11-30 16:03:10
4456	2083	4	Pago de contado	0.00	65.54	2026-11-30 16:03:10	2026-11-30 16:03:10
4508	2108	55	tomate, cebolla, chile verde y plátano	107.33	0.00	2026-11-30 16:03:20	2026-11-30 16:03:20
4509	2108	4	Pago de contado	0.00	107.33	2026-11-30 16:03:20	2026-11-30 16:03:20
4552	2129	36	ISSS laboral y patronal	85.84	0.00	2026-11-30 16:03:31	2026-11-30 16:03:31
4553	2129	37	AFP laboral y patronal	130.82	0.00	2026-11-30 16:03:31	2026-11-30 16:03:31
4554	2129	6	Pago en línea	0.00	216.66	2026-11-30 16:03:31	2026-11-30 16:03:31
4593	2149	55	pan dulce y quesadillas	41.18	0.00	2026-11-30 16:03:40	2026-11-30 16:03:40
4594	2149	4	Pago de contado	0.00	41.18	2026-11-30 16:03:40	2026-11-30 16:03:40
4625	2165	55	pan dulce y quesadillas	54.76	0.00	2026-11-30 16:03:48	2026-11-30 16:03:48
4626	2165	4	Pago de contado	0.00	54.76	2026-11-30 16:03:48	2026-11-30 16:03:48
4658	2179	11	\N	0.00	7400.00	2026-11-30 16:03:55	2026-11-30 16:03:55
5335	2500	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	169.55	0.00	2026-11-30 16:25:16	2026-11-30 16:25:16
5336	2500	4	Pago de contado	0.00	169.55	2026-11-30 16:25:16	2026-11-30 16:25:16
5391	2528	70	Bolsas y papelería (parte de la tienda)	48.60	0.00	2026-11-30 16:25:34	2026-11-30 16:25:34
5392	2528	5	Pago con caja chica	0.00	48.60	2026-11-30 16:25:34	2026-11-30 16:25:34
5450	2556	4	Efectivo de los cortes	490.00	0.00	2026-11-30 16:25:52	2026-11-30 16:25:52
5451	2556	81	Ventas de mercadería	0.00	490.00	2026-11-30 16:25:52	2026-11-30 16:25:52
5509	2584	55	boquitas y galletas	116.79	0.00	2026-11-30 16:26:07	2026-11-30 16:26:07
5510	2584	4	Pago de contado	0.00	116.79	2026-11-30 16:26:07	2026-11-30 16:26:07
5565	2612	55	pan dulce y quesadillas	48.69	0.00	2026-11-30 16:26:21	2026-11-30 16:26:21
5566	2612	4	Pago de contado	0.00	48.69	2026-11-30 16:26:21	2026-11-30 16:26:21
5625	2640	55	dulces, galletas y confitería	87.55	0.00	2026-11-30 16:26:35	2026-11-30 16:26:35
5626	2640	4	Pago de contado	0.00	87.55	2026-11-30 16:26:35	2026-11-30 16:26:35
5683	2668	4	Reintegro	41.85	0.00	2026-11-30 16:26:50	2026-11-30 16:26:50
5684	2668	83	Pan vencido (10 % de lo comprado)	0.00	41.85	2026-11-30 16:26:50	2026-11-30 16:26:50
5742	2696	55	pan de caja y pastelitos	60.17	0.00	2026-11-30 16:27:05	2026-11-30 16:27:05
5743	2696	4	Pago de contado	0.00	60.17	2026-11-30 16:27:05	2026-11-30 16:27:05
5801	2724	55	leche, queso, crema y yogur	389.33	0.00	2026-11-30 16:27:21	2026-11-30 16:27:21
5802	2724	4	Pago de contado	0.00	389.33	2026-11-30 16:27:21	2026-11-30 16:27:21
5857	2752	5	Reposición	98.38	0.00	2026-11-30 16:27:36	2026-11-30 16:27:36
5858	2752	4	Salida de caja general	0.00	98.38	2026-11-30 16:27:36	2026-11-30 16:27:36
3652	1699	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	208.02	0.00	2026-11-30 15:58:57	2026-11-30 15:58:57
3653	1699	4	Pago de contado	0.00	208.02	2026-11-30 15:58:57	2026-11-30 15:58:57
3702	1724	4	Reintegro	42.24	0.00	2026-11-30 15:59:10	2026-11-30 15:59:10
3703	1724	83	Pan vencido (10 % de lo comprado)	0.00	42.24	2026-11-30 15:59:10	2026-11-30 15:59:10
3748	1747	59	2 sueldos de $408.80	817.60	0.00	2026-11-30 15:59:21	2026-11-30 15:59:21
3749	1747	36	ISSS laboral 3 %	0.00	24.52	2026-11-30 15:59:21	2026-11-30 15:59:21
3750	1747	37	AFP laboral 7.25 %	0.00	59.28	2026-11-30 15:59:21	2026-11-30 15:59:21
3751	1747	41	Sueldos netos por pagar	0.00	733.80	2026-11-30 15:59:21	2026-11-30 15:59:21
3797	1769	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	249.47	0.00	2026-11-30 15:59:32	2026-11-30 15:59:32
3798	1769	4	Pago de contado	0.00	249.47	2026-11-30 15:59:32	2026-11-30 15:59:32
3840	1790	4	Efectivo de los cortes	1093.63	0.00	2026-11-30 15:59:43	2026-11-30 15:59:43
3841	1790	81	Ventas de mercadería	0.00	1093.63	2026-11-30 15:59:43	2026-11-30 15:59:43
3880	1810	4	Efectivo de los cortes	836.65	0.00	2026-11-30 15:59:52	2026-11-30 15:59:52
3881	1810	81	Ventas de mercadería	0.00	836.65	2026-11-30 15:59:52	2026-11-30 15:59:52
3921	1829	55	boquitas	63.40	0.00	2026-11-30 16:00:00	2026-11-30 16:00:00
3922	1829	4	Pago de contado	0.00	63.40	2026-11-30 16:00:00	2026-11-30 16:00:00
3962	1848	4	Efectivo de los cortes	827.32	0.00	2026-11-30 16:00:10	2026-11-30 16:00:10
3963	1848	81	Ventas de mercadería	0.00	827.32	2026-11-30 16:00:10	2026-11-30 16:00:10
3998	1866	55	boquitas y galletas	115.26	0.00	2026-11-30 16:00:19	2026-11-30 16:00:19
3999	1866	4	Pago de contado	0.00	115.26	2026-11-30 16:00:19	2026-11-30 16:00:19
4026	1880	4	Efectivo de los cortes	708.13	0.00	2026-11-30 16:00:26	2026-11-30 16:00:26
4027	1880	81	Ventas de mercadería	0.00	708.13	2026-11-30 16:00:26	2026-11-30 16:00:26
4058	1894	11	Conteo físico	7400.00	0.00	2026-11-30 16:00:32	2026-11-30 16:00:32
4059	1894	54	\N	0.00	7400.00	2026-11-30 16:00:32	2026-11-30 16:00:32
4115	1919	55	Big Cola, Cifrut y Agua Cielo	125.67	0.00	2026-11-30 16:01:50	2026-11-30 16:01:50
4116	1919	4	Pago de contado	0.00	125.67	2026-11-30 16:01:50	2026-11-30 16:01:50
4171	1947	55	harina de maíz	164.53	0.00	2026-11-30 16:02:04	2026-11-30 16:02:04
4172	1947	4	Pago de contado	0.00	164.53	2026-11-30 16:02:04	2026-11-30 16:02:04
4230	1975	55	leche, queso, crema y yogur	381.95	0.00	2026-11-30 16:02:18	2026-11-30 16:02:18
4231	1975	4	Pago de contado	0.00	381.95	2026-11-30 16:02:18	2026-11-30 16:02:18
4289	2003	55	arroz, frijol, sal, azúcar y aceite	459.19	0.00	2026-11-30 16:02:32	2026-11-30 16:02:32
4290	2003	4	Pago de contado	0.00	459.19	2026-11-30 16:02:32	2026-11-30 16:02:32
4345	2031	6	Depósito con boleta	950.00	0.00	2026-11-30 16:02:44	2026-11-30 16:02:44
4346	2031	4	Salida de efectivo	0.00	950.00	2026-11-30 16:02:44	2026-11-30 16:02:44
4404	2058	55	pan de caja y pastelitos	54.17	0.00	2026-11-30 16:02:57	2026-11-30 16:02:57
4405	2058	4	Pago de contado	0.00	54.17	2026-11-30 16:02:57	2026-11-30 16:02:57
4457	2084	70	Bolsas y papelería (parte de la tienda)	49.31	0.00	2026-11-30 16:03:11	2026-11-30 16:03:11
4458	2084	4	Pago de contado	0.00	49.31	2026-11-30 16:03:11	2026-11-30 16:03:11
4510	2109	56	Flete	19.47	0.00	2026-11-30 16:03:21	2026-11-30 16:03:21
4511	2109	4	Pago de contado	0.00	19.47	2026-11-30 16:03:21	2026-11-30 16:03:21
4555	2130	55	Big Cola, Cifrut y Agua Cielo	101.97	0.00	2026-11-30 16:03:31	2026-11-30 16:03:31
4556	2130	4	Pago de contado	0.00	101.97	2026-11-30 16:03:31	2026-11-30 16:03:31
4595	2150	55	leche, queso, crema y yogur	394.08	0.00	2026-11-30 16:03:41	2026-11-30 16:03:41
4596	2150	4	Pago de contado	0.00	394.08	2026-11-30 16:03:41	2026-11-30 16:03:41
4627	2166	4	Efectivo de los cortes	857.76	0.00	2026-11-30 16:03:49	2026-11-30 16:03:49
4628	2166	81	Ventas de mercadería	0.00	857.76	2026-11-30 16:03:49	2026-11-30 16:03:49
4659	2180	54	\N	27264.13	0.00	2026-11-30 16:03:56	2026-11-30 16:03:56
4660	2180	55	\N	0.00	27264.13	2026-11-30 16:03:56	2026-11-30 16:03:56
5337	2501	55	jamón, salchichas y mortadela	190.91	0.00	2026-11-30 16:25:17	2026-11-30 16:25:17
5338	2501	4	Pago de contado	0.00	190.91	2026-11-30 16:25:17	2026-11-30 16:25:17
5393	2529	55	boquitas y galletas	130.11	0.00	2026-11-30 16:25:34	2026-11-30 16:25:34
5394	2529	4	Pago de contado	0.00	130.11	2026-11-30 16:25:34	2026-11-30 16:25:34
5452	2557	55	arroz, frijol, sal, azúcar y aceite	530.17	0.00	2026-11-30 16:25:53	2026-11-30 16:25:53
5453	2557	4	Pago de contado	0.00	530.17	2026-11-30 16:25:53	2026-11-30 16:25:53
5511	2585	55	tomate, cebolla, chile verde y plátano	95.02	0.00	2026-11-30 16:26:07	2026-11-30 16:26:07
5512	2585	4	Pago de contado	0.00	95.02	2026-11-30 16:26:07	2026-11-30 16:26:07
5567	2613	4	Efectivo de los cortes	1001.92	0.00	2026-11-30 16:26:21	2026-11-30 16:26:21
5568	2613	81	Ventas de mercadería	0.00	1001.92	2026-11-30 16:26:21	2026-11-30 16:26:21
5627	2641	67	Consumo de la tienda (10 %)	3.06	0.00	2026-11-30 16:26:35	2026-11-30 16:26:35
5628	2641	46	Consumo de la casa (90 %): retiro de la propietaria	27.56	0.00	2026-11-30 16:26:35	2026-11-30 16:26:35
5629	2641	4	Pago de contado del recibo completo	0.00	30.62	2026-11-30 16:26:35	2026-11-30 16:26:35
5685	2669	4	Efectivo de los cortes	731.94	0.00	2026-11-30 16:26:50	2026-11-30 16:26:50
5686	2669	81	Ventas de mercadería	0.00	731.94	2026-11-30 16:26:50	2026-11-30 16:26:50
5744	2697	55	tomate, cebolla, chile verde y plátano	104.76	0.00	2026-11-30 16:27:06	2026-11-30 16:27:06
5745	2697	4	Pago de contado	0.00	104.76	2026-11-30 16:27:06	2026-11-30 16:27:06
5803	2725	55	boquitas	54.10	0.00	2026-11-30 16:27:21	2026-11-30 16:27:21
5804	2725	4	Pago de contado	0.00	54.10	2026-11-30 16:27:21	2026-11-30 16:27:21
5859	2753	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	171.66	0.00	2026-11-30 16:27:37	2026-11-30 16:27:37
5860	2753	4	Pago de contado	0.00	171.66	2026-11-30 16:27:37	2026-11-30 16:27:37
3654	1700	55	jamón, salchichas y mortadela	213.47	0.00	2026-11-30 15:58:58	2026-11-30 15:58:58
3655	1700	4	Pago de contado	0.00	213.47	2026-11-30 15:58:58	2026-11-30 15:58:58
3704	1725	4	Efectivo de los cortes	763.00	0.00	2026-11-30 15:59:10	2026-11-30 15:59:10
3705	1725	81	Ventas de mercadería	0.00	763.00	2026-11-30 15:59:10	2026-11-30 15:59:10
3752	1748	65	Cuota patronal	132.86	0.00	2026-11-30 15:59:22	2026-11-30 15:59:22
3753	1748	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-30 15:59:22	2026-11-30 15:59:22
3754	1748	37	AFP patronal 8.75 %	0.00	71.54	2026-11-30 15:59:22	2026-11-30 15:59:22
3799	1770	55	jamón, salchichas y mortadela	205.66	0.00	2026-11-30 15:59:33	2026-11-30 15:59:33
3800	1770	4	Pago de contado	0.00	205.66	2026-11-30 15:59:33	2026-11-30 15:59:33
3842	1791	55	Big Cola, Cifrut y Agua Cielo	88.05	0.00	2026-11-30 15:59:44	2026-11-30 15:59:44
3843	1791	4	Pago de contado	0.00	88.05	2026-11-30 15:59:44	2026-11-30 15:59:44
3882	1811	46	Retiro de la propietaria	800.00	0.00	2026-11-30 15:59:53	2026-11-30 15:59:53
3883	1811	4	Salida de efectivo	0.00	800.00	2026-11-30 15:59:53	2026-11-30 15:59:53
3923	1830	66	Consumo de la tienda del mes anterior (60 %)	143.88	0.00	2026-11-30 16:00:01	2026-11-30 16:00:01
3924	1830	46	Consumo de la casa (40 %): retiro de la propietaria	95.92	0.00	2026-11-30 16:00:01	2026-11-30 16:00:01
3925	1830	4	Pago de contado del recibo completo	0.00	239.80	2026-11-30 16:00:01	2026-11-30 16:00:01
3964	1849	55	boquitas y galletas	112.50	0.00	2026-11-30 16:00:10	2026-11-30 16:00:10
3965	1849	4	Pago de contado	0.00	112.50	2026-11-30 16:00:10	2026-11-30 16:00:10
4000	1867	55	jamón, salchichas y mortadela	197.82	0.00	2026-11-30 16:00:19	2026-11-30 16:00:19
4001	1867	4	Pago de contado	0.00	197.82	2026-11-30 16:00:19	2026-11-30 16:00:19
4028	1881	46	Retiro de la propietaria	800.00	0.00	2026-11-30 16:00:26	2026-11-30 16:00:26
4029	1881	4	Salida de efectivo	0.00	800.00	2026-11-30 16:00:26	2026-11-30 16:00:26
4060	1895	4	Efectivo en caja	1541.33	0.00	2026-11-30 16:01:37	2026-11-30 16:01:37
4061	1895	6	Saldo en cuenta bancaria	2491.12	0.00	2026-11-30 16:01:37	2026-11-30 16:01:37
4062	1895	11	Mercadería según conteo inicial	7400.00	0.00	2026-11-30 16:01:37	2026-11-30 16:01:37
4063	1895	21	Estantes, vitrina, congelador y refrigeradora (costo de compra)	2070.00	0.00	2026-11-30 16:01:37	2026-11-30 16:01:37
4064	1895	26	Depreciación acumulada a la fecha	0.00	2014.00	2026-11-30 16:01:37	2026-11-30 16:01:37
4065	1895	41	Energía eléctrica de marzo por pagar (parte de la tienda)	0.00	149.01	2026-11-30 16:01:37	2026-11-30 16:01:37
4066	1895	46	Capital de la propietaria	0.00	11339.44	2026-11-30 16:01:37	2026-11-30 16:01:37
4117	1920	4	Efectivo de los cortes	1118.67	0.00	2026-11-30 16:01:50	2026-11-30 16:01:50
4118	1920	81	Ventas de mercadería	0.00	1118.67	2026-11-30 16:01:50	2026-11-30 16:01:50
4173	1948	55	champú, jabón de baño y pasta dental	133.81	0.00	2026-11-30 16:02:05	2026-11-30 16:02:05
4174	1948	4	Pago de contado	0.00	133.81	2026-11-30 16:02:05	2026-11-30 16:02:05
4232	1976	55	huevos (cajillas de 30)	176.05	0.00	2026-11-30 16:02:18	2026-11-30 16:02:18
4233	1976	4	Pago de contado	0.00	176.05	2026-11-30 16:02:18	2026-11-30 16:02:18
4291	2004	56	Flete	19.71	0.00	2026-11-30 16:02:33	2026-11-30 16:02:33
4292	2004	4	Pago de contado	0.00	19.71	2026-11-30 16:02:33	2026-11-30 16:02:33
4347	2032	76	Cargo del banco	2.50	0.00	2026-11-30 16:02:44	2026-11-30 16:02:44
4348	2032	6	Débito en cuenta	0.00	2.50	2026-11-30 16:02:44	2026-11-30 16:02:44
4406	2059	36	ISSS laboral y patronal	85.84	0.00	2026-11-30 16:02:58	2026-11-30 16:02:58
4407	2059	37	AFP laboral y patronal	130.82	0.00	2026-11-30 16:02:58	2026-11-30 16:02:58
4408	2059	6	Pago en línea	0.00	216.66	2026-11-30 16:02:58	2026-11-30 16:02:58
4459	2085	55	boquitas y galletas	111.59	0.00	2026-11-30 16:03:11	2026-11-30 16:03:11
4460	2085	4	Pago de contado	0.00	111.59	2026-11-30 16:03:11	2026-11-30 16:03:11
4512	2110	4	Efectivo de los cortes	540.37	0.00	2026-11-30 16:03:21	2026-11-30 16:03:21
4513	2110	81	Ventas de mercadería	0.00	540.37	2026-11-30 16:03:21	2026-11-30 16:03:21
4557	2131	4	Efectivo de los cortes	1134.02	0.00	2026-11-30 16:03:32	2026-11-30 16:03:32
4558	2131	81	Ventas de mercadería	0.00	1134.02	2026-11-30 16:03:32	2026-11-30 16:03:32
4597	2151	4	Reintegro	44.70	0.00	2026-11-30 16:03:41	2026-11-30 16:03:41
4598	2151	83	Pan vencido (10 % de lo comprado)	0.00	44.70	2026-11-30 16:03:41	2026-11-30 16:03:41
4629	2167	55	leche, queso, crema y yogur	382.98	0.00	2026-11-30 16:03:49	2026-11-30 16:03:49
4630	2167	4	Pago de contado	0.00	382.98	2026-11-30 16:03:49	2026-11-30 16:03:49
4661	2181	54	\N	301.32	0.00	2026-11-30 16:03:56	2026-11-30 16:03:56
4662	2181	56	\N	0.00	301.32	2026-11-30 16:03:56	2026-11-30 16:03:56
5339	2502	70	Bolsas y limpieza (parte de la tienda)	49.72	0.00	2026-11-30 16:25:18	2026-11-30 16:25:18
5340	2502	5	Pago con caja chica	0.00	49.72	2026-11-30 16:25:18	2026-11-30 16:25:18
5395	2530	55	jamón, salchichas y mortadela	180.06	0.00	2026-11-30 16:25:35	2026-11-30 16:25:35
5396	2530	4	Pago de contado	0.00	180.06	2026-11-30 16:25:35	2026-11-30 16:25:35
5454	2558	55	Big Cola, Cifrut y Agua Cielo	106.18	0.00	2026-11-30 16:25:53	2026-11-30 16:25:53
5455	2558	4	Pago de contado	0.00	106.18	2026-11-30 16:25:53	2026-11-30 16:25:53
5513	2586	55	café instantáneo	108.16	0.00	2026-11-30 16:26:08	2026-11-30 16:26:08
5514	2586	4	Pago de contado	0.00	108.16	2026-11-30 16:26:08	2026-11-30 16:26:08
5569	2614	55	leche, queso, crema y yogur	410.23	0.00	2026-11-30 16:26:21	2026-11-30 16:26:21
5570	2614	4	Pago de contado	0.00	410.23	2026-11-30 16:26:21	2026-11-30 16:26:21
5630	2642	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	176.33	0.00	2026-11-30 16:26:35	2026-11-30 16:26:35
5631	2642	4	Pago de contado	0.00	176.33	2026-11-30 16:26:35	2026-11-30 16:26:35
5687	2670	55	boquitas	52.49	0.00	2026-11-30 16:26:51	2026-11-30 16:26:51
5688	2670	4	Pago de contado	0.00	52.49	2026-11-30 16:26:51	2026-11-30 16:26:51
5746	2698	56	Flete	21.27	0.00	2026-11-30 16:27:06	2026-11-30 16:27:06
5747	2698	4	Pago de contado	0.00	21.27	2026-11-30 16:27:06	2026-11-30 16:27:06
5805	2726	55	detergente, lejía y jabón de lavar	248.83	0.00	2026-11-30 16:27:22	2026-11-30 16:27:22
5806	2726	4	Pago de contado	0.00	248.83	2026-11-30 16:27:22	2026-11-30 16:27:22
5861	2754	4	Efectivo de los cortes	1178.97	0.00	2026-11-30 16:27:37	2026-11-30 16:27:37
5862	2754	81	Ventas de mercadería	0.00	1178.97	2026-11-30 16:27:37	2026-11-30 16:27:37
3656	1701	70	Bolsas y limpieza (parte de la tienda)	44.67	0.00	2026-11-30 15:58:58	2026-11-30 15:58:58
3657	1701	4	Pago de contado	0.00	44.67	2026-11-30 15:58:58	2026-11-30 15:58:58
3706	1726	55	boquitas	59.13	0.00	2026-11-30 15:59:11	2026-11-30 15:59:11
3707	1726	4	Pago de contado	0.00	59.13	2026-11-30 15:59:11	2026-11-30 15:59:11
3755	1749	41	Sueldos pagados	733.80	0.00	2026-11-30 15:59:22	2026-11-30 15:59:22
3756	1749	6	Pago por transferencia	0.00	733.80	2026-11-30 15:59:22	2026-11-30 15:59:22
3801	1771	70	Bolsas y limpieza (parte de la tienda)	49.13	0.00	2026-11-30 15:59:33	2026-11-30 15:59:33
3802	1771	4	Pago de contado	0.00	49.13	2026-11-30 15:59:33	2026-11-30 15:59:33
3844	1792	55	huevos (cajillas de 30)	164.47	0.00	2026-11-30 15:59:44	2026-11-30 15:59:44
3845	1792	4	Pago de contado	0.00	164.47	2026-11-30 15:59:44	2026-11-30 15:59:44
3884	1812	6	Depósito con boleta	50.00	0.00	2026-11-30 15:59:53	2026-11-30 15:59:53
3885	1812	4	Salida de efectivo	0.00	50.00	2026-11-30 15:59:53	2026-11-30 15:59:53
3926	1831	55	boquitas y galletas	107.06	0.00	2026-11-30 16:00:01	2026-11-30 16:00:01
3927	1831	4	Pago de contado	0.00	107.06	2026-11-30 16:00:01	2026-11-30 16:00:01
3966	1850	55	tomate, cebolla, chile verde y plátano	121.89	0.00	2026-11-30 16:00:11	2026-11-30 16:00:11
3967	1850	4	Pago de contado	0.00	121.89	2026-11-30 16:00:11	2026-11-30 16:00:11
4002	1868	55	dulces, galletas y confitería	72.96	0.00	2026-11-30 16:00:20	2026-11-30 16:00:20
4003	1868	4	Pago de contado	0.00	72.96	2026-11-30 16:00:20	2026-11-30 16:00:20
4030	1882	6	Depósito con boleta	650.00	0.00	2026-11-30 16:00:27	2026-11-30 16:00:27
4031	1882	4	Salida de efectivo	0.00	650.00	2026-11-30 16:00:27	2026-11-30 16:00:27
4067	1896	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	190.77	0.00	2026-11-30 16:01:37	2026-11-30 16:01:37
4068	1896	4	Pago de contado	0.00	190.77	2026-11-30 16:01:37	2026-11-30 16:01:37
4119	1921	55	pan dulce y quesadillas	49.67	0.00	2026-11-30 16:01:51	2026-11-30 16:01:51
4120	1921	4	Pago de contado	0.00	49.67	2026-11-30 16:01:51	2026-11-30 16:01:51
4175	1949	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	233.00	0.00	2026-11-30 16:02:05	2026-11-30 16:02:05
4176	1949	4	Pago de contado	0.00	233.00	2026-11-30 16:02:05	2026-11-30 16:02:05
4234	1977	55	boquitas	54.86	0.00	2026-11-30 16:02:19	2026-11-30 16:02:19
4235	1977	4	Pago de contado	0.00	54.86	2026-11-30 16:02:19	2026-11-30 16:02:19
4293	2005	4	Efectivo de los cortes	1377.83	0.00	2026-11-30 16:02:33	2026-11-30 16:02:33
4294	2005	81	Ventas de mercadería	0.00	1377.83	2026-11-30 16:02:33	2026-11-30 16:02:33
4349	2033	59	2 sueldos de $408.80	817.60	0.00	2026-11-30 16:02:45	2026-11-30 16:02:45
4350	2033	36	ISSS laboral 3 %	0.00	24.52	2026-11-30 16:02:45	2026-11-30 16:02:45
4351	2033	37	AFP laboral 7.25 %	0.00	59.28	2026-11-30 16:02:45	2026-11-30 16:02:45
4352	2033	41	Sueldos netos por pagar	0.00	733.80	2026-11-30 16:02:45	2026-11-30 16:02:45
4409	2060	55	Big Cola, Cifrut y Agua Cielo	93.35	0.00	2026-11-30 16:02:59	2026-11-30 16:02:59
4410	2060	4	Pago de contado	0.00	93.35	2026-11-30 16:02:59	2026-11-30 16:02:59
4461	2086	55	jamón, salchichas y mortadela	173.68	0.00	2026-11-30 16:03:11	2026-11-30 16:03:11
4462	2086	4	Pago de contado	0.00	173.68	2026-11-30 16:03:11	2026-11-30 16:03:11
4514	2111	55	arroz, frijol, sal, azúcar y aceite	458.13	0.00	2026-11-30 16:03:22	2026-11-30 16:03:22
4515	2111	4	Pago de contado	0.00	458.13	2026-11-30 16:03:22	2026-11-30 16:03:22
4559	2132	55	pan dulce y quesadillas	46.55	0.00	2026-11-30 16:03:33	2026-11-30 16:03:33
4560	2132	4	Pago de contado	0.00	46.55	2026-11-30 16:03:33	2026-11-30 16:03:33
4599	2152	4	Efectivo de los cortes	899.89	0.00	2026-11-30 16:03:42	2026-11-30 16:03:42
4600	2152	81	Ventas de mercadería	0.00	899.89	2026-11-30 16:03:42	2026-11-30 16:03:42
4631	2168	55	boquitas	65.83	0.00	2026-11-30 16:03:50	2026-11-30 16:03:50
4632	2168	4	Pago de contado	0.00	65.83	2026-11-30 16:03:50	2026-11-30 16:03:50
4663	2182	83	\N	170.70	0.00	2026-11-30 16:03:57	2026-11-30 16:03:57
4664	2182	54	\N	0.00	170.70	2026-11-30 16:03:57	2026-11-30 16:03:57
5341	2503	55	pan de caja y pastelitos	50.38	0.00	2026-11-30 16:25:19	2026-11-30 16:25:19
5342	2503	4	Pago de contado	0.00	50.38	2026-11-30 16:25:19	2026-11-30 16:25:19
5397	2531	55	dulces, galletas y confitería	88.41	0.00	2026-11-30 16:25:36	2026-11-30 16:25:36
5398	2531	4	Pago de contado	0.00	88.41	2026-11-30 16:25:36	2026-11-30 16:25:36
5456	2559	56	Flete	20.60	0.00	2026-11-30 16:25:54	2026-11-30 16:25:54
5457	2559	4	Pago de contado	0.00	20.60	2026-11-30 16:25:54	2026-11-30 16:25:54
5515	2587	56	Flete	15.82	0.00	2026-11-30 16:26:08	2026-11-30 16:26:08
5516	2587	4	Pago de contado	0.00	15.82	2026-11-30 16:26:08	2026-11-30 16:26:08
5571	2615	55	boquitas	69.67	0.00	2026-11-30 16:26:22	2026-11-30 16:26:22
5572	2615	4	Pago de contado	0.00	69.67	2026-11-30 16:26:22	2026-11-30 16:26:22
5632	2643	55	jamón, salchichas y mortadela	200.55	0.00	2026-11-30 16:26:36	2026-11-30 16:26:36
5633	2643	4	Pago de contado	0.00	200.55	2026-11-30 16:26:36	2026-11-30 16:26:36
5689	2671	70	Bolsas y papelería (parte de la tienda)	44.06	0.00	2026-11-30 16:26:51	2026-11-30 16:26:51
5690	2671	5	Pago con caja chica	0.00	44.06	2026-11-30 16:26:51	2026-11-30 16:26:51
5748	2699	4	Efectivo de los cortes	626.57	0.00	2026-11-30 16:27:07	2026-11-30 16:27:07
5749	2699	81	Ventas de mercadería	0.00	626.57	2026-11-30 16:27:07	2026-11-30 16:27:07
5807	2727	4	Efectivo de los cortes	846.98	0.00	2026-11-30 16:27:23	2026-11-30 16:27:23
5808	2727	81	Ventas de mercadería	0.00	846.98	2026-11-30 16:27:23	2026-11-30 16:27:23
5863	2755	55	pan de caja y pastelitos	62.31	0.00	2026-11-30 16:27:38	2026-11-30 16:27:38
5864	2755	4	Pago de contado	0.00	62.31	2026-11-30 16:27:38	2026-11-30 16:27:38
3658	1702	55	pan de caja y pastelitos	57.28	0.00	2026-11-30 15:58:59	2026-11-30 15:58:59
3659	1702	4	Pago de contado	0.00	57.28	2026-11-30 15:58:59	2026-11-30 15:58:59
3708	1727	70	Bolsas y papelería (parte de la tienda)	49.85	0.00	2026-11-30 15:59:11	2026-11-30 15:59:11
3709	1727	4	Pago de contado	0.00	49.85	2026-11-30 15:59:11	2026-11-30 15:59:11
3757	1750	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	171.64	0.00	2026-11-30 15:59:23	2026-11-30 15:59:23
3758	1750	4	Pago de contado	0.00	171.64	2026-11-30 15:59:23	2026-11-30 15:59:23
3803	1772	55	pan de caja y pastelitos	57.07	0.00	2026-11-30 15:59:34	2026-11-30 15:59:34
3804	1772	4	Pago de contado	0.00	57.07	2026-11-30 15:59:34	2026-11-30 15:59:34
3846	1793	55	pan dulce y quesadillas	46.18	0.00	2026-11-30 15:59:45	2026-11-30 15:59:45
3847	1793	4	Pago de contado	0.00	46.18	2026-11-30 15:59:45	2026-11-30 15:59:45
3886	1813	76	Cargo del banco	2.50	0.00	2026-11-30 15:59:53	2026-11-30 15:59:53
3887	1813	6	Débito en cuenta	0.00	2.50	2026-11-30 15:59:53	2026-11-30 15:59:53
3928	1832	4	Efectivo de los cortes	896.93	0.00	2026-11-30 16:00:02	2026-11-30 16:00:02
3929	1832	81	Ventas de mercadería	0.00	896.93	2026-11-30 16:00:02	2026-11-30 16:00:02
3968	1851	55	café instantáneo	109.17	0.00	2026-11-30 16:00:11	2026-11-30 16:00:11
3969	1851	4	Pago de contado	0.00	109.17	2026-11-30 16:00:11	2026-11-30 16:00:11
4004	1869	55	harina de maíz	181.85	0.00	2026-11-30 16:00:21	2026-11-30 16:00:21
4005	1869	4	Pago de contado	0.00	181.85	2026-11-30 16:00:21	2026-11-30 16:00:21
4032	1883	76	Cargo del banco	2.50	0.00	2026-11-30 16:00:27	2026-11-30 16:00:27
4033	1883	6	Débito en cuenta	0.00	2.50	2026-11-30 16:00:27	2026-11-30 16:00:27
4121	1922	55	huevos (cajillas de 30)	186.03	0.00	2026-11-30 16:01:51	2026-11-30 16:01:51
4122	1922	4	Pago de contado	0.00	186.03	2026-11-30 16:01:51	2026-11-30 16:01:51
4177	1950	4	Efectivo de los cortes	1043.89	0.00	2026-11-30 16:02:06	2026-11-30 16:02:06
4178	1950	81	Ventas de mercadería	0.00	1043.89	2026-11-30 16:02:06	2026-11-30 16:02:06
4236	1978	66	Consumo de la tienda del mes anterior (60 %)	151.74	0.00	2026-11-30 16:02:20	2026-11-30 16:02:20
4237	1978	46	Consumo de la casa (40 %): retiro de la propietaria	101.16	0.00	2026-11-30 16:02:20	2026-11-30 16:02:20
4238	1978	4	Pago de contado del recibo completo	0.00	252.90	2026-11-30 16:02:20	2026-11-30 16:02:20
4295	2006	55	Big Cola, Cifrut y Agua Cielo	114.61	0.00	2026-11-30 16:02:33	2026-11-30 16:02:33
4296	2006	4	Pago de contado	0.00	114.61	2026-11-30 16:02:33	2026-11-30 16:02:33
4353	2034	65	Cuota patronal	132.86	0.00	2026-11-30 16:02:46	2026-11-30 16:02:46
4354	2034	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-30 16:02:46	2026-11-30 16:02:46
4355	2034	37	AFP patronal 8.75 %	0.00	71.54	2026-11-30 16:02:46	2026-11-30 16:02:46
4411	2061	4	Efectivo de los cortes	1024.36	0.00	2026-11-30 16:03:00	2026-11-30 16:03:00
4412	2061	81	Ventas de mercadería	0.00	1024.36	2026-11-30 16:03:00	2026-11-30 16:03:00
4463	2087	55	dulces, galletas y confitería	68.59	0.00	2026-11-30 16:03:12	2026-11-30 16:03:12
4464	2087	4	Pago de contado	0.00	68.59	2026-11-30 16:03:12	2026-11-30 16:03:12
4516	2112	55	Big Cola, Cifrut y Agua Cielo	87.09	0.00	2026-11-30 16:03:22	2026-11-30 16:03:22
4517	2112	4	Pago de contado	0.00	87.09	2026-11-30 16:03:22	2026-11-30 16:03:22
4561	2133	55	huevos (cajillas de 30)	165.65	0.00	2026-11-30 16:03:33	2026-11-30 16:03:33
4562	2133	4	Pago de contado	0.00	165.65	2026-11-30 16:03:33	2026-11-30 16:03:33
4601	2153	55	boquitas	50.06	0.00	2026-11-30 16:03:42	2026-11-30 16:03:42
4602	2153	4	Pago de contado	0.00	50.06	2026-11-30 16:03:42	2026-11-30 16:03:42
4633	2169	4	Efectivo de los cortes	654.81	0.00	2026-11-30 16:03:50	2026-11-30 16:03:50
4634	2169	81	Ventas de mercadería	0.00	654.81	2026-11-30 16:03:50	2026-11-30 16:03:50
4665	2183	11	Conteo físico	7600.00	0.00	2026-11-30 16:03:57	2026-11-30 16:03:57
4666	2183	54	\N	0.00	7600.00	2026-11-30 16:03:57	2026-11-30 16:03:57
5343	2504	55	Big Cola, Cifrut y Agua Cielo	125.32	0.00	2026-11-30 16:25:19	2026-11-30 16:25:19
5344	2504	4	Pago de contado	0.00	125.32	2026-11-30 16:25:19	2026-11-30 16:25:19
5399	2532	55	harina de maíz	186.03	0.00	2026-11-30 16:25:36	2026-11-30 16:25:36
5400	2532	4	Pago de contado	0.00	186.03	2026-11-30 16:25:36	2026-11-30 16:25:36
5458	2560	55	pan dulce y quesadillas	43.25	0.00	2026-11-30 16:25:55	2026-11-30 16:25:55
5459	2560	4	Pago de contado	0.00	43.25	2026-11-30 16:25:55	2026-11-30 16:25:55
5517	2588	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	249.81	0.00	2026-11-30 16:26:09	2026-11-30 16:26:09
5518	2588	4	Pago de contado	0.00	249.81	2026-11-30 16:26:09	2026-11-30 16:26:09
5573	2616	4	Efectivo de los cortes	602.06	0.00	2026-11-30 16:26:23	2026-11-30 16:26:23
5574	2616	81	Ventas de mercadería	0.00	602.06	2026-11-30 16:26:23	2026-11-30 16:26:23
5634	2644	70	Bolsas y limpieza (parte de la tienda)	51.76	0.00	2026-11-30 16:26:36	2026-11-30 16:26:36
5635	2644	5	Pago con caja chica	0.00	51.76	2026-11-30 16:26:36	2026-11-30 16:26:36
5691	2672	55	boquitas y galletas	116.01	0.00	2026-11-30 16:26:52	2026-11-30 16:26:52
5692	2672	4	Pago de contado	0.00	116.01	2026-11-30 16:26:52	2026-11-30 16:26:52
5750	2700	55	arroz, frijol, sal, azúcar y aceite	281.68	0.00	2026-11-30 16:27:07	2026-11-30 16:27:07
5751	2700	4	Pago de contado	0.00	281.68	2026-11-30 16:27:07	2026-11-30 16:27:07
5809	2728	55	boquitas y galletas	110.75	0.00	2026-11-30 16:27:23	2026-11-30 16:27:23
5810	2728	4	Pago de contado	0.00	110.75	2026-11-30 16:27:23	2026-11-30 16:27:23
5865	2756	55	huevos (cajillas de 30)	152.71	0.00	2026-11-30 16:27:39	2026-11-30 16:27:39
5866	2756	4	Pago de contado	0.00	152.71	2026-11-30 16:27:39	2026-11-30 16:27:39
3660	1703	55	Big Cola, Cifrut y Agua Cielo	120.31	0.00	2026-11-30 15:58:59	2026-11-30 15:58:59
3661	1703	4	Pago de contado	0.00	120.31	2026-11-30 15:58:59	2026-11-30 15:58:59
3710	1728	55	boquitas y galletas	115.76	0.00	2026-11-30 15:59:11	2026-11-30 15:59:11
3711	1728	4	Pago de contado	0.00	115.76	2026-11-30 15:59:11	2026-11-30 15:59:11
3759	1751	55	pan de caja y pastelitos	50.75	0.00	2026-11-30 15:59:23	2026-11-30 15:59:23
3760	1751	4	Pago de contado	0.00	50.75	2026-11-30 15:59:23	2026-11-30 15:59:23
3805	1773	36	ISSS laboral y patronal	85.84	0.00	2026-11-30 15:59:34	2026-11-30 15:59:34
3806	1773	37	AFP laboral y patronal	130.82	0.00	2026-11-30 15:59:34	2026-11-30 15:59:34
3807	1773	6	Pago en línea	0.00	216.66	2026-11-30 15:59:34	2026-11-30 15:59:34
3848	1794	55	leche, queso, crema y yogur	352.79	0.00	2026-11-30 15:59:45	2026-11-30 15:59:45
3849	1794	4	Pago de contado	0.00	352.79	2026-11-30 15:59:45	2026-11-30 15:59:45
4123	1923	55	leche, queso, crema y yogur	324.16	0.00	2026-11-30 16:01:52	2026-11-30 16:01:52
4124	1923	4	Pago de contado	0.00	324.16	2026-11-30 16:01:52	2026-11-30 16:01:52
4179	1951	55	pan de caja y pastelitos	67.22	0.00	2026-11-30 16:02:06	2026-11-30 16:02:06
4180	1951	4	Pago de contado	0.00	67.22	2026-11-30 16:02:06	2026-11-30 16:02:06
4239	1979	55	boquitas y galletas	138.34	0.00	2026-11-30 16:02:20	2026-11-30 16:02:20
4240	1979	4	Pago de contado	0.00	138.34	2026-11-30 16:02:20	2026-11-30 16:02:20
4297	2007	55	huevos (cajillas de 30)	145.41	0.00	2026-11-30 16:02:34	2026-11-30 16:02:34
4298	2007	4	Pago de contado	0.00	145.41	2026-11-30 16:02:34	2026-11-30 16:02:34
4356	2035	41	Sueldos pagados	733.80	0.00	2026-11-30 16:02:46	2026-11-30 16:02:46
3888	1814	59	2 sueldos de $408.80	817.60	0.00	2026-11-30 15:59:54	2026-11-30 15:59:54
3889	1814	36	ISSS laboral 3 %	0.00	24.52	2026-11-30 15:59:54	2026-11-30 15:59:54
4357	2035	6	Pago por transferencia	0.00	733.80	2026-11-30 16:02:46	2026-11-30 16:02:46
4413	2062	55	pan dulce y quesadillas	51.65	0.00	2026-11-30 16:03:00	2026-11-30 16:03:00
4414	2062	4	Pago de contado	0.00	51.65	2026-11-30 16:03:00	2026-11-30 16:03:00
4465	2088	55	harina de maíz	175.37	0.00	2026-11-30 16:03:12	2026-11-30 16:03:12
4466	2088	4	Pago de contado	0.00	175.37	2026-11-30 16:03:12	2026-11-30 16:03:12
4518	2113	56	Flete	21.57	0.00	2026-11-30 16:03:22	2026-11-30 16:03:22
4519	2113	4	Pago de contado	0.00	21.57	2026-11-30 16:03:22	2026-11-30 16:03:22
4563	2134	55	leche, queso, crema y yogur	323.85	0.00	2026-11-30 16:03:34	2026-11-30 16:03:34
4564	2134	4	Pago de contado	0.00	323.85	2026-11-30 16:03:34	2026-11-30 16:03:34
4603	2154	70	Bolsas y papelería (parte de la tienda)	44.09	0.00	2026-11-30 16:03:43	2026-11-30 16:03:43
4604	2154	4	Pago de contado	0.00	44.09	2026-11-30 16:03:43	2026-11-30 16:03:43
4635	2170	46	Retiro de la propietaria	800.00	0.00	2026-11-30 16:03:51	2026-11-30 16:03:51
4636	2170	4	Salida de efectivo	0.00	800.00	2026-11-30 16:03:51	2026-11-30 16:03:51
5345	2505	4	Efectivo de los cortes	1239.42	0.00	2026-11-30 16:25:20	2026-11-30 16:25:20
3890	1814	37	AFP laboral 7.25 %	0.00	59.28	2026-11-30 15:59:54	2026-11-30 15:59:54
3891	1814	41	Sueldos netos por pagar	0.00	733.80	2026-11-30 15:59:54	2026-11-30 15:59:54
5346	2505	81	Ventas de mercadería	0.00	1239.42	2026-11-30 16:25:20	2026-11-30 16:25:20
5401	2533	55	champú, jabón de baño y pasta dental	147.08	0.00	2026-11-30 16:25:38	2026-11-30 16:25:38
5402	2533	4	Pago de contado	0.00	147.08	2026-11-30 16:25:38	2026-11-30 16:25:38
5460	2561	4	Efectivo de los cortes	518.07	0.00	2026-11-30 16:25:55	2026-11-30 16:25:55
5461	2561	81	Ventas de mercadería	0.00	518.07	2026-11-30 16:25:55	2026-11-30 16:25:55
5519	2589	55	pan de caja y pastelitos	61.39	0.00	2026-11-30 16:26:09	2026-11-30 16:26:09
5520	2589	4	Pago de contado	0.00	61.39	2026-11-30 16:26:09	2026-11-30 16:26:09
5575	2617	46	Retiro de la propietaria	800.00	0.00	2026-11-30 16:26:23	2026-11-30 16:26:23
5576	2617	4	Salida de efectivo	0.00	800.00	2026-11-30 16:26:23	2026-11-30 16:26:23
5636	2645	55	pan de caja y pastelitos	66.86	0.00	2026-11-30 16:26:37	2026-11-30 16:26:37
5637	2645	4	Pago de contado	0.00	66.86	2026-11-30 16:26:37	2026-11-30 16:26:37
5693	2673	55	jamón, salchichas y mortadela	203.85	0.00	2026-11-30 16:26:52	2026-11-30 16:26:52
3930	1833	55	harina de maíz	168.39	0.00	2026-11-30 16:00:02	2026-11-30 16:00:02
3931	1833	4	Pago de contado	0.00	168.39	2026-11-30 16:00:02	2026-11-30 16:00:02
5694	2673	4	Pago de contado	0.00	203.85	2026-11-30 16:26:52	2026-11-30 16:26:52
5752	2701	55	Big Cola, Cifrut y Agua Cielo	110.11	0.00	2026-11-30 16:27:08	2026-11-30 16:27:08
5753	2701	4	Pago de contado	0.00	110.11	2026-11-30 16:27:08	2026-11-30 16:27:08
5811	2729	55	tomate, cebolla, chile verde y plátano	109.08	0.00	2026-11-30 16:27:24	2026-11-30 16:27:24
5812	2729	4	Pago de contado	0.00	109.08	2026-11-30 16:27:24	2026-11-30 16:27:24
5867	2757	55	artículos varios (2 productos)	9.57	0.00	2026-11-30 16:27:39	2026-11-30 16:27:39
5868	2757	4	Pago de contado	0.00	9.57	2026-11-30 16:27:39	2026-11-30 16:27:39
3970	1852	56	Flete	21.07	0.00	2026-11-30 16:00:12	2026-11-30 16:00:12
3971	1852	4	Pago de contado	0.00	21.07	2026-11-30 16:00:12	2026-11-30 16:00:12
4006	1870	55	champú, jabón de baño y pasta dental	123.14	0.00	2026-11-30 16:00:21	2026-11-30 16:00:21
4007	1870	4	Pago de contado	0.00	123.14	2026-11-30 16:00:21	2026-11-30 16:00:21
4034	1884	59	2 sueldos de $408.80	817.60	0.00	2026-11-30 16:00:28	2026-11-30 16:00:28
4035	1884	36	ISSS laboral 3 %	0.00	24.52	2026-11-30 16:00:28	2026-11-30 16:00:28
4036	1884	37	AFP laboral 7.25 %	0.00	59.28	2026-11-30 16:00:28	2026-11-30 16:00:28
4037	1884	41	Sueldos netos por pagar	0.00	733.80	2026-11-30 16:00:28	2026-11-30 16:00:28
4125	1924	55	boquitas	62.90	0.00	2026-11-30 16:01:53	2026-11-30 16:01:53
4126	1924	4	Pago de contado	0.00	62.90	2026-11-30 16:01:53	2026-11-30 16:01:53
4181	1952	55	huevos (cajillas de 30)	151.97	0.00	2026-11-30 16:02:07	2026-11-30 16:02:07
4182	1952	4	Pago de contado	0.00	151.97	2026-11-30 16:02:07	2026-11-30 16:02:07
4241	1980	4	Efectivo de los cortes	758.01	0.00	2026-11-30 16:02:20	2026-11-30 16:02:20
4242	1980	81	Ventas de mercadería	0.00	758.01	2026-11-30 16:02:20	2026-11-30 16:02:20
4299	2008	55	pan dulce y quesadillas	40.11	0.00	2026-11-30 16:02:34	2026-11-30 16:02:34
4300	2008	4	Pago de contado	0.00	40.11	2026-11-30 16:02:34	2026-11-30 16:02:34
4358	2036	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	143.65	0.00	2026-11-30 16:02:47	2026-11-30 16:02:47
4359	2036	4	Pago de contado	0.00	143.65	2026-11-30 16:02:47	2026-11-30 16:02:47
4415	2063	55	huevos (cajillas de 30)	155.81	0.00	2026-11-30 16:03:01	2026-11-30 16:03:01
4416	2063	4	Pago de contado	0.00	155.81	2026-11-30 16:03:01	2026-11-30 16:03:01
4467	2089	55	champú, jabón de baño y pasta dental	150.66	0.00	2026-11-30 16:03:12	2026-11-30 16:03:12
4468	2089	4	Pago de contado	0.00	150.66	2026-11-30 16:03:12	2026-11-30 16:03:12
4520	2114	55	pan dulce y quesadillas	54.75	0.00	2026-11-30 16:03:23	2026-11-30 16:03:23
4521	2114	4	Pago de contado	0.00	54.75	2026-11-30 16:03:23	2026-11-30 16:03:23
4565	2135	55	boquitas	66.63	0.00	2026-11-30 16:03:34	2026-11-30 16:03:34
4566	2135	4	Pago de contado	0.00	66.63	2026-11-30 16:03:34	2026-11-30 16:03:34
4605	2155	55	boquitas y galletas	109.15	0.00	2026-11-30 16:03:43	2026-11-30 16:03:43
4606	2155	4	Pago de contado	0.00	109.15	2026-11-30 16:03:43	2026-11-30 16:03:43
4637	2171	6	Depósito con boleta	650.00	0.00	2026-11-30 16:03:52	2026-11-30 16:03:52
4638	2171	4	Salida de efectivo	0.00	650.00	2026-11-30 16:03:52	2026-11-30 16:03:52
5347	2506	55	pan dulce y quesadillas	40.52	0.00	2026-11-30 16:25:20	2026-11-30 16:25:20
3662	1704	4	Efectivo de los cortes	1219.68	0.00	2026-11-30 15:59:00	2026-11-30 15:59:00
3663	1704	81	Ventas de mercadería	0.00	1219.68	2026-11-30 15:59:00	2026-11-30 15:59:00
5348	2506	4	Pago de contado	0.00	40.52	2026-11-30 16:25:20	2026-11-30 16:25:20
5403	2534	5	Reposición	98.32	0.00	2026-11-30 16:25:39	2026-11-30 16:25:39
5404	2534	4	Salida de caja general	0.00	98.32	2026-11-30 16:25:39	2026-11-30 16:25:39
5462	2562	55	leche, queso, crema y yogur	388.22	0.00	2026-11-30 16:25:55	2026-11-30 16:25:55
5463	2562	4	Pago de contado	0.00	388.22	2026-11-30 16:25:55	2026-11-30 16:25:55
5521	2590	55	arroz, frijol, sal, azúcar y aceite	502.21	0.00	2026-11-30 16:26:09	2026-11-30 16:26:09
5522	2590	4	Pago de contado	0.00	502.21	2026-11-30 16:26:09	2026-11-30 16:26:09
5577	2618	6	Depósito con boleta	250.00	0.00	2026-11-30 16:26:24	2026-11-30 16:26:24
5578	2618	4	Salida de efectivo	0.00	250.00	2026-11-30 16:26:24	2026-11-30 16:26:24
5638	2646	36	ISSS laboral y patronal	85.84	0.00	2026-11-30 16:26:37	2026-11-30 16:26:37
5639	2646	37	AFP laboral y patronal	130.82	0.00	2026-11-30 16:26:37	2026-11-30 16:26:37
5640	2646	6	Pago en línea	0.00	216.66	2026-11-30 16:26:37	2026-11-30 16:26:37
5695	2674	55	dulces, galletas y confitería	81.98	0.00	2026-11-30 16:26:53	2026-11-30 16:26:53
5696	2674	4	Pago de contado	0.00	81.98	2026-11-30 16:26:53	2026-11-30 16:26:53
5754	2702	56	Flete	18.61	0.00	2026-11-30 16:27:08	2026-11-30 16:27:08
5755	2702	4	Pago de contado	0.00	18.61	2026-11-30 16:27:08	2026-11-30 16:27:08
5813	2730	55	café instantáneo	104.05	0.00	2026-11-30 16:27:25	2026-11-30 16:27:25
5814	2730	4	Pago de contado	0.00	104.05	2026-11-30 16:27:25	2026-11-30 16:27:25
5869	2758	55	Big Cola, Cifrut y Agua Cielo	132.83	0.00	2026-11-30 16:27:40	2026-11-30 16:27:40
5870	2758	4	Pago de contado	0.00	132.83	2026-11-30 16:27:40	2026-11-30 16:27:40
3712	1729	55	jamón, salchichas y mortadela	193.71	0.00	2026-11-30 15:59:12	2026-11-30 15:59:12
3713	1729	4	Pago de contado	0.00	193.71	2026-11-30 15:59:12	2026-11-30 15:59:12
3761	1752	55	tomate, cebolla, chile verde y plátano	91.64	0.00	2026-11-30 15:59:24	2026-11-30 15:59:24
3762	1752	4	Pago de contado	0.00	91.64	2026-11-30 15:59:24	2026-11-30 15:59:24
3808	1774	55	Big Cola, Cifrut y Agua Cielo	89.33	0.00	2026-11-30 15:59:35	2026-11-30 15:59:35
3809	1774	4	Pago de contado	0.00	89.33	2026-11-30 15:59:35	2026-11-30 15:59:35
3850	1795	4	Reintegro	42.06	0.00	2026-11-30 15:59:46	2026-11-30 15:59:46
3851	1795	83	Pan vencido (10 % de lo comprado)	0.00	42.06	2026-11-30 15:59:46	2026-11-30 15:59:46
3892	1815	65	Cuota patronal	132.86	0.00	2026-11-30 15:59:54	2026-11-30 15:59:54
3893	1815	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-30 15:59:54	2026-11-30 15:59:54
3894	1815	37	AFP patronal 8.75 %	0.00	71.54	2026-11-30 15:59:54	2026-11-30 15:59:54
3932	1834	55	dulces, galletas y confitería	67.80	0.00	2026-11-30 16:00:03	2026-11-30 16:00:03
3933	1834	4	Pago de contado	0.00	67.80	2026-11-30 16:00:03	2026-11-30 16:00:03
3972	1853	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	241.15	0.00	2026-11-30 16:00:13	2026-11-30 16:00:13
3973	1853	4	Pago de contado	0.00	241.15	2026-11-30 16:00:13	2026-11-30 16:00:13
4008	1871	55	Coca-Cola, Fanta, Agua Cristal y otras bebidas	126.67	0.00	2026-11-30 16:00:21	2026-11-30 16:00:21
4009	1871	4	Pago de contado	0.00	126.67	2026-11-30 16:00:21	2026-11-30 16:00:21
4038	1885	65	Cuota patronal	132.86	0.00	2026-11-30 16:00:28	2026-11-30 16:00:28
4039	1885	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-30 16:00:28	2026-11-30 16:00:28
4040	1885	37	AFP patronal 8.75 %	0.00	71.54	2026-11-30 16:00:28	2026-11-30 16:00:28
\.


--
-- Data for Name: empresas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.empresas (id, nombre, nombre_comercial, nit, nrc, giro, clasificacion, tamano, direccion, telefono, tasa_iva, created_at, updated_at) FROM stdin;
1	Ana Lilian León de Martínez	Tienda Lilian	01704281-9	\N	venta al por menor de productos necesarios del hogar	comercial	micro	4ta Etapa, Pol. D68, Senda Buganvilias, Casa 50, Ciudad Pacífica, San Miguel, El Salvador	7944-6660	13.00	2026-11-29 21:32:11	2026-11-30 16:03:09
\.


--
-- Data for Name: evidenciables; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.evidenciables (id, evidencia_id, evidenciable_type, evidenciable_id, campo, created_at, updated_at) FROM stdin;
1	2	partida	2763		2026-11-30 16:29:59	2026-11-30 16:29:59
2	4	empresa	1	estados_financieros	2026-11-30 16:29:59	2026-11-30 16:29:59
3	5	empresa	1	estados_financieros	2026-11-30 16:30:00	2026-11-30 16:30:00
4	3	decision	1		2026-11-30 16:30:00	2026-11-30 16:30:00
5	3	alternativa	1	inversion	2026-11-30 16:30:00	2026-11-30 16:30:00
6	3	alternativa	1	vida_util	2026-11-30 16:30:01	2026-11-30 16:30:01
7	3	alternativa	1	valor_salvamento	2026-11-30 16:30:01	2026-11-30 16:30:01
8	3	alternativa	1	beneficio_anual	2026-11-30 16:30:01	2026-11-30 16:30:01
9	3	alternativa	2	inversion	2026-11-30 16:30:01	2026-11-30 16:30:01
10	3	alternativa	2	vida_util	2026-11-30 16:30:02	2026-11-30 16:30:02
11	3	alternativa	2	valor_salvamento	2026-11-30 16:30:03	2026-11-30 16:30:03
12	3	alternativa	2	beneficio_anual	2026-11-30 16:30:03	2026-11-30 16:30:03
13	3	alternativa	3	inversion	2026-11-30 16:30:03	2026-11-30 16:30:03
14	3	alternativa	3	vida_util	2026-11-30 16:30:04	2026-11-30 16:30:04
15	3	alternativa	3	valor_salvamento	2026-11-30 16:30:04	2026-11-30 16:30:04
16	3	alternativa	3	beneficio_anual	2026-11-30 16:30:04	2026-11-30 16:30:04
17	3	costeo	4		2026-11-30 16:30:05	2026-11-30 16:30:05
18	3	costeo	5		2026-11-30 16:30:05	2026-11-30 16:30:05
19	3	costeo	6		2026-11-30 16:30:05	2026-11-30 16:30:05
20	7	partida	2749		2026-11-30 16:40:50	2026-11-30 16:40:50
21	8	partida	2741		2026-11-30 16:40:50	2026-11-30 16:40:50
22	9	partida	2740		2026-11-30 16:40:50	2026-11-30 16:40:50
23	10	partida	2763		2026-11-30 16:40:50	2026-11-30 16:40:50
24	11	partida	2757		2026-11-30 16:40:50	2026-11-30 16:40:50
25	12	partida	2735		2026-11-30 16:40:50	2026-11-30 16:40:50
26	13	partida	2748		2026-11-30 16:40:50	2026-11-30 16:40:50
27	14	partida	2751		2026-11-30 16:40:51	2026-11-30 16:40:51
28	15	partida	2736		2026-11-30 16:40:51	2026-11-30 16:40:51
29	16	partida	2716		2026-11-30 16:40:51	2026-11-30 16:40:51
30	6	partida	2737		2026-11-30 16:46:14	2026-11-30 16:46:14
31	18	decision	1		2026-11-30 16:47:10	2026-11-30 16:47:10
32	17	empresa	1	autorizacion	2026-11-30 16:47:10	2026-11-30 16:47:10
\.


--
-- Data for Name: evidencias; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.evidencias (id, tipo, titulo, descripcion, fecha, fuente, cargo, archivo_ruta, archivo_nombre, archivo_mime, archivo_tamano, user_id, created_at, updated_at) FROM stdin;
3	entrevista	ENTREVISTA	Doña Ana Lilian tiene la tienda desde 2010 en su casa y vende unos $250–400 al día, siempre al contado, con 2 empleados. Su congelador ya tiene 11 años, falla seguido y le hace perder mercadería. Por eso quiere comprar uno nuevo de unos $700 con sus ahorros, en vez de repararlo.	2026-10-30	ANA LILIAN LEON DE MARTINEZ	PROPIETARIO	evidencias/H42tYgsWnK05RDHLHN4btuzm9ACMsLod9fg4PrpG.pdf	ENTREVISTA.pdf	application/pdf	289028	1	2026-11-30 16:16:34	2026-11-30 16:16:34
2	factura	Factura Super Josué N.º 25037 — $92.82	Factura de consumidor final (DTE) del 30/11/2026: detergente, lejía, Coca-Cola y otros productos (7 ítems), total $92.82. Foto 1 de 2. Respalda la partida #285 del periodo agosto - noviembre 2026.	2026-11-30	Super Josué, sucursal #08	\N	evidencias/j3ow9eFPvJ6uYd9PKCs7CME4MJDSq5XGceel1oVP.jpg	WhatsApp Image 2026-11-30 at 2.28.55 PM.jpeg	image/jpeg	41162	1	2026-11-30 16:15:01	2026-11-30 16:29:52
5	estado_financiero	LIBRO DIARIO	Libro diario de los 3 periodos en Excel.	2026-11-30	Tienda Lilian (elaboración propia)	\N	evidencias/MnUtFzkorUabKLDi3XL5eELvVCvFNCxfNMZUmxEQ.xlsx	LIBRO DIARIO, TIENDA LILIAN, CIUDAD PACIFICA, SAN MIGUEL.xlsx	application/vnd.openxmlformats-officedocument.spreadsheetml.sheet	112343	1	2026-11-30 16:17:46	2026-11-30 16:29:52
7	factura	Factura electrónica PDC Comercial El Salvador — $20.50	Documento tributario electrónico (factura) por dulces y galletas, $20.50 al contado. Respalda la partida #271.	2026-11-23	PDC Comercial El Salvador, S.A. de C.V.	\N	evidencias/CRyYvSpjIlvgDj3rYbSnj7RBTEQGDTCn6WDoW8RQ.jpg	WhatsApp Image 2026-11-30 at 2.28.56 PM (1).jpeg	image/jpeg	95264	1	2026-11-30 16:34:40	2026-11-30 16:40:50
8	factura	Pre-pedido N.º 18297 Pan Sinaí — $22.40	Pre-pedido N.º 18297 de pan dulce y galletas, total $22.40 anotado a mano. Respalda la partida #263.	2026-11-20	Pan Sinaí	\N	evidencias/0VMLv90ZU0bspB8KrTsYa7DZT1bJW8ADueePRSvl.jpg	WhatsApp Image 2026-11-30 at 2.28.56 PM (2).jpeg	image/jpeg	76707	1	2026-11-30 16:35:04	2026-11-30 16:40:50
9	factura	Factura electrónica AJE (Ecoworld El Salvador) — $15.30	Factura electrónica por Big Cola 625 ml y 360 ml, total $15.30 al contado. Respalda la partida #262.	2026-11-19	Ecoworld El Salvador, S.A. de C.V. (AJE)	\N	evidencias/LVnYU0VFxT54dXBFjz2Anavi2SmxmhWmTntUF9ob.jpg	WhatsApp Image 2026-11-30 at 2.28.56 PM (3).jpeg	image/jpeg	82605	1	2026-11-30 16:35:23	2026-11-30 16:40:50
10	factura	Factura Super Josué N.º 25037 — $92.82 (foto 2)	Segunda foto de la misma factura de consumidor final del 30/11/2026 (7 ítems, $92.82). Respalda la partida #285.	2026-11-30	Super Josué, sucursal #08	\N	evidencias/6HoJUBapPLCaumvnEIwjVRQ2Fyfhr2biRN40GpC4.jpg	WhatsApp Image 2026-11-30 at 2.28.56 PM.jpeg	image/jpeg	46716	1	2026-11-30 16:35:36	2026-11-30 16:40:50
11	factura	Factura Super Josué — $9.57	Factura de consumidor final (DTE) por 2 productos, total $9.57. Respalda la partida #279.	2026-11-26	Super Josué, sucursal #08	\N	evidencias/YfR0vLPBAHpj8vtZkWZqrU3kaBFnfxmWk8IcjRBp.jpg	WhatsApp Image 2026-11-30 at 2.28.57 PM (1).jpeg	image/jpeg	40731	1	2026-11-30 16:35:52	2026-11-30 16:40:50
12	factura	Factura de consumidor final DISALI — $36.75	Factura por frijol, sal, leche, popcorn y papel higiénico, total $36.75. Respalda la partida #257.	2026-11-18	DISALI, Distribuidora de Alimentos Básicos, S.A. de C.V.	\N	evidencias/MCf2RE703V52l8YaMsvPX4MwXeJbDzUvuajbXqI0.jpg	WhatsApp Image 2026-11-30 at 2.28.57 PM (2).jpeg	image/jpeg	169473	1	2026-11-30 16:36:21	2026-11-30 16:40:50
13	factura	Factura Productos Alimenticios Diana — $101.85	Factura de contado por boquitas Diana (varias presentaciones), total $101.85. Respalda la partida #270.	2026-11-23	Productos Alimenticios Diana, S.A. de C.V.	\N	evidencias/KsjIDhmtHOG3y3q0CBTNO69NeWYh3Fl5XVHaIT7V.jpg	WhatsApp Image 2026-11-30 at 2.28.57 PM (3).jpeg	image/jpeg	51117	1	2026-11-30 16:36:45	2026-11-30 16:40:50
14	factura	Pedido N.º 2746493 C. Imberton — $18.03	Pedido/factura por champú Pantene Keratina, total $18.03. Respalda la partida #273.	2026-11-24	C. Imberton, S.A. de C.V.	\N	evidencias/lMVs6bvE6pffDN860bHkHgeeDaFS8d0nkJBvJ0vE.jpg	WhatsApp Image 2026-11-30 at 2.28.57 PM.jpeg	image/jpeg	86005	1	2026-11-30 16:37:04	2026-11-30 16:40:51
15	factura	Factura Supermercado El Rodeo — $60.54	Factura por pollo Pollo Indio, Tang y chocobitos, total $60.54. Respalda la partida #258.	2026-11-18	Supermercado El Rodeo	\N	evidencias/qKwSn0X7UKpMAhW936WpfgOzhJ2bC0QzCvTrrIdo.jpg	WhatsApp Image 2026-11-30 at 2.28.58 PM (1).jpeg	image/jpeg	39223	1	2026-11-30 16:37:26	2026-11-30 16:40:51
16	factura	Factura electrónica Lactolac — $12.00	Documento tributario electrónico por 50 YES Cool sabor fresa y banano, total $12.00. Respalda la partida #238.	2026-11-09	Lactolac, S.A. de C.V.	\N	evidencias/kM1ENSCU4iWcff4GbEy4EJaHB0hWPaFfWAody7ei.jpg	WhatsApp Image 2026-11-30 at 2.28.58 PM (2).jpeg	image/jpeg	173227	1	2026-11-30 16:37:49	2026-11-30 16:40:51
6	factura	Documento de entrega FA-01-0000035543 Distribuidora Vazeda — $57.97	Documento de entrega por pasta dental Colgate, detergente Ultraklin y jabón Protex, total $57.97. Respalda la partida #259.	2026-11-18	Distribuidora Vazeda, S.A. de C.V.	\N	evidencias/T2mmbPB9Z2zC43NkFEPH49AZh1MYEBddxZ8rsv5r.jpg	WhatsApp Image 2026-11-30 at 2.28.58 PM.jpeg	image/jpeg	53032	1	2026-11-30 16:34:20	2026-11-30 16:46:14
18	otro	Ficha de registro del proyecto — Tienda Lilian	Ficha de registro con los datos de la empresa, el equipo y la decisión de inversión (renovar la refrigeración).	2026-11-30	Equipo del proyecto (UES-FMO)	\N	evidencias/JpMmGWJFKE3CEzsSu7nkgicnbpoO8Nk1OHE0lyxK.pdf	Ficha de registro del proyecto — Tienda Lilian.pdf	application/pdf	197576	1	2026-11-30 16:47:10	2026-11-30 16:47:10
17	autorizacion	Carta de autorización y confidencialidad (firmada)	Carta firmada por la propietaria que autoriza al equipo a usar los datos de Tienda Lilian en el proyecto integrador de la UES-FMO, con compromiso de confidencialidad.	2026-11-01	Ana Lilian León de Martínez, propietaria de Tienda Lilian	\N	evidencias/4mloTfSu3a16MoYLUYI4JZBPSFMsUEApXkcbOvNl.pdf	CARTA DE AUTORIZACION.pdf	application/pdf	125128	1	2026-11-30 16:38:04	2026-11-30 16:47:10
4	estado_financiero	LIBRO CONTABLE	LIBRO CONTABLE DE ENERO HASTA NOVIEMBRE	2026-11-30	\N	\N	evidencias/ZlVAhnRGcQ6JpkqFPiIUOtaFxKWjPoWlkiVvXhIL.xlsx	LIBRO CONTABLE, TIENDA LILIAN, CIUDAD PACIFICA, SAN MIGUEL.xlsx	application/vnd.openxmlformats-officedocument.spreadsheetml.sheet	274541	1	2026-11-30 16:17:18	2026-11-30 16:54:54
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.migrations (id, migration, batch) FROM stdin;
1	0001_01_01_000000_create_users_table	1
2	0001_01_01_000001_create_cache_table	1
3	0001_01_01_000002_create_jobs_table	1
4	2026_11_23_000310_create_empresas_table	1
5	2026_11_23_000322_create_periodos_table	1
6	2026_11_23_194716_create_cuentas_table	1
7	2026_11_23_194726_create_partidas_table	1
8	2026_11_23_194743_create_partidas_table	1
9	2026_11_23_222049_create_cuentas_table	1
10	2026_11_24_220234_create_costeos_table	1
11	2026_11_25_171359_create_decisiones_table	1
12	2026_11_28_150650_create_verificaciones_economicas_table	1
\.


--
-- Data for Name: partidas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.partidas (id, periodo_id, numero, fecha, tipo, concepto, user_id, created_at, updated_at) FROM stdin;
2479	3	1	2026-08-01	apertura	Partida de apertura del periodo agosto - noviembre 2026	1	2026-11-30 16:25:06	2026-11-30 16:25:06
2498	3	20	2026-08-08	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:25:15	2026-11-30 16:25:15
2517	3	39	2026-08-18	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:25:27	2026-11-30 16:25:27
2536	3	58	2026-08-25	diario	Ventas al contado según cortes de caja diarios al 25/08/2026	1	2026-11-30 16:25:40	2026-11-30 16:25:40
2555	3	77	2026-09-02	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:25:52	2026-11-30 16:25:52
2574	3	96	2026-09-10	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:26:02	2026-11-30 16:26:02
2593	3	115	2026-09-19	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:26:12	2026-11-30 16:26:12
2612	3	134	2026-09-28	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:26:21	2026-11-30 16:26:21
2631	3	153	2026-10-04	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:26:30	2026-11-30 16:26:30
2650	3	172	2026-10-12	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:26:40	2026-11-30 16:26:40
2669	3	191	2026-10-21	diario	Ventas al contado según cortes de caja diarios al 21/10/2026	1	2026-11-30 16:26:50	2026-11-30 16:26:50
2688	3	210	2026-10-31	diario	Ventas al contado según cortes de caja diarios al 31/10/2026	1	2026-11-30 16:27:00	2026-11-30 16:27:00
2707	3	229	2026-11-06	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:27:11	2026-11-30 16:27:11
2726	3	248	2026-11-14	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-30 16:27:22	2026-11-30 16:27:22
2745	3	267	2026-11-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:27:32	2026-11-30 16:27:32
2764	3	286	2026-11-30	diario	Ventas al contado según cortes de caja diarios al 30/11/2026	1	2026-11-30 16:27:43	2026-11-30 16:27:43
1685	1	8	2026-01-03	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 15:58:51	2026-11-30 15:58:51
1694	1	17	2026-01-07	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 15:58:55	2026-11-30 15:58:55
1703	1	26	2026-01-11	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 15:58:59	2026-11-30 15:58:59
1712	1	35	2026-01-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 15:59:04	2026-11-30 15:59:04
1721	1	44	2026-01-19	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 15:59:09	2026-11-30 15:59:09
1730	1	53	2026-01-23	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 15:59:13	2026-11-30 15:59:13
1739	1	62	2026-01-28	diario	Ventas al contado según cortes de caja diarios al 28/01/2026	1	2026-11-30 15:59:17	2026-11-30 15:59:17
1748	1	71	2026-01-31	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-30 15:59:22	2026-11-30 15:59:22
1757	1	80	2026-02-03	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 15:59:26	2026-11-30 15:59:26
1766	1	89	2026-02-08	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 15:59:31	2026-11-30 15:59:31
1775	1	98	2026-02-11	diario	Ventas al contado según cortes de caja diarios al 11/02/2026	1	2026-11-30 15:59:35	2026-11-30 15:59:35
1780	1	103	2026-02-14	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-30 15:59:37	2026-11-30 15:59:37
1791	1	114	2026-02-19	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 15:59:44	2026-11-30 15:59:44
1802	1	125	2026-02-24	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 15:59:49	2026-11-30 15:59:49
1812	1	135	2026-02-28	diario	Depósito mensual de efectivo en la cuenta bancaria	1	2026-11-30 15:59:53	2026-11-30 15:59:53
1822	1	145	2026-03-03	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 15:59:57	2026-11-30 15:59:57
1832	1	155	2026-03-07	diario	Ventas al contado según cortes de caja diarios al 07/03/2026	1	2026-11-30 16:00:02	2026-11-30 16:00:02
1842	1	165	2026-03-11	diario	Ventas al contado según cortes de caja diarios al 11/03/2026	1	2026-11-30 16:00:07	2026-11-30 16:00:07
1852	1	175	2026-03-16	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:00:11	2026-11-30 16:00:11
1862	1	185	2026-03-21	diario	Devolución de pan vencido a Pan Bimbo y Pan Sinaí (reintegro en efectivo)	1	2026-11-30 16:00:17	2026-11-30 16:00:17
1872	1	195	2026-03-25	diario	Ventas al contado según cortes de caja diarios al 25/03/2026	1	2026-11-30 16:00:22	2026-11-30 16:00:22
1882	1	205	2026-03-30	diario	Depósito mensual de efectivo en la cuenta bancaria	1	2026-11-30 16:00:27	2026-11-30 16:00:27
1893	1	216	2026-03-30	ajuste	Costo de venta: traslado de las rebajas y devoluciones sobre compras	1	2026-11-30 16:00:32	2026-11-30 16:00:32
1897	2	3	2026-04-02	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:01:37	2026-11-30 16:01:37
1934	2	40	2026-04-18	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:01:58	2026-11-30 16:01:58
2480	3	2	2026-08-01	diario	Creación del fondo de caja chica	1	2026-11-30 16:25:06	2026-11-30 16:25:06
2499	3	21	2026-08-08	diario	Pago del recibo de agua (ANDA) del mes anterior (casa y tienda)	1	2026-11-30 16:25:16	2026-11-30 16:25:16
2518	3	40	2026-08-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 16:25:28	2026-11-30 16:25:28
2537	3	59	2026-08-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:25:40	2026-11-30 16:25:40
2556	3	78	2026-09-02	diario	Ventas al contado según cortes de caja diarios al 02/09/2026	1	2026-11-30 16:25:52	2026-11-30 16:25:52
2575	3	97	2026-09-10	diario	Pago de planilla única de ISSS y AFP del mes anterior	1	2026-11-30 16:26:02	2026-11-30 16:26:02
2594	3	116	2026-09-19	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:26:12	2026-11-30 16:26:12
2613	3	135	2026-09-28	diario	Ventas al contado según cortes de caja diarios al 28/09/2026	1	2026-11-30 16:26:21	2026-11-30 16:26:21
2632	3	154	2026-10-04	diario	Ventas al contado según cortes de caja diarios al 04/10/2026	1	2026-11-30 16:26:31	2026-11-30 16:26:31
2651	3	173	2026-10-13	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:26:41	2026-11-30 16:26:41
2670	3	192	2026-10-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:26:51	2026-11-30 16:26:51
2689	3	211	2026-10-31	diario	Retiro de efectivo de la propietaria para gastos de la casa	1	2026-11-30 16:27:00	2026-11-30 16:27:00
2708	3	230	2026-11-06	diario	Pago del recibo de energía eléctrica del mes anterior (casa y tienda)	1	2026-11-30 16:27:12	2026-11-30 16:27:12
2727	3	249	2026-11-14	diario	Ventas al contado según cortes de caja diarios al 14/11/2026	1	2026-11-30 16:27:23	2026-11-30 16:27:23
2746	3	268	2026-11-22	diario	Compra de bolsas, papel y lapiceros para la tienda con caja chica	1	2026-11-30 16:27:33	2026-11-30 16:27:33
2765	3	287	2026-11-30	diario	Retiro de efectivo de la propietaria para gastos de la casa	1	2026-11-30 16:27:44	2026-11-30 16:27:44
1686	1	9	2026-01-03	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 15:58:52	2026-11-30 15:58:52
1695	1	18	2026-01-07	diario	Ventas al contado según cortes de caja diarios al 07/01/2026	1	2026-11-30 15:58:56	2026-11-30 15:58:56
1704	1	27	2026-01-11	diario	Ventas al contado según cortes de caja diarios al 11/01/2026	1	2026-11-30 15:59:00	2026-11-30 15:59:00
1713	1	36	2026-01-16	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-30 15:59:04	2026-11-30 15:59:04
1722	1	45	2026-01-20	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 15:59:09	2026-11-30 15:59:09
1731	1	54	2026-01-24	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 15:59:13	2026-11-30 15:59:13
1740	1	63	2026-01-29	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 15:59:17	2026-11-30 15:59:17
1749	1	72	2026-01-31	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-30 15:59:22	2026-11-30 15:59:22
1758	1	81	2026-02-04	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 15:59:27	2026-11-30 15:59:27
1767	1	90	2026-02-08	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 15:59:31	2026-11-30 15:59:31
1776	1	99	2026-02-12	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 15:59:35	2026-11-30 15:59:35
1781	1	104	2026-02-14	diario	Ventas al contado según cortes de caja diarios al 14/02/2026	1	2026-11-30 15:59:37	2026-11-30 15:59:37
1792	1	115	2026-02-19	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 15:59:44	2026-11-30 15:59:44
1803	1	126	2026-02-24	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-30 15:59:49	2026-11-30 15:59:49
1813	1	136	2026-02-28	diario	Comisión bancaria por manejo de cuenta	1	2026-11-30 15:59:53	2026-11-30 15:59:53
1823	1	146	2026-03-03	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 15:59:58	2026-11-30 15:59:58
1833	1	156	2026-03-08	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:00:02	2026-11-30 16:00:02
1843	1	166	2026-03-12	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:00:07	2026-11-30 16:00:07
1853	1	176	2026-03-17	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:00:13	2026-11-30 16:00:13
1863	1	186	2026-03-21	diario	Ventas al contado según cortes de caja diarios al 21/03/2026	1	2026-11-30 16:00:18	2026-11-30 16:00:18
1873	1	196	2026-03-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:00:22	2026-11-30 16:00:22
1883	1	206	2026-03-30	diario	Comisión bancaria por manejo de cuenta	1	2026-11-30 16:00:27	2026-11-30 16:00:27
1894	1	217	2026-03-30	ajuste	Inventario final de mercadería según conteo del 30/03/2026	1	2026-11-30 16:00:32	2026-11-30 16:00:32
1898	2	4	2026-04-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:01:38	2026-11-30 16:01:38
1916	2	22	2026-04-09	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:01:48	2026-11-30 16:01:48
2481	3	3	2026-08-01	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:25:07	2026-11-30 16:25:07
2500	3	22	2026-08-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:25:16	2026-11-30 16:25:16
2519	3	41	2026-08-18	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:25:29	2026-11-30 16:25:29
2538	3	60	2026-08-26	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:25:41	2026-11-30 16:25:41
2557	3	79	2026-09-03	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 16:25:53	2026-11-30 16:25:53
2576	3	98	2026-09-11	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:26:03	2026-11-30 16:26:03
2595	3	117	2026-09-20	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:26:13	2026-11-30 16:26:13
2614	3	136	2026-09-29	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:26:21	2026-11-30 16:26:21
2633	3	155	2026-10-05	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:26:31	2026-11-30 16:26:31
2652	3	174	2026-10-14	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:26:41	2026-11-30 16:26:41
2671	3	193	2026-10-22	diario	Compra de bolsas, papel y lapiceros para la tienda con caja chica	1	2026-11-30 16:26:51	2026-11-30 16:26:51
2690	3	212	2026-10-31	diario	Depósito mensual de efectivo en la cuenta bancaria	1	2026-11-30 16:27:01	2026-11-30 16:27:01
2709	3	231	2026-11-07	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:27:12	2026-11-30 16:27:12
2728	3	250	2026-11-15	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:27:23	2026-11-30 16:27:23
2747	3	269	2026-11-23	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:27:34	2026-11-30 16:27:34
2766	3	288	2026-11-30	diario	Depósito mensual de efectivo en la cuenta bancaria	1	2026-11-30 16:27:44	2026-11-30 16:27:44
1678	1	1	2026-01-01	apertura	Partida de apertura del periodo enero - marzo 2026	1	2026-11-30 15:58:47	2026-11-30 15:58:47
1687	1	10	2026-01-03	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 15:58:52	2026-11-30 15:58:52
1696	1	19	2026-01-08	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 15:58:56	2026-11-30 15:58:56
1705	1	28	2026-01-12	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 15:59:00	2026-11-30 15:59:00
1714	1	37	2026-01-16	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 15:59:04	2026-11-30 15:59:04
1723	1	46	2026-01-21	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 15:59:09	2026-11-30 15:59:09
1732	1	55	2026-01-24	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-30 15:59:14	2026-11-30 15:59:14
1741	1	64	2026-01-30	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 15:59:17	2026-11-30 15:59:17
1750	1	73	2026-02-01	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 15:59:23	2026-11-30 15:59:23
1759	1	82	2026-02-04	diario	Ventas al contado según cortes de caja diarios al 04/02/2026	1	2026-11-30 15:59:27	2026-11-30 15:59:27
1768	1	91	2026-02-08	diario	Pago del recibo de agua (ANDA) del mes anterior (casa y tienda)	1	2026-11-30 15:59:32	2026-11-30 15:59:32
1777	1	100	2026-02-12	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 15:59:36	2026-11-30 15:59:36
1782	1	105	2026-02-15	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 15:59:38	2026-11-30 15:59:38
1793	1	116	2026-02-20	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 15:59:45	2026-11-30 15:59:45
1804	1	127	2026-02-25	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 15:59:49	2026-11-30 15:59:49
1814	1	137	2026-02-28	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-30 15:59:54	2026-11-30 15:59:54
1824	1	147	2026-03-03	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 15:59:58	2026-11-30 15:59:58
1834	1	157	2026-03-08	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:00:03	2026-11-30 16:00:03
1844	1	167	2026-03-12	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:00:08	2026-11-30 16:00:08
1854	1	177	2026-03-18	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:00:13	2026-11-30 16:00:13
1864	1	187	2026-03-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:00:18	2026-11-30 16:00:18
1874	1	197	2026-03-26	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:00:23	2026-11-30 16:00:23
1884	1	207	2026-03-30	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-30 16:00:28	2026-11-30 16:00:28
1895	2	1	2026-04-01	apertura	Partida de apertura del periodo abril - julio 2026	1	2026-11-30 16:01:37	2026-11-30 16:01:37
1899	2	5	2026-04-02	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:01:38	2026-11-30 16:01:38
1917	2	23	2026-04-09	diario	Compra de bolsas plásticas y artículos de limpieza para la tienda	1	2026-11-30 16:01:49	2026-11-30 16:01:49
2482	3	4	2026-08-02	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:25:07	2026-11-30 16:25:07
2501	3	23	2026-08-09	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:25:17	2026-11-30 16:25:17
2520	3	42	2026-08-18	diario	Ventas al contado según cortes de caja diarios al 18/08/2026	1	2026-11-30 16:25:29	2026-11-30 16:25:29
2539	3	61	2026-08-27	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:25:42	2026-11-30 16:25:42
2558	3	80	2026-09-03	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:25:53	2026-11-30 16:25:53
2577	3	99	2026-09-11	diario	Ventas al contado según cortes de caja diarios al 11/09/2026	1	2026-11-30 16:26:03	2026-11-30 16:26:03
2596	3	118	2026-09-21	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:26:13	2026-11-30 16:26:13
2615	3	137	2026-09-30	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:26:22	2026-11-30 16:26:22
2634	3	156	2026-10-05	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:26:31	2026-11-30 16:26:31
2653	3	175	2026-10-14	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-30 16:26:41	2026-11-30 16:26:41
2672	3	194	2026-10-23	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:26:52	2026-11-30 16:26:52
2691	3	213	2026-10-31	diario	Comisión bancaria por manejo de cuenta	1	2026-11-30 16:27:02	2026-11-30 16:27:02
2710	3	232	2026-11-07	diario	Ventas al contado según cortes de caja diarios al 07/11/2026	1	2026-11-30 16:27:13	2026-11-30 16:27:13
2729	3	251	2026-11-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:27:24	2026-11-30 16:27:24
2748	3	270	2026-11-23	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas	1	2026-11-30 16:27:34	2026-11-30 16:27:34
2767	3	289	2026-11-30	diario	Comisión bancaria por manejo de cuenta	1	2026-11-30 16:27:44	2026-11-30 16:27:44
1679	1	2	2026-01-01	diario	Compra de Bebida	1	2026-11-30 15:58:48	2026-11-30 15:58:48
1688	1	11	2026-01-04	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 15:58:53	2026-11-30 15:58:53
1697	1	20	2026-01-08	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 15:58:56	2026-11-30 15:58:56
1706	1	29	2026-01-12	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 15:59:01	2026-11-30 15:59:01
1715	1	38	2026-01-17	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 15:59:05	2026-11-30 15:59:05
1724	1	47	2026-01-21	diario	Devolución de pan vencido a Pan Bimbo y Pan Sinaí (reintegro en efectivo)	1	2026-11-30 15:59:10	2026-11-30 15:59:10
1733	1	56	2026-01-25	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 15:59:14	2026-11-30 15:59:14
1742	1	65	2026-01-31	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 15:59:18	2026-11-30 15:59:18
1751	1	74	2026-02-02	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 15:59:23	2026-11-30 15:59:23
1760	1	83	2026-02-05	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 15:59:28	2026-11-30 15:59:28
1769	1	92	2026-02-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 15:59:32	2026-11-30 15:59:32
1778	1	101	2026-02-13	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 15:59:36	2026-11-30 15:59:36
1783	1	106	2026-02-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 15:59:39	2026-11-30 15:59:39
1794	1	117	2026-02-21	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 15:59:45	2026-11-30 15:59:45
1805	1	128	2026-02-25	diario	Ventas al contado según cortes de caja diarios al 25/02/2026	1	2026-11-30 15:59:50	2026-11-30 15:59:50
1815	1	138	2026-02-28	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-30 15:59:54	2026-11-30 15:59:54
1825	1	148	2026-03-04	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 15:59:59	2026-11-30 15:59:59
1835	1	158	2026-03-08	diario	Pago del recibo de agua (ANDA) del mes anterior (casa y tienda)	1	2026-11-30 16:00:03	2026-11-30 16:00:03
1845	1	168	2026-03-13	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:00:08	2026-11-30 16:00:08
1855	1	178	2026-03-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 16:00:14	2026-11-30 16:00:14
1865	1	188	2026-03-22	diario	Compra de bolsas, papel y lapiceros para la tienda	1	2026-11-30 16:00:19	2026-11-30 16:00:19
1875	1	198	2026-03-27	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:00:23	2026-11-30 16:00:23
1885	1	208	2026-03-30	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-30 16:00:28	2026-11-30 16:00:28
1896	2	2	2026-04-01	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:01:37	2026-11-30 16:01:37
1900	2	6	2026-04-02	diario	Ventas al contado según cortes de caja diarios al 02/04/2026	1	2026-11-30 16:01:39	2026-11-30 16:01:39
1918	2	24	2026-04-10	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:01:49	2026-11-30 16:01:49
2483	3	5	2026-08-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:25:08	2026-11-30 16:25:08
2502	3	24	2026-08-09	diario	Compra de bolsas plásticas y artículos de limpieza para la tienda con caja chica	1	2026-11-30 16:25:18	2026-11-30 16:25:18
2521	3	43	2026-08-19	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:25:30	2026-11-30 16:25:30
2540	3	62	2026-08-28	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:25:42	2026-11-30 16:25:42
2559	3	81	2026-09-03	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:25:54	2026-11-30 16:25:54
2578	3	100	2026-09-12	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:26:04	2026-11-30 16:26:04
2597	3	119	2026-09-21	diario	Devolución de pan vencido a Pan Bimbo y Pan Sinaí (reintegro en efectivo)	1	2026-11-30 16:26:13	2026-11-30 16:26:13
2616	3	138	2026-09-30	diario	Ventas al contado según cortes de caja diarios al 30/09/2026	1	2026-11-30 16:26:23	2026-11-30 16:26:23
2635	3	157	2026-10-06	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:26:32	2026-11-30 16:26:32
2654	3	176	2026-10-14	diario	Ventas al contado según cortes de caja diarios al 14/10/2026	1	2026-11-30 16:26:42	2026-11-30 16:26:42
2673	3	195	2026-10-23	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:26:52	2026-11-30 16:26:52
2692	3	214	2026-10-31	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-30 16:27:02	2026-11-30 16:27:02
2711	3	233	2026-11-08	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:27:13	2026-11-30 16:27:13
2730	3	252	2026-11-16	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-30 16:27:25	2026-11-30 16:27:25
2749	3	271	2026-11-23	diario	Compra de mercadería a PDC Comercial El Salvador: dulces y galletas	1	2026-11-30 16:27:35	2026-11-30 16:27:35
2768	3	290	2026-11-30	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-30 16:27:45	2026-11-30 16:27:45
1680	1	3	2026-01-01	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 15:58:48	2026-11-30 15:58:48
1689	1	12	2026-01-04	diario	Ventas al contado según cortes de caja diarios al 04/01/2026	1	2026-11-30 15:58:53	2026-11-30 15:58:53
1698	1	21	2026-01-08	diario	Pago del recibo de agua (ANDA) del mes anterior (casa y tienda)	1	2026-11-30 15:58:57	2026-11-30 15:58:57
1707	1	30	2026-01-13	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 15:59:01	2026-11-30 15:59:01
1716	1	39	2026-01-18	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 15:59:06	2026-11-30 15:59:06
1725	1	48	2026-01-21	diario	Ventas al contado según cortes de caja diarios al 21/01/2026	1	2026-11-30 15:59:10	2026-11-30 15:59:10
1734	1	57	2026-01-25	diario	Ventas al contado según cortes de caja diarios al 25/01/2026	1	2026-11-30 15:59:15	2026-11-30 15:59:15
1743	1	66	2026-01-31	diario	Ventas al contado según cortes de caja diarios al 31/01/2026	1	2026-11-30 15:59:19	2026-11-30 15:59:19
1752	1	75	2026-02-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 15:59:24	2026-11-30 15:59:24
1761	1	84	2026-02-05	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 15:59:28	2026-11-30 15:59:28
1770	1	93	2026-02-09	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 15:59:33	2026-11-30 15:59:33
1779	1	102	2026-02-14	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 15:59:37	2026-11-30 15:59:37
1784	1	107	2026-02-16	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-30 15:59:40	2026-11-30 15:59:40
1795	1	118	2026-02-21	diario	Devolución de pan vencido a Pan Bimbo y Pan Sinaí (reintegro en efectivo)	1	2026-11-30 15:59:46	2026-11-30 15:59:46
1806	1	129	2026-02-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 15:59:51	2026-11-30 15:59:51
1816	1	139	2026-02-28	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-30 15:59:55	2026-11-30 15:59:55
1826	1	149	2026-03-04	diario	Ventas al contado según cortes de caja diarios al 04/03/2026	1	2026-11-30 15:59:59	2026-11-30 15:59:59
1836	1	159	2026-03-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:00:04	2026-11-30 16:00:04
1846	1	169	2026-03-14	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:00:09	2026-11-30 16:00:09
1856	1	179	2026-03-18	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:00:14	2026-11-30 16:00:14
1866	1	189	2026-03-23	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:00:19	2026-11-30 16:00:19
1876	1	199	2026-03-28	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:00:24	2026-11-30 16:00:24
1886	1	209	2026-03-30	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-30 16:00:29	2026-11-30 16:00:29
1901	2	7	2026-04-03	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 16:01:40	2026-11-30 16:01:40
1919	2	25	2026-04-11	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:01:50	2026-11-30 16:01:50
1935	2	41	2026-04-18	diario	Ventas al contado según cortes de caja diarios al 18/04/2026	1	2026-11-30 16:01:59	2026-11-30 16:01:59
1950	2	56	2026-04-25	diario	Ventas al contado según cortes de caja diarios al 25/04/2026	1	2026-11-30 16:02:06	2026-11-30 16:02:06
2484	3	6	2026-08-02	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:25:09	2026-11-30 16:25:09
2503	3	25	2026-08-10	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:25:19	2026-11-30 16:25:19
2522	3	44	2026-08-19	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:25:31	2026-11-30 16:25:31
2541	3	63	2026-08-28	diario	Ventas al contado según cortes de caja diarios al 28/08/2026	1	2026-11-30 16:25:43	2026-11-30 16:25:43
2560	3	82	2026-09-04	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:25:55	2026-11-30 16:25:55
2579	3	101	2026-09-12	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:26:04	2026-11-30 16:26:04
2598	3	120	2026-09-21	diario	Ventas al contado según cortes de caja diarios al 21/09/2026	1	2026-11-30 16:26:14	2026-11-30 16:26:14
2617	3	139	2026-09-30	diario	Retiro de efectivo de la propietaria para gastos de la casa	1	2026-11-30 16:26:23	2026-11-30 16:26:23
2636	3	158	2026-10-06	diario	Pago del recibo de energía eléctrica del mes anterior (casa y tienda)	1	2026-11-30 16:26:32	2026-11-30 16:26:32
2655	3	177	2026-10-15	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:26:42	2026-11-30 16:26:42
2674	3	196	2026-10-23	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:26:53	2026-11-30 16:26:53
2693	3	215	2026-10-31	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-30 16:27:03	2026-11-30 16:27:03
2712	3	234	2026-11-08	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:27:13	2026-11-30 16:27:13
2731	3	253	2026-11-16	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:27:25	2026-11-30 16:27:25
2750	3	272	2026-11-24	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:27:35	2026-11-30 16:27:35
1902	2	8	2026-04-03	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:01:40	2026-11-30 16:01:40
1920	2	26	2026-04-11	diario	Ventas al contado según cortes de caja diarios al 11/04/2026	1	2026-11-30 16:01:50	2026-11-30 16:01:50
1936	2	42	2026-04-19	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:01:59	2026-11-30 16:01:59
1951	2	57	2026-04-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:02:06	2026-11-30 16:02:06
1965	2	71	2026-05-01	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:02:13	2026-11-30 16:02:13
1979	2	85	2026-05-07	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:02:20	2026-11-30 16:02:20
1993	2	99	2026-05-13	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:02:28	2026-11-30 16:02:28
2007	2	113	2026-05-19	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:02:34	2026-11-30 16:02:34
2021	2	127	2026-05-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:02:40	2026-11-30 16:02:40
2035	2	141	2026-05-31	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-30 16:02:46	2026-11-30 16:02:46
2049	2	155	2026-06-06	diario	Pago del recibo de energía eléctrica del mes anterior (casa y tienda)	1	2026-11-30 16:02:53	2026-11-30 16:02:53
2063	2	169	2026-06-12	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:03:01	2026-11-30 16:03:01
2077	2	183	2026-06-19	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:03:08	2026-11-30 16:03:08
2090	2	196	2026-06-25	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:03:13	2026-11-30 16:03:13
2102	2	208	2026-06-30	diario	Comisión bancaria por manejo de cuenta	1	2026-11-30 16:03:17	2026-11-30 16:03:17
2112	2	218	2026-07-03	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:03:22	2026-11-30 16:03:22
2122	2	228	2026-07-08	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:03:27	2026-11-30 16:03:27
2132	2	238	2026-07-12	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:03:33	2026-11-30 16:03:33
2142	2	248	2026-07-17	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:03:37	2026-11-30 16:03:37
2152	2	258	2026-07-21	diario	Ventas al contado según cortes de caja diarios al 21/07/2026	1	2026-11-30 16:03:42	2026-11-30 16:03:42
2162	2	268	2026-07-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:03:47	2026-11-30 16:03:47
2171	2	277	2026-07-30	diario	Depósito mensual de efectivo en la cuenta bancaria	1	2026-11-30 16:03:52	2026-11-30 16:03:52
2181	2	287	2026-07-30	ajuste	Costo de venta: traslado de los gastos sobre compras	1	2026-11-30 16:03:56	2026-11-30 16:03:56
2769	3	291	2026-11-30	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-30 16:27:46	2026-11-30 16:27:46
1903	2	9	2026-04-03	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:01:41	2026-11-30 16:01:41
1921	2	27	2026-04-12	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:01:51	2026-11-30 16:01:51
1937	2	43	2026-04-19	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:02:00	2026-11-30 16:02:00
1952	2	58	2026-04-26	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:02:07	2026-11-30 16:02:07
1966	2	72	2026-05-02	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:02:14	2026-11-30 16:02:14
1980	2	86	2026-05-07	diario	Ventas al contado según cortes de caja diarios al 07/05/2026	1	2026-11-30 16:02:20	2026-11-30 16:02:20
1994	2	100	2026-05-14	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:02:28	2026-11-30 16:02:28
2008	2	114	2026-05-20	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:02:34	2026-11-30 16:02:34
2022	2	128	2026-05-26	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:02:40	2026-11-30 16:02:40
2036	2	142	2026-06-01	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:02:47	2026-11-30 16:02:47
2050	2	156	2026-06-07	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:02:54	2026-11-30 16:02:54
2064	2	170	2026-06-13	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:03:02	2026-11-30 16:03:02
2078	2	184	2026-06-19	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:03:09	2026-11-30 16:03:09
2091	2	197	2026-06-25	diario	Ventas al contado según cortes de caja diarios al 25/06/2026	1	2026-11-30 16:03:13	2026-11-30 16:03:13
2103	2	209	2026-06-30	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-30 16:03:18	2026-11-30 16:03:18
2113	2	219	2026-07-03	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:03:22	2026-11-30 16:03:22
2123	2	229	2026-07-08	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:03:28	2026-11-30 16:03:28
2133	2	239	2026-07-12	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:03:33	2026-11-30 16:03:33
2143	2	249	2026-07-18	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:03:38	2026-11-30 16:03:38
2153	2	259	2026-07-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:03:42	2026-11-30 16:03:42
2163	2	269	2026-07-26	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:03:47	2026-11-30 16:03:47
2172	2	278	2026-07-30	diario	Comisión bancaria por manejo de cuenta	1	2026-11-30 16:03:52	2026-11-30 16:03:52
2182	2	288	2026-07-30	ajuste	Costo de venta: traslado de las rebajas y devoluciones sobre compras	1	2026-11-30 16:03:57	2026-11-30 16:03:57
2485	3	7	2026-08-02	diario	Ventas al contado según cortes de caja diarios al 02/08/2026	1	2026-11-30 16:25:09	2026-11-30 16:25:09
2504	3	26	2026-08-11	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:25:19	2026-11-30 16:25:19
2523	3	45	2026-08-20	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:25:31	2026-11-30 16:25:31
2542	3	64	2026-08-29	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:25:43	2026-11-30 16:25:43
2561	3	83	2026-09-04	diario	Ventas al contado según cortes de caja diarios al 04/09/2026	1	2026-11-30 16:25:55	2026-11-30 16:25:55
2580	3	102	2026-09-13	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:26:04	2026-11-30 16:26:04
2599	3	121	2026-09-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:26:14	2026-11-30 16:26:14
2618	3	140	2026-09-30	diario	Depósito mensual de efectivo en la cuenta bancaria	1	2026-11-30 16:26:24	2026-11-30 16:26:24
2637	3	159	2026-10-07	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:26:33	2026-11-30 16:26:33
2656	3	178	2026-10-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:26:43	2026-11-30 16:26:43
2675	3	197	2026-10-24	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:26:54	2026-11-30 16:26:54
2694	3	216	2026-10-31	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-30 16:27:03	2026-11-30 16:27:03
2713	3	235	2026-11-08	diario	Pago del recibo de agua (ANDA) del mes anterior (casa y tienda)	1	2026-11-30 16:27:14	2026-11-30 16:27:14
2732	3	254	2026-11-17	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:27:26	2026-11-30 16:27:26
2751	3	273	2026-11-24	diario	Compra de mercadería a C. Imberton: champú Pantene Keratina (pedido N.º 2746493)	1	2026-11-30 16:27:36	2026-11-30 16:27:36
2770	3	292	2026-11-30	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-30 16:27:46	2026-11-30 16:27:46
1904	2	10	2026-04-04	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:01:41	2026-11-30 16:01:41
1922	2	28	2026-04-12	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:01:51	2026-11-30 16:01:51
1938	2	44	2026-04-20	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:02:00	2026-11-30 16:02:00
1953	2	59	2026-04-27	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:02:07	2026-11-30 16:02:07
1967	2	73	2026-05-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:02:14	2026-11-30 16:02:14
1981	2	87	2026-05-08	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:02:21	2026-11-30 16:02:21
1995	2	101	2026-05-14	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-30 16:02:29	2026-11-30 16:02:29
2009	2	115	2026-05-21	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:02:34	2026-11-30 16:02:34
2023	2	129	2026-05-27	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:02:41	2026-11-30 16:02:41
2037	2	143	2026-06-02	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:02:47	2026-11-30 16:02:47
2051	2	157	2026-06-07	diario	Ventas al contado según cortes de caja diarios al 07/06/2026	1	2026-11-30 16:02:54	2026-11-30 16:02:54
2065	2	171	2026-06-14	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:03:02	2026-11-30 16:03:02
2079	2	185	2026-06-20	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:03:09	2026-11-30 16:03:09
2092	2	198	2026-06-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:03:13	2026-11-30 16:03:13
2104	2	210	2026-06-30	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-30 16:03:18	2026-11-30 16:03:18
2114	2	220	2026-07-04	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:03:23	2026-11-30 16:03:23
2124	2	230	2026-07-08	diario	Pago del recibo de agua (ANDA) del mes anterior (casa y tienda)	1	2026-11-30 16:03:28	2026-11-30 16:03:28
2134	2	240	2026-07-13	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:03:34	2026-11-30 16:03:34
2144	2	250	2026-07-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 16:03:38	2026-11-30 16:03:38
2154	2	260	2026-07-22	diario	Compra de bolsas, papel y lapiceros para la tienda	1	2026-11-30 16:03:43	2026-11-30 16:03:43
2164	2	270	2026-07-27	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:03:47	2026-11-30 16:03:47
2173	2	279	2026-07-30	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-30 16:03:53	2026-11-30 16:03:53
2183	2	289	2026-07-30	ajuste	Inventario final de mercadería según conteo del 30/07/2026	1	2026-11-30 16:03:57	2026-11-30 16:03:57
2486	3	8	2026-08-03	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 16:25:10	2026-11-30 16:25:10
2505	3	27	2026-08-11	diario	Ventas al contado según cortes de caja diarios al 11/08/2026	1	2026-11-30 16:25:20	2026-11-30 16:25:20
2524	3	46	2026-08-21	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:25:32	2026-11-30 16:25:32
2543	3	65	2026-08-30	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:25:44	2026-11-30 16:25:44
2562	3	84	2026-09-05	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:25:55	2026-11-30 16:25:55
2581	3	103	2026-09-14	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:26:05	2026-11-30 16:26:05
2600	3	122	2026-09-22	diario	Compra de bolsas, papel y lapiceros para la tienda con caja chica	1	2026-11-30 16:26:15	2026-11-30 16:26:15
2619	3	141	2026-09-30	diario	Comisión bancaria por manejo de cuenta	1	2026-11-30 16:26:24	2026-11-30 16:26:24
2638	3	160	2026-10-07	diario	Ventas al contado según cortes de caja diarios al 07/10/2026	1	2026-11-30 16:26:34	2026-11-30 16:26:34
2657	3	179	2026-10-16	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-30 16:26:43	2026-11-30 16:26:43
2676	3	198	2026-10-24	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-30 16:26:54	2026-11-30 16:26:54
2695	3	217	2026-11-01	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:27:04	2026-11-30 16:27:04
2714	3	236	2026-11-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:27:15	2026-11-30 16:27:15
2733	3	255	2026-11-18	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:27:26	2026-11-30 16:27:26
2752	3	274	2026-11-24	diario	Reposición del fondo de caja chica	1	2026-11-30 16:27:36	2026-11-30 16:27:36
2771	3	293	2026-11-30	diario	Pago de planilla única de ISSS y AFP del mes	1	2026-11-30 16:27:47	2026-11-30 16:27:47
1905	2	11	2026-04-04	diario	Ventas al contado según cortes de caja diarios al 04/04/2026	1	2026-11-30 16:01:42	2026-11-30 16:01:42
1923	2	29	2026-04-13	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:01:52	2026-11-30 16:01:52
1939	2	45	2026-04-21	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:02:00	2026-11-30 16:02:00
1954	2	60	2026-04-28	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:02:08	2026-11-30 16:02:08
1968	2	74	2026-05-02	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:02:14	2026-11-30 16:02:14
1982	2	88	2026-05-08	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:02:21	2026-11-30 16:02:21
1996	2	102	2026-05-14	diario	Ventas al contado según cortes de caja diarios al 14/05/2026	1	2026-11-30 16:02:29	2026-11-30 16:02:29
2010	2	116	2026-05-21	diario	Devolución de pan vencido a Pan Bimbo y Pan Sinaí (reintegro en efectivo)	1	2026-11-30 16:02:35	2026-11-30 16:02:35
2024	2	130	2026-05-28	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:02:41	2026-11-30 16:02:41
2038	2	144	2026-06-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:02:48	2026-11-30 16:02:48
2052	2	158	2026-06-08	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:02:54	2026-11-30 16:02:54
2066	2	172	2026-06-14	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-30 16:03:03	2026-11-30 16:03:03
2080	2	186	2026-06-21	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:03:09	2026-11-30 16:03:09
2093	2	199	2026-06-26	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:03:14	2026-11-30 16:03:14
2105	2	211	2026-06-30	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-30 16:03:19	2026-11-30 16:03:19
2115	2	221	2026-07-04	diario	Ventas al contado según cortes de caja diarios al 04/07/2026	1	2026-11-30 16:03:23	2026-11-30 16:03:23
2125	2	231	2026-07-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:03:29	2026-11-30 16:03:29
2135	2	241	2026-07-14	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:03:34	2026-11-30 16:03:34
2145	2	251	2026-07-18	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:03:39	2026-11-30 16:03:39
2155	2	261	2026-07-23	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:03:43	2026-11-30 16:03:43
2165	2	271	2026-07-28	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:03:48	2026-11-30 16:03:48
2174	2	280	2026-07-30	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-30 16:03:53	2026-11-30 16:03:53
2487	3	9	2026-08-03	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:25:10	2026-11-30 16:25:10
2506	3	28	2026-08-12	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:25:20	2026-11-30 16:25:20
2525	3	47	2026-08-21	diario	Devolución de pan vencido a Pan Bimbo y Pan Sinaí (reintegro en efectivo)	1	2026-11-30 16:25:32	2026-11-30 16:25:32
2544	3	66	2026-08-31	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:25:44	2026-11-30 16:25:44
2563	3	85	2026-09-05	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:25:56	2026-11-30 16:25:56
2582	3	104	2026-09-14	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-30 16:26:05	2026-11-30 16:26:05
2601	3	123	2026-09-23	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:26:15	2026-11-30 16:26:15
2620	3	142	2026-09-30	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-30 16:26:25	2026-11-30 16:26:25
2639	3	161	2026-10-08	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:26:34	2026-11-30 16:26:34
2658	3	180	2026-10-16	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:26:44	2026-11-30 16:26:44
2677	3	199	2026-10-24	diario	Reposición del fondo de caja chica	1	2026-11-30 16:26:55	2026-11-30 16:26:55
2696	3	218	2026-11-02	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:27:05	2026-11-30 16:27:05
2715	3	237	2026-11-09	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:27:15	2026-11-30 16:27:15
2734	3	256	2026-11-18	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:27:27	2026-11-30 16:27:27
2753	3	275	2026-11-25	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:27:37	2026-11-30 16:27:37
2772	3	294	2026-11-30	ajuste	Depreciación del periodo: solo estantes (línea recta, 10 años); vitrina, congelador y refrigeradora ya están depreciados	1	2026-11-30 16:27:48	2026-11-30 16:27:48
1906	2	12	2026-04-05	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:01:43	2026-11-30 16:01:43
1924	2	30	2026-04-14	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:01:53	2026-11-30 16:01:53
1940	2	46	2026-04-21	diario	Devolución de pan vencido a Pan Bimbo y Pan Sinaí (reintegro en efectivo)	1	2026-11-30 16:02:01	2026-11-30 16:02:01
1955	2	61	2026-04-28	diario	Ventas al contado según cortes de caja diarios al 28/04/2026	1	2026-11-30 16:02:08	2026-11-30 16:02:08
1969	2	75	2026-05-02	diario	Ventas al contado según cortes de caja diarios al 02/05/2026	1	2026-11-30 16:02:15	2026-11-30 16:02:15
1983	2	89	2026-05-08	diario	Pago del recibo de agua (ANDA) del mes anterior (casa y tienda)	1	2026-11-30 16:02:22	2026-11-30 16:02:22
1997	2	103	2026-05-15	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:02:30	2026-11-30 16:02:30
2011	2	117	2026-05-21	diario	Ventas al contado según cortes de caja diarios al 21/05/2026	1	2026-11-30 16:02:35	2026-11-30 16:02:35
2025	2	131	2026-05-28	diario	Ventas al contado según cortes de caja diarios al 28/05/2026	1	2026-11-30 16:02:42	2026-11-30 16:02:42
2039	2	145	2026-06-02	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:02:48	2026-11-30 16:02:48
2053	2	159	2026-06-08	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:02:55	2026-11-30 16:02:55
2067	2	173	2026-06-14	diario	Ventas al contado según cortes de caja diarios al 14/06/2026	1	2026-11-30 16:03:03	2026-11-30 16:03:03
2081	2	187	2026-06-21	diario	Devolución de pan vencido a Pan Bimbo y Pan Sinaí (reintegro en efectivo)	1	2026-11-30 16:03:10	2026-11-30 16:03:10
2094	2	200	2026-06-27	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:03:14	2026-11-30 16:03:14
2106	2	212	2026-07-01	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:03:19	2026-11-30 16:03:19
2116	2	222	2026-07-05	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:03:24	2026-11-30 16:03:24
2126	2	232	2026-07-09	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:03:29	2026-11-30 16:03:29
2136	2	242	2026-07-14	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-30 16:03:35	2026-11-30 16:03:35
2146	2	252	2026-07-18	diario	Ventas al contado según cortes de caja diarios al 18/07/2026	1	2026-11-30 16:03:39	2026-11-30 16:03:39
2156	2	262	2026-07-23	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:03:43	2026-11-30 16:03:43
2166	2	272	2026-07-28	diario	Ventas al contado según cortes de caja diarios al 28/07/2026	1	2026-11-30 16:03:49	2026-11-30 16:03:49
2175	2	281	2026-07-30	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-30 16:03:53	2026-11-30 16:03:53
2488	3	10	2026-08-03	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:25:11	2026-11-30 16:25:11
2507	3	29	2026-08-12	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:25:21	2026-11-30 16:25:21
2526	3	48	2026-08-21	diario	Ventas al contado según cortes de caja diarios al 21/08/2026	1	2026-11-30 16:25:33	2026-11-30 16:25:33
2545	3	67	2026-08-31	diario	Ventas al contado según cortes de caja diarios al 31/08/2026	1	2026-11-30 16:25:45	2026-11-30 16:25:45
2564	3	86	2026-09-06	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:25:56	2026-11-30 16:25:56
2583	3	105	2026-09-14	diario	Ventas al contado según cortes de caja diarios al 14/09/2026	1	2026-11-30 16:26:06	2026-11-30 16:26:06
2602	3	124	2026-09-23	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:26:16	2026-11-30 16:26:16
2621	3	143	2026-09-30	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-30 16:26:26	2026-11-30 16:26:26
2640	3	162	2026-10-08	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:26:35	2026-11-30 16:26:35
2659	3	181	2026-10-17	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:26:45	2026-11-30 16:26:45
2678	3	200	2026-10-25	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:26:55	2026-11-30 16:26:55
2697	3	219	2026-11-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:27:06	2026-11-30 16:27:06
2716	3	238	2026-11-09	diario	Compra de mercadería a Lactolac: YES Cool sabor fresa y banano (50 unidades)	1	2026-11-30 16:27:16	2026-11-30 16:27:16
2735	3	257	2026-11-18	diario	Compra de mercadería a DISALI: frijol, sal, leche, popcorn y papel higiénico	1	2026-11-30 16:27:27	2026-11-30 16:27:27
2754	3	276	2026-11-25	diario	Ventas al contado según cortes de caja diarios al 25/11/2026	1	2026-11-30 16:27:37	2026-11-30 16:27:37
2773	3	295	2026-11-30	ajuste	Energía eléctrica de noviembre pendiente de pago (60 % del recibo, parte de la tienda)	1	2026-11-30 16:27:48	2026-11-30 16:27:48
1907	2	13	2026-04-05	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:01:43	2026-11-30 16:01:43
1925	2	31	2026-04-14	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-30 16:01:54	2026-11-30 16:01:54
1941	2	47	2026-04-21	diario	Ventas al contado según cortes de caja diarios al 21/04/2026	1	2026-11-30 16:02:01	2026-11-30 16:02:01
1956	2	62	2026-04-29	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:02:09	2026-11-30 16:02:09
1970	2	76	2026-05-03	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 16:02:15	2026-11-30 16:02:15
1984	2	90	2026-05-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:02:22	2026-11-30 16:02:22
1998	2	104	2026-05-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:02:30	2026-11-30 16:02:30
2012	2	118	2026-05-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:02:36	2026-11-30 16:02:36
2026	2	132	2026-05-29	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:02:42	2026-11-30 16:02:42
2040	2	146	2026-06-02	diario	Ventas al contado según cortes de caja diarios al 02/06/2026	1	2026-11-30 16:02:49	2026-11-30 16:02:49
2054	2	160	2026-06-08	diario	Pago del recibo de agua (ANDA) del mes anterior (casa y tienda)	1	2026-11-30 16:02:55	2026-11-30 16:02:55
2068	2	174	2026-06-15	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:03:03	2026-11-30 16:03:03
2082	2	188	2026-06-21	diario	Ventas al contado según cortes de caja diarios al 21/06/2026	1	2026-11-30 16:03:10	2026-11-30 16:03:10
2095	2	201	2026-06-28	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:03:15	2026-11-30 16:03:15
2489	3	11	2026-08-04	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:25:11	2026-11-30 16:25:11
2508	3	30	2026-08-13	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:25:21	2026-11-30 16:25:21
2527	3	49	2026-08-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:25:33	2026-11-30 16:25:33
2546	3	68	2026-08-31	diario	Retiro de efectivo de la propietaria para gastos de la casa	1	2026-11-30 16:25:46	2026-11-30 16:25:46
2565	3	87	2026-09-06	diario	Pago del recibo de energía eléctrica del mes anterior (casa y tienda)	1	2026-11-30 16:25:57	2026-11-30 16:25:57
2584	3	106	2026-09-15	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:26:07	2026-11-30 16:26:07
2603	3	125	2026-09-23	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:26:16	2026-11-30 16:26:16
2622	3	144	2026-09-30	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-30 16:26:26	2026-11-30 16:26:26
2641	3	163	2026-10-08	diario	Pago del recibo de agua (ANDA) del mes anterior (casa y tienda)	1	2026-11-30 16:26:35	2026-11-30 16:26:35
2660	3	182	2026-10-18	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:26:46	2026-11-30 16:26:46
2679	3	201	2026-10-25	diario	Ventas al contado según cortes de caja diarios al 25/10/2026	1	2026-11-30 16:26:56	2026-11-30 16:26:56
2698	3	220	2026-11-02	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:27:06	2026-11-30 16:27:06
2717	3	239	2026-11-09	diario	Compra de bolsas plásticas y artículos de limpieza para la tienda con caja chica	1	2026-11-30 16:27:16	2026-11-30 16:27:16
2736	3	258	2026-11-18	diario	Compra de mercadería a Supermercado El Rodeo: pollo Pollo Indio, Tang y chocobitos	1	2026-11-30 16:27:28	2026-11-30 16:27:28
2755	3	277	2026-11-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:27:38	2026-11-30 16:27:38
2774	3	296	2026-11-30	ajuste	Costo de venta: traslado del inventario inicial	1	2026-11-30 16:27:49	2026-11-30 16:27:49
1681	1	4	2026-01-02	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 15:58:49	2026-11-30 15:58:49
1690	1	13	2026-01-05	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 15:58:53	2026-11-30 15:58:53
1699	1	22	2026-01-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 15:58:57	2026-11-30 15:58:57
1708	1	31	2026-01-14	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 15:59:02	2026-11-30 15:59:02
1717	1	40	2026-01-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 15:59:07	2026-11-30 15:59:07
1726	1	49	2026-01-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 15:59:11	2026-11-30 15:59:11
1735	1	58	2026-01-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 15:59:15	2026-11-30 15:59:15
1744	1	67	2026-01-31	diario	Retiro de efectivo de la propietaria para gastos de la casa	1	2026-11-30 15:59:19	2026-11-30 15:59:19
1753	1	76	2026-02-02	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 15:59:24	2026-11-30 15:59:24
1762	1	85	2026-02-06	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 15:59:29	2026-11-30 15:59:29
1771	1	94	2026-02-09	diario	Compra de bolsas plásticas y artículos de limpieza para la tienda	1	2026-11-30 15:59:33	2026-11-30 15:59:33
1887	1	210	2026-03-30	diario	Pago de planilla única de ISSS y AFP del mes	1	2026-11-30 16:00:29	2026-11-30 16:00:29
1908	2	14	2026-04-06	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:01:44	2026-11-30 16:01:44
1926	2	32	2026-04-14	diario	Ventas al contado según cortes de caja diarios al 14/04/2026	1	2026-11-30 16:01:54	2026-11-30 16:01:54
1942	2	48	2026-04-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:02:02	2026-11-30 16:02:02
1957	2	63	2026-04-30	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:02:09	2026-11-30 16:02:09
1971	2	77	2026-05-03	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:02:16	2026-11-30 16:02:16
1985	2	91	2026-05-09	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:02:23	2026-11-30 16:02:23
1999	2	105	2026-05-16	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-30 16:02:31	2026-11-30 16:02:31
2013	2	119	2026-05-22	diario	Compra de bolsas, papel y lapiceros para la tienda	1	2026-11-30 16:02:36	2026-11-30 16:02:36
2027	2	133	2026-05-30	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:02:42	2026-11-30 16:02:42
2041	2	147	2026-06-03	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 16:02:49	2026-11-30 16:02:49
2055	2	161	2026-06-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:02:55	2026-11-30 16:02:55
2069	2	175	2026-06-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:03:04	2026-11-30 16:03:04
2083	2	189	2026-06-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:03:10	2026-11-30 16:03:10
2096	2	202	2026-06-28	diario	Ventas al contado según cortes de caja diarios al 28/06/2026	1	2026-11-30 16:03:15	2026-11-30 16:03:15
2490	3	12	2026-08-04	diario	Ventas al contado según cortes de caja diarios al 04/08/2026	1	2026-11-30 16:25:12	2026-11-30 16:25:12
2509	3	31	2026-08-14	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:25:22	2026-11-30 16:25:22
2528	3	50	2026-08-22	diario	Compra de bolsas, papel y lapiceros para la tienda con caja chica	1	2026-11-30 16:25:34	2026-11-30 16:25:34
2547	3	69	2026-08-31	diario	Depósito mensual de efectivo en la cuenta bancaria	1	2026-11-30 16:25:46	2026-11-30 16:25:46
2566	3	88	2026-09-07	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:25:58	2026-11-30 16:25:58
2585	3	107	2026-09-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:26:07	2026-11-30 16:26:07
2604	3	126	2026-09-24	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:26:17	2026-11-30 16:26:17
2623	3	145	2026-10-01	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:26:27	2026-11-30 16:26:27
2642	3	164	2026-10-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:26:35	2026-11-30 16:26:35
2661	3	183	2026-10-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 16:26:46	2026-11-30 16:26:46
2680	3	202	2026-10-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:26:56	2026-11-30 16:26:56
2699	3	221	2026-11-02	diario	Ventas al contado según cortes de caja diarios al 02/11/2026	1	2026-11-30 16:27:07	2026-11-30 16:27:07
2718	3	240	2026-11-10	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:27:18	2026-11-30 16:27:18
2737	3	259	2026-11-18	diario	Compra de mercadería a Distribuidora Vazeda: pasta dental Colgate, detergente Ultraklin y jabón Protex	1	2026-11-30 16:27:28	2026-11-30 16:27:28
2756	3	278	2026-11-26	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:27:39	2026-11-30 16:27:39
2775	3	297	2026-11-30	ajuste	Costo de venta: traslado de las compras del periodo	1	2026-11-30 16:27:49	2026-11-30 16:27:49
1682	1	5	2026-01-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 15:58:50	2026-11-30 15:58:50
1691	1	14	2026-01-05	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 15:58:54	2026-11-30 15:58:54
1700	1	23	2026-01-09	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 15:58:58	2026-11-30 15:58:58
1709	1	32	2026-01-14	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-30 15:59:02	2026-11-30 15:59:02
1718	1	41	2026-01-18	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 15:59:07	2026-11-30 15:59:07
1727	1	50	2026-01-22	diario	Compra de bolsas, papel y lapiceros para la tienda	1	2026-11-30 15:59:11	2026-11-30 15:59:11
1736	1	59	2026-01-26	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 15:59:15	2026-11-30 15:59:15
1745	1	68	2026-01-31	diario	Depósito mensual de efectivo en la cuenta bancaria	1	2026-11-30 15:59:20	2026-11-30 15:59:20
1754	1	77	2026-02-02	diario	Ventas al contado según cortes de caja diarios al 02/02/2026	1	2026-11-30 15:59:25	2026-11-30 15:59:25
1763	1	86	2026-02-06	diario	Pago del recibo de energía eléctrica del mes anterior (casa y tienda)	1	2026-11-30 15:59:29	2026-11-30 15:59:29
1772	1	95	2026-02-10	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 15:59:34	2026-11-30 15:59:34
1909	2	15	2026-04-06	diario	Pago del recibo de energía eléctrica del mes anterior (casa y tienda)	1	2026-11-30 16:01:45	2026-11-30 16:01:45
1927	2	33	2026-04-15	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:01:55	2026-11-30 16:01:55
1943	2	49	2026-04-22	diario	Compra de bolsas, papel y lapiceros para la tienda	1	2026-11-30 16:02:02	2026-11-30 16:02:02
1958	2	64	2026-04-30	diario	Ventas al contado según cortes de caja diarios al 30/04/2026	1	2026-11-30 16:02:10	2026-11-30 16:02:10
1972	2	78	2026-05-03	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:02:16	2026-11-30 16:02:16
1986	2	92	2026-05-09	diario	Compra de bolsas plásticas y artículos de limpieza para la tienda	1	2026-11-30 16:02:23	2026-11-30 16:02:23
2000	2	106	2026-05-16	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:02:31	2026-11-30 16:02:31
2014	2	120	2026-05-23	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:02:37	2026-11-30 16:02:37
2028	2	134	2026-05-31	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:02:43	2026-11-30 16:02:43
2042	2	148	2026-06-03	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:02:50	2026-11-30 16:02:50
2056	2	162	2026-06-09	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:02:56	2026-11-30 16:02:56
2070	2	176	2026-06-16	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-30 16:03:05	2026-11-30 16:03:05
2176	2	282	2026-07-30	diario	Pago de planilla única de ISSS y AFP del mes	1	2026-11-30 16:03:54	2026-11-30 16:03:54
2491	3	13	2026-08-05	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:25:13	2026-11-30 16:25:13
2510	3	32	2026-08-14	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-30 16:25:23	2026-11-30 16:25:23
2529	3	51	2026-08-23	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:25:34	2026-11-30 16:25:34
2548	3	70	2026-08-31	diario	Comisión bancaria por manejo de cuenta	1	2026-11-30 16:25:47	2026-11-30 16:25:47
2567	3	89	2026-09-07	diario	Ventas al contado según cortes de caja diarios al 07/09/2026	1	2026-11-30 16:25:58	2026-11-30 16:25:58
2586	3	108	2026-09-16	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-30 16:26:08	2026-11-30 16:26:08
2605	3	127	2026-09-24	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-30 16:26:17	2026-11-30 16:26:17
2624	3	146	2026-10-02	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:26:27	2026-11-30 16:26:27
2643	3	165	2026-10-09	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:26:36	2026-11-30 16:26:36
2662	3	184	2026-10-18	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:26:47	2026-11-30 16:26:47
2681	3	203	2026-10-26	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:26:56	2026-11-30 16:26:56
2700	3	222	2026-11-03	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 16:27:07	2026-11-30 16:27:07
2719	3	241	2026-11-10	diario	Pago de planilla única de ISSS y AFP del mes anterior	1	2026-11-30 16:27:18	2026-11-30 16:27:18
2738	3	260	2026-11-18	diario	Ventas al contado según cortes de caja diarios al 18/11/2026	1	2026-11-30 16:27:29	2026-11-30 16:27:29
2757	3	279	2026-11-26	diario	Compra de mercadería a Super Josué: artículos varios (2 productos)	1	2026-11-30 16:27:39	2026-11-30 16:27:39
2776	3	298	2026-11-30	ajuste	Costo de venta: traslado de los gastos sobre compras	1	2026-11-30 16:27:51	2026-11-30 16:27:51
1683	1	6	2026-01-02	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 15:58:50	2026-11-30 15:58:50
1692	1	15	2026-01-06	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 15:58:54	2026-11-30 15:58:54
1701	1	24	2026-01-09	diario	Compra de bolsas plásticas y artículos de limpieza para la tienda	1	2026-11-30 15:58:58	2026-11-30 15:58:58
1710	1	33	2026-01-14	diario	Ventas al contado según cortes de caja diarios al 14/01/2026	1	2026-11-30 15:59:03	2026-11-30 15:59:03
1719	1	42	2026-01-18	diario	Ventas al contado según cortes de caja diarios al 18/01/2026	1	2026-11-30 15:59:08	2026-11-30 15:59:08
1728	1	51	2026-01-23	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 15:59:11	2026-11-30 15:59:11
1737	1	60	2026-01-27	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 15:59:16	2026-11-30 15:59:16
1746	1	69	2026-01-31	diario	Comisión bancaria por manejo de cuenta	1	2026-11-30 15:59:20	2026-11-30 15:59:20
1755	1	78	2026-02-03	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 15:59:25	2026-11-30 15:59:25
1764	1	87	2026-02-07	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 15:59:30	2026-11-30 15:59:30
1773	1	96	2026-02-10	diario	Pago de planilla única de ISSS y AFP del mes anterior	1	2026-11-30 15:59:34	2026-11-30 15:59:34
1785	1	108	2026-02-16	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 15:59:40	2026-11-30 15:59:40
1796	1	119	2026-02-21	diario	Ventas al contado según cortes de caja diarios al 21/02/2026	1	2026-11-30 15:59:46	2026-11-30 15:59:46
1910	2	16	2026-04-07	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:01:45	2026-11-30 16:01:45
1928	2	34	2026-04-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:01:55	2026-11-30 16:01:55
1944	2	50	2026-04-23	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:02:03	2026-11-30 16:02:03
1959	2	65	2026-04-30	diario	Retiro de efectivo de la propietaria para gastos de la casa	1	2026-11-30 16:02:10	2026-11-30 16:02:10
1973	2	79	2026-05-04	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:02:17	2026-11-30 16:02:17
1987	2	93	2026-05-10	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:02:24	2026-11-30 16:02:24
2001	2	107	2026-05-17	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:02:31	2026-11-30 16:02:31
2015	2	121	2026-05-23	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:02:37	2026-11-30 16:02:37
2029	2	135	2026-05-31	diario	Ventas al contado según cortes de caja diarios al 31/05/2026	1	2026-11-30 16:02:43	2026-11-30 16:02:43
2043	2	149	2026-06-03	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:02:50	2026-11-30 16:02:50
2057	2	163	2026-06-09	diario	Compra de bolsas plásticas y artículos de limpieza para la tienda	1	2026-11-30 16:02:56	2026-11-30 16:02:56
2071	2	177	2026-06-16	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:03:05	2026-11-30 16:03:05
2084	2	190	2026-06-22	diario	Compra de bolsas, papel y lapiceros para la tienda	1	2026-11-30 16:03:11	2026-11-30 16:03:11
2492	3	14	2026-08-05	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:25:13	2026-11-30 16:25:13
2511	3	33	2026-08-14	diario	Ventas al contado según cortes de caja diarios al 14/08/2026	1	2026-11-30 16:25:23	2026-11-30 16:25:23
2530	3	52	2026-08-23	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:25:35	2026-11-30 16:25:35
2549	3	71	2026-08-31	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-30 16:25:47	2026-11-30 16:25:47
2568	3	90	2026-09-08	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:25:59	2026-11-30 16:25:59
2587	3	109	2026-09-16	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:26:08	2026-11-30 16:26:08
2606	3	128	2026-09-24	diario	Reposición del fondo de caja chica	1	2026-11-30 16:26:17	2026-11-30 16:26:17
2625	3	147	2026-10-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:26:28	2026-11-30 16:26:28
2644	3	166	2026-10-09	diario	Compra de bolsas plásticas y artículos de limpieza para la tienda con caja chica	1	2026-11-30 16:26:36	2026-11-30 16:26:36
2663	3	185	2026-10-18	diario	Ventas al contado según cortes de caja diarios al 18/10/2026	1	2026-11-30 16:26:47	2026-11-30 16:26:47
2682	3	204	2026-10-27	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:26:57	2026-11-30 16:26:57
2701	3	223	2026-11-03	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:27:08	2026-11-30 16:27:08
2720	3	242	2026-11-11	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:27:19	2026-11-30 16:27:19
2739	3	261	2026-11-19	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:27:29	2026-11-30 16:27:29
2758	3	280	2026-11-27	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:27:40	2026-11-30 16:27:40
2777	3	299	2026-11-30	ajuste	Costo de venta: traslado de las rebajas y devoluciones sobre compras	1	2026-11-30 16:27:51	2026-11-30 16:27:51
1684	1	7	2026-01-02	diario	Ventas al contado según cortes de caja diarios al 02/01/2026	1	2026-11-30 15:58:51	2026-11-30 15:58:51
1693	1	16	2026-01-06	diario	Pago del recibo de energía eléctrica del mes anterior (casa y tienda)	1	2026-11-30 15:58:55	2026-11-30 15:58:55
1702	1	25	2026-01-10	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 15:58:59	2026-11-30 15:58:59
1711	1	34	2026-01-15	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 15:59:03	2026-11-30 15:59:03
1720	1	43	2026-01-19	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 15:59:08	2026-11-30 15:59:08
1729	1	52	2026-01-23	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 15:59:12	2026-11-30 15:59:12
1738	1	61	2026-01-28	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 15:59:16	2026-11-30 15:59:16
1747	1	70	2026-01-31	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-30 15:59:21	2026-11-30 15:59:21
1756	1	79	2026-02-03	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 15:59:26	2026-11-30 15:59:26
1765	1	88	2026-02-07	diario	Ventas al contado según cortes de caja diarios al 07/02/2026	1	2026-11-30 15:59:30	2026-11-30 15:59:30
1774	1	97	2026-02-11	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 15:59:34	2026-11-30 15:59:34
1911	2	17	2026-04-07	diario	Ventas al contado según cortes de caja diarios al 07/04/2026	1	2026-11-30 16:01:45	2026-11-30 16:01:45
1929	2	35	2026-04-16	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-30 16:01:55	2026-11-30 16:01:55
1945	2	51	2026-04-23	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:02:03	2026-11-30 16:02:03
1960	2	66	2026-04-30	diario	Depósito mensual de efectivo en la cuenta bancaria	1	2026-11-30 16:02:11	2026-11-30 16:02:11
1974	2	80	2026-05-04	diario	Ventas al contado según cortes de caja diarios al 04/05/2026	1	2026-11-30 16:02:17	2026-11-30 16:02:17
1988	2	94	2026-05-10	diario	Pago de planilla única de ISSS y AFP del mes anterior	1	2026-11-30 16:02:24	2026-11-30 16:02:24
2002	2	108	2026-05-18	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:02:32	2026-11-30 16:02:32
2016	2	122	2026-05-23	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:02:37	2026-11-30 16:02:37
2030	2	136	2026-05-31	diario	Retiro de efectivo de la propietaria para gastos de la casa	1	2026-11-30 16:02:44	2026-11-30 16:02:44
2044	2	150	2026-06-04	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:02:51	2026-11-30 16:02:51
2058	2	164	2026-06-10	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:02:57	2026-11-30 16:02:57
2072	2	178	2026-06-17	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:03:06	2026-11-30 16:03:06
2085	2	191	2026-06-23	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:03:11	2026-11-30 16:03:11
2097	2	203	2026-06-29	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:03:15	2026-11-30 16:03:15
2493	3	15	2026-08-06	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:25:14	2026-11-30 16:25:14
2512	3	34	2026-08-15	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:25:24	2026-11-30 16:25:24
2531	3	53	2026-08-23	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:25:36	2026-11-30 16:25:36
2550	3	72	2026-08-31	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-30 16:25:48	2026-11-30 16:25:48
2569	3	91	2026-09-08	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:26:00	2026-11-30 16:26:00
2588	3	110	2026-09-17	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:26:09	2026-11-30 16:26:09
2607	3	129	2026-09-25	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:26:18	2026-11-30 16:26:18
2626	3	148	2026-10-02	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:26:28	2026-11-30 16:26:28
2645	3	167	2026-10-10	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:26:37	2026-11-30 16:26:37
2664	3	186	2026-10-19	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:26:47	2026-11-30 16:26:47
2683	3	205	2026-10-28	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:26:57	2026-11-30 16:26:57
2702	3	224	2026-11-03	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:27:08	2026-11-30 16:27:08
2721	3	243	2026-11-11	diario	Ventas al contado según cortes de caja diarios al 11/11/2026	1	2026-11-30 16:27:19	2026-11-30 16:27:19
2740	3	262	2026-11-19	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola 625 ml y 360 ml	1	2026-11-30 16:27:30	2026-11-30 16:27:30
2759	3	281	2026-11-28	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:27:41	2026-11-30 16:27:41
2778	3	300	2026-11-30	ajuste	Inventario final de mercadería según conteo del 30/11/2026	1	2026-11-30 16:27:52	2026-11-30 16:27:52
1786	1	109	2026-02-17	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 15:59:41	2026-11-30 15:59:41
1797	1	120	2026-02-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 15:59:47	2026-11-30 15:59:47
1807	1	130	2026-02-26	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 15:59:51	2026-11-30 15:59:51
1817	1	140	2026-03-01	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 15:59:55	2026-11-30 15:59:55
1827	1	150	2026-03-05	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 15:59:59	2026-11-30 15:59:59
1837	1	160	2026-03-09	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:00:05	2026-11-30 16:00:05
1847	1	170	2026-03-14	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-30 16:00:09	2026-11-30 16:00:09
1857	1	180	2026-03-18	diario	Ventas al contado según cortes de caja diarios al 18/03/2026	1	2026-11-30 16:00:15	2026-11-30 16:00:15
1867	1	190	2026-03-23	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:00:19	2026-11-30 16:00:19
1877	1	200	2026-03-28	diario	Ventas al contado según cortes de caja diarios al 28/03/2026	1	2026-11-30 16:00:24	2026-11-30 16:00:24
1888	1	211	2026-03-30	ajuste	Depreciación del periodo: solo estantes (línea recta, 10 años); vitrina, congelador y refrigeradora ya están depreciados	1	2026-11-30 16:00:30	2026-11-30 16:00:30
2107	2	213	2026-07-02	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:03:20	2026-11-30 16:03:20
2117	2	223	2026-07-05	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:03:25	2026-11-30 16:03:25
2127	2	233	2026-07-09	diario	Compra de bolsas plásticas y artículos de limpieza para la tienda	1	2026-11-30 16:03:30	2026-11-30 16:03:30
2137	2	243	2026-07-14	diario	Ventas al contado según cortes de caja diarios al 14/07/2026	1	2026-11-30 16:03:35	2026-11-30 16:03:35
2147	2	253	2026-07-19	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:03:39	2026-11-30 16:03:39
2157	2	263	2026-07-23	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:03:44	2026-11-30 16:03:44
1787	1	110	2026-02-18	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 15:59:42	2026-11-30 15:59:42
1798	1	121	2026-02-22	diario	Compra de bolsas, papel y lapiceros para la tienda	1	2026-11-30 15:59:47	2026-11-30 15:59:47
1808	1	131	2026-02-27	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 15:59:52	2026-11-30 15:59:52
1818	1	141	2026-03-02	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 15:59:56	2026-11-30 15:59:56
1828	1	151	2026-03-05	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:00:00	2026-11-30 16:00:00
1838	1	161	2026-03-09	diario	Compra de bolsas plásticas y artículos de limpieza para la tienda	1	2026-11-30 16:00:05	2026-11-30 16:00:05
1848	1	171	2026-03-14	diario	Ventas al contado según cortes de caja diarios al 14/03/2026	1	2026-11-30 16:00:10	2026-11-30 16:00:10
1858	1	181	2026-03-19	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:00:15	2026-11-30 16:00:15
1868	1	191	2026-03-23	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:00:20	2026-11-30 16:00:20
1878	1	201	2026-03-29	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:00:25	2026-11-30 16:00:25
1889	1	212	2026-03-30	ajuste	Energía eléctrica de marzo pendiente de pago (60 % del recibo, parte de la tienda)	1	2026-11-30 16:00:30	2026-11-30 16:00:30
1912	2	18	2026-04-08	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:01:46	2026-11-30 16:01:46
1930	2	36	2026-04-16	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:01:56	2026-11-30 16:01:56
1946	2	52	2026-04-23	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:02:04	2026-11-30 16:02:04
1961	2	67	2026-04-30	diario	Comisión bancaria por manejo de cuenta	1	2026-11-30 16:02:11	2026-11-30 16:02:11
1975	2	81	2026-05-05	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:02:18	2026-11-30 16:02:18
1989	2	95	2026-05-11	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:02:26	2026-11-30 16:02:26
2003	2	109	2026-05-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 16:02:32	2026-11-30 16:02:32
2017	2	123	2026-05-24	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:02:38	2026-11-30 16:02:38
2031	2	137	2026-05-31	diario	Depósito mensual de efectivo en la cuenta bancaria	1	2026-11-30 16:02:44	2026-11-30 16:02:44
2045	2	151	2026-06-04	diario	Ventas al contado según cortes de caja diarios al 04/06/2026	1	2026-11-30 16:02:51	2026-11-30 16:02:51
2059	2	165	2026-06-10	diario	Pago de planilla única de ISSS y AFP del mes anterior	1	2026-11-30 16:02:58	2026-11-30 16:02:58
2073	2	179	2026-06-18	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:03:06	2026-11-30 16:03:06
2086	2	192	2026-06-23	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:03:11	2026-11-30 16:03:11
2098	2	204	2026-06-30	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:03:16	2026-11-30 16:03:16
2108	2	214	2026-07-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:03:20	2026-11-30 16:03:20
2118	2	224	2026-07-06	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:03:25	2026-11-30 16:03:25
2128	2	234	2026-07-10	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:03:30	2026-11-30 16:03:30
2138	2	244	2026-07-15	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:03:36	2026-11-30 16:03:36
2148	2	254	2026-07-19	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:03:40	2026-11-30 16:03:40
2158	2	264	2026-07-24	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:03:44	2026-11-30 16:03:44
2167	2	273	2026-07-29	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:03:49	2026-11-30 16:03:49
2177	2	283	2026-07-30	ajuste	Depreciación del periodo: solo estantes (línea recta, 10 años); vitrina, congelador y refrigeradora ya están depreciados	1	2026-11-30 16:03:54	2026-11-30 16:03:54
2494	3	16	2026-08-06	diario	Pago del recibo de energía eléctrica del mes anterior (casa y tienda)	1	2026-11-30 16:25:14	2026-11-30 16:25:14
2513	3	35	2026-08-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:25:25	2026-11-30 16:25:25
2532	3	54	2026-08-24	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:25:36	2026-11-30 16:25:36
2551	3	73	2026-08-31	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-30 16:25:49	2026-11-30 16:25:49
2570	3	92	2026-09-08	diario	Pago del recibo de agua (ANDA) del mes anterior (casa y tienda)	1	2026-11-30 16:26:00	2026-11-30 16:26:00
2589	3	111	2026-09-18	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:26:09	2026-11-30 16:26:09
2608	3	130	2026-09-25	diario	Ventas al contado según cortes de caja diarios al 25/09/2026	1	2026-11-30 16:26:19	2026-11-30 16:26:19
2627	3	149	2026-10-02	diario	Ventas al contado según cortes de caja diarios al 02/10/2026	1	2026-11-30 16:26:28	2026-11-30 16:26:28
2646	3	168	2026-10-10	diario	Pago de planilla única de ISSS y AFP del mes anterior	1	2026-11-30 16:26:37	2026-11-30 16:26:37
2665	3	187	2026-10-19	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:26:48	2026-11-30 16:26:48
2684	3	206	2026-10-28	diario	Ventas al contado según cortes de caja diarios al 28/10/2026	1	2026-11-30 16:26:58	2026-11-30 16:26:58
2703	3	225	2026-11-04	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:27:09	2026-11-30 16:27:09
2722	3	244	2026-11-12	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:27:20	2026-11-30 16:27:20
2741	3	263	2026-11-20	diario	Compra de mercadería a Pan Sinaí: pan dulce y galletas (pre-pedido N.º 18297)	1	2026-11-30 16:27:30	2026-11-30 16:27:30
2760	3	282	2026-11-28	diario	Ventas al contado según cortes de caja diarios al 28/11/2026	1	2026-11-30 16:27:41	2026-11-30 16:27:41
1788	1	111	2026-02-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 15:59:42	2026-11-30 15:59:42
1799	1	122	2026-02-23	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 15:59:47	2026-11-30 15:59:47
1809	1	132	2026-02-28	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 15:59:52	2026-11-30 15:59:52
1819	1	142	2026-03-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 15:59:56	2026-11-30 15:59:56
1829	1	152	2026-03-06	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:00:00	2026-11-30 16:00:00
1839	1	162	2026-03-10	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:00:05	2026-11-30 16:00:05
1849	1	172	2026-03-15	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:00:10	2026-11-30 16:00:10
1859	1	182	2026-03-19	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:00:16	2026-11-30 16:00:16
1869	1	192	2026-03-24	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:00:21	2026-11-30 16:00:21
1879	1	202	2026-03-30	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:00:25	2026-11-30 16:00:25
1890	1	213	2026-03-30	ajuste	Costo de venta: traslado del inventario inicial	1	2026-11-30 16:00:31	2026-11-30 16:00:31
1913	2	19	2026-04-08	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:01:46	2026-11-30 16:01:46
1931	2	37	2026-04-17	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:01:56	2026-11-30 16:01:56
1947	2	53	2026-04-24	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:02:04	2026-11-30 16:02:04
1962	2	68	2026-04-30	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-30 16:02:12	2026-11-30 16:02:12
1976	2	82	2026-05-05	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:02:18	2026-11-30 16:02:18
1990	2	96	2026-05-11	diario	Ventas al contado según cortes de caja diarios al 11/05/2026	1	2026-11-30 16:02:26	2026-11-30 16:02:26
2004	2	110	2026-05-18	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:02:33	2026-11-30 16:02:33
2018	2	124	2026-05-24	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-30 16:02:38	2026-11-30 16:02:38
2032	2	138	2026-05-31	diario	Comisión bancaria por manejo de cuenta	1	2026-11-30 16:02:44	2026-11-30 16:02:44
2046	2	152	2026-06-05	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:02:52	2026-11-30 16:02:52
2060	2	166	2026-06-11	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:02:59	2026-11-30 16:02:59
2074	2	180	2026-06-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 16:03:07	2026-11-30 16:03:07
2087	2	193	2026-06-23	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 16:03:12	2026-11-30 16:03:12
2099	2	205	2026-06-30	diario	Ventas al contado según cortes de caja diarios al 30/06/2026	1	2026-11-30 16:03:16	2026-11-30 16:03:16
2109	2	215	2026-07-02	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:03:21	2026-11-30 16:03:21
2119	2	225	2026-07-06	diario	Pago del recibo de energía eléctrica del mes anterior (casa y tienda)	1	2026-11-30 16:03:26	2026-11-30 16:03:26
2129	2	235	2026-07-10	diario	Pago de planilla única de ISSS y AFP del mes anterior	1	2026-11-30 16:03:31	2026-11-30 16:03:31
2139	2	245	2026-07-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:03:36	2026-11-30 16:03:36
2149	2	255	2026-07-20	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:03:40	2026-11-30 16:03:40
2159	2	265	2026-07-24	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-30 16:03:45	2026-11-30 16:03:45
2168	2	274	2026-07-30	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:03:50	2026-11-30 16:03:50
2178	2	284	2026-07-30	ajuste	Energía eléctrica de julio pendiente de pago (60 % del recibo, parte de la tienda)	1	2026-11-30 16:03:55	2026-11-30 16:03:55
2495	3	17	2026-08-07	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:25:14	2026-11-30 16:25:14
2514	3	36	2026-08-16	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-30 16:25:25	2026-11-30 16:25:25
2533	3	55	2026-08-24	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-30 16:25:38	2026-11-30 16:25:38
2552	3	74	2026-09-01	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:25:49	2026-11-30 16:25:49
2571	3	93	2026-09-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:26:01	2026-11-30 16:26:01
2590	3	112	2026-09-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 16:26:09	2026-11-30 16:26:09
2609	3	131	2026-09-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:26:19	2026-11-30 16:26:19
2628	3	150	2026-10-03	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 16:26:29	2026-11-30 16:26:29
2647	3	169	2026-10-11	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:26:38	2026-11-30 16:26:38
2666	3	188	2026-10-20	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:26:49	2026-11-30 16:26:49
2685	3	207	2026-10-29	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:26:58	2026-11-30 16:26:58
2704	3	226	2026-11-04	diario	Ventas al contado según cortes de caja diarios al 04/11/2026	1	2026-11-30 16:27:09	2026-11-30 16:27:09
2723	3	245	2026-11-12	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:27:20	2026-11-30 16:27:20
2742	3	264	2026-11-21	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:27:31	2026-11-30 16:27:31
2761	3	283	2026-11-29	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:27:42	2026-11-30 16:27:42
1789	1	112	2026-02-18	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 15:59:43	2026-11-30 15:59:43
1800	1	123	2026-02-23	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 15:59:48	2026-11-30 15:59:48
1810	1	133	2026-02-28	diario	Ventas al contado según cortes de caja diarios al 28/02/2026	1	2026-11-30 15:59:52	2026-11-30 15:59:52
1820	1	143	2026-03-02	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 15:59:57	2026-11-30 15:59:57
1830	1	153	2026-03-06	diario	Pago del recibo de energía eléctrica del mes anterior (casa y tienda)	1	2026-11-30 16:00:01	2026-11-30 16:00:01
1840	1	163	2026-03-10	diario	Pago de planilla única de ISSS y AFP del mes anterior	1	2026-11-30 16:00:06	2026-11-30 16:00:06
1850	1	173	2026-03-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:00:11	2026-11-30 16:00:11
1860	1	183	2026-03-20	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:00:16	2026-11-30 16:00:16
1870	1	193	2026-03-24	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-30 16:00:21	2026-11-30 16:00:21
1880	1	203	2026-03-30	diario	Ventas al contado según cortes de caja diarios al 30/03/2026	1	2026-11-30 16:00:26	2026-11-30 16:00:26
1891	1	214	2026-03-30	ajuste	Costo de venta: traslado de las compras del periodo	1	2026-11-30 16:00:31	2026-11-30 16:00:31
1914	2	20	2026-04-08	diario	Pago del recibo de agua (ANDA) del mes anterior (casa y tienda)	1	2026-11-30 16:01:47	2026-11-30 16:01:47
1932	2	38	2026-04-18	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:01:57	2026-11-30 16:01:57
1948	2	54	2026-04-24	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-30 16:02:05	2026-11-30 16:02:05
1963	2	69	2026-04-30	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-30 16:02:12	2026-11-30 16:02:12
1977	2	83	2026-05-06	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:02:19	2026-11-30 16:02:19
1991	2	97	2026-05-12	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:02:27	2026-11-30 16:02:27
2005	2	111	2026-05-18	diario	Ventas al contado según cortes de caja diarios al 18/05/2026	1	2026-11-30 16:02:33	2026-11-30 16:02:33
2019	2	125	2026-05-25	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:02:39	2026-11-30 16:02:39
2033	2	139	2026-05-31	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-30 16:02:45	2026-11-30 16:02:45
2047	2	153	2026-06-05	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:02:52	2026-11-30 16:02:52
2061	2	167	2026-06-11	diario	Ventas al contado según cortes de caja diarios al 11/06/2026	1	2026-11-30 16:03:00	2026-11-30 16:03:00
2075	2	181	2026-06-18	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:03:07	2026-11-30 16:03:07
2088	2	194	2026-06-24	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:03:12	2026-11-30 16:03:12
2100	2	206	2026-06-30	diario	Retiro de efectivo de la propietaria para gastos de la casa	1	2026-11-30 16:03:16	2026-11-30 16:03:16
2110	2	216	2026-07-02	diario	Ventas al contado según cortes de caja diarios al 02/07/2026	1	2026-11-30 16:03:21	2026-11-30 16:03:21
2120	2	226	2026-07-07	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:03:26	2026-11-30 16:03:26
2130	2	236	2026-07-11	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:03:31	2026-11-30 16:03:31
2140	2	246	2026-07-16	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-30 16:03:37	2026-11-30 16:03:37
2150	2	256	2026-07-21	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:03:41	2026-11-30 16:03:41
2160	2	266	2026-07-25	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:03:45	2026-11-30 16:03:45
2169	2	275	2026-07-30	diario	Ventas al contado según cortes de caja diarios al 30/07/2026	1	2026-11-30 16:03:50	2026-11-30 16:03:50
2179	2	285	2026-07-30	ajuste	Costo de venta: traslado del inventario inicial	1	2026-11-30 16:03:55	2026-11-30 16:03:55
2496	3	18	2026-08-07	diario	Ventas al contado según cortes de caja diarios al 07/08/2026	1	2026-11-30 16:25:15	2026-11-30 16:25:15
2515	3	37	2026-08-16	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:25:26	2026-11-30 16:25:26
2534	3	56	2026-08-24	diario	Reposición del fondo de caja chica	1	2026-11-30 16:25:39	2026-11-30 16:25:39
2553	3	75	2026-09-02	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-30 16:25:50	2026-11-30 16:25:50
2572	3	94	2026-09-09	diario	Compra de mercadería a distribuidora de embutidos: jamón, salchichas y mortadela	1	2026-11-30 16:26:01	2026-11-30 16:26:01
2591	3	113	2026-09-18	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:26:10	2026-11-30 16:26:10
2610	3	132	2026-09-26	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:26:19	2026-11-30 16:26:19
2629	3	151	2026-10-03	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:26:29	2026-11-30 16:26:29
2648	3	170	2026-10-11	diario	Ventas al contado según cortes de caja diarios al 11/10/2026	1	2026-11-30 16:26:39	2026-11-30 16:26:39
2667	3	189	2026-10-21	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:26:49	2026-11-30 16:26:49
2686	3	208	2026-10-30	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:26:59	2026-11-30 16:26:59
2705	3	227	2026-11-05	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:27:10	2026-11-30 16:27:10
2724	3	246	2026-11-13	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:27:21	2026-11-30 16:27:21
2743	3	265	2026-11-21	diario	Devolución de pan vencido a Pan Bimbo y Pan Sinaí (reintegro en efectivo)	1	2026-11-30 16:27:31	2026-11-30 16:27:31
2762	3	284	2026-11-30	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:27:42	2026-11-30 16:27:42
1790	1	113	2026-02-18	diario	Ventas al contado según cortes de caja diarios al 18/02/2026	1	2026-11-30 15:59:43	2026-11-30 15:59:43
1801	1	124	2026-02-23	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-30 15:59:48	2026-11-30 15:59:48
1811	1	134	2026-02-28	diario	Retiro de efectivo de la propietaria para gastos de la casa	1	2026-11-30 15:59:53	2026-11-30 15:59:53
1821	1	144	2026-03-02	diario	Ventas al contado según cortes de caja diarios al 02/03/2026	1	2026-11-30 15:59:57	2026-11-30 15:59:57
1831	1	154	2026-03-07	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:00:01	2026-11-30 16:00:01
1841	1	164	2026-03-11	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:00:06	2026-11-30 16:00:06
1851	1	174	2026-03-16	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-30 16:00:11	2026-11-30 16:00:11
1861	1	184	2026-03-21	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-30 16:00:17	2026-11-30 16:00:17
1871	1	194	2026-03-25	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:00:21	2026-11-30 16:00:21
1881	1	204	2026-03-30	diario	Retiro de efectivo de la propietaria para gastos de la casa	1	2026-11-30 16:00:26	2026-11-30 16:00:26
1892	1	215	2026-03-30	ajuste	Costo de venta: traslado de los gastos sobre compras	1	2026-11-30 16:00:31	2026-11-30 16:00:31
1915	2	21	2026-04-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:01:48	2026-11-30 16:01:48
1933	2	39	2026-04-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 16:01:57	2026-11-30 16:01:57
1949	2	55	2026-04-25	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:02:05	2026-11-30 16:02:05
1964	2	70	2026-04-30	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-30 16:02:13	2026-11-30 16:02:13
1978	2	84	2026-05-06	diario	Pago del recibo de energía eléctrica del mes anterior (casa y tienda)	1	2026-11-30 16:02:20	2026-11-30 16:02:20
1992	2	98	2026-05-12	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:02:27	2026-11-30 16:02:27
2006	2	112	2026-05-19	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:02:33	2026-11-30 16:02:33
2020	2	126	2026-05-25	diario	Ventas al contado según cortes de caja diarios al 25/05/2026	1	2026-11-30 16:02:39	2026-11-30 16:02:39
2034	2	140	2026-05-31	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-30 16:02:46	2026-11-30 16:02:46
2048	2	154	2026-06-06	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:02:53	2026-11-30 16:02:53
2062	2	168	2026-06-12	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:03:00	2026-11-30 16:03:00
2076	2	182	2026-06-18	diario	Ventas al contado según cortes de caja diarios al 18/06/2026	1	2026-11-30 16:03:08	2026-11-30 16:03:08
2089	2	195	2026-06-24	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-30 16:03:12	2026-11-30 16:03:12
2101	2	207	2026-06-30	diario	Depósito mensual de efectivo en la cuenta bancaria	1	2026-11-30 16:03:17	2026-11-30 16:03:17
2111	2	217	2026-07-03	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-30 16:03:22	2026-11-30 16:03:22
2121	2	227	2026-07-07	diario	Ventas al contado según cortes de caja diarios al 07/07/2026	1	2026-11-30 16:03:27	2026-11-30 16:03:27
2131	2	237	2026-07-11	diario	Ventas al contado según cortes de caja diarios al 11/07/2026	1	2026-11-30 16:03:32	2026-11-30 16:03:32
2141	2	247	2026-07-16	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:03:37	2026-11-30 16:03:37
2151	2	257	2026-07-21	diario	Devolución de pan vencido a Pan Bimbo y Pan Sinaí (reintegro en efectivo)	1	2026-11-30 16:03:41	2026-11-30 16:03:41
2161	2	267	2026-07-25	diario	Ventas al contado según cortes de caja diarios al 25/07/2026	1	2026-11-30 16:03:46	2026-11-30 16:03:46
2170	2	276	2026-07-30	diario	Retiro de efectivo de la propietaria para gastos de la casa	1	2026-11-30 16:03:51	2026-11-30 16:03:51
2180	2	286	2026-07-30	ajuste	Costo de venta: traslado de las compras del periodo	1	2026-11-30 16:03:56	2026-11-30 16:03:56
2497	3	19	2026-08-08	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-30 16:25:15	2026-11-30 16:25:15
2516	3	38	2026-08-17	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:25:27	2026-11-30 16:25:27
2535	3	57	2026-08-25	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta, Agua Cristal y otras bebidas	1	2026-11-30 16:25:39	2026-11-30 16:25:39
2554	3	76	2026-09-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-30 16:25:51	2026-11-30 16:25:51
2573	3	95	2026-09-09	diario	Compra de bolsas plásticas y artículos de limpieza para la tienda con caja chica	1	2026-11-30 16:26:02	2026-11-30 16:26:02
2592	3	114	2026-09-18	diario	Ventas al contado según cortes de caja diarios al 18/09/2026	1	2026-11-30 16:26:11	2026-11-30 16:26:11
2611	3	133	2026-09-27	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-30 16:26:20	2026-11-30 16:26:20
2630	3	152	2026-10-03	diario	Transporte de mercadería en pick-up (parte de la tienda)	1	2026-11-30 16:26:30	2026-11-30 16:26:30
2649	3	171	2026-10-12	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-30 16:26:39	2026-11-30 16:26:39
2668	3	190	2026-10-21	diario	Devolución de pan vencido a Pan Bimbo y Pan Sinaí (reintegro en efectivo)	1	2026-11-30 16:26:50	2026-11-30 16:26:50
2687	3	209	2026-10-31	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-30 16:26:59	2026-11-30 16:26:59
2706	3	228	2026-11-05	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-30 16:27:11	2026-11-30 16:27:11
2725	3	247	2026-11-14	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-30 16:27:21	2026-11-30 16:27:21
2744	3	266	2026-11-21	diario	Ventas al contado según cortes de caja diarios al 21/11/2026	1	2026-11-30 16:27:32	2026-11-30 16:27:32
2763	3	285	2026-11-30	diario	Compra de mercadería a Super Josué: Coca-Cola 1.25 L y azúcar Del Cañal (7 productos)	1	2026-11-30 16:27:43	2026-11-30 16:27:43
\.


--
-- Data for Name: periodos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.periodos (id, empresa_id, nombre, fecha_inicio, fecha_fin, estado, created_at, updated_at) FROM stdin;
1	1	Enero - Marzo 2026	2026-01-01	2026-03-30	abierto	2026-11-29 21:43:14	2026-11-29 21:43:14
2	1	Abril - Julio 2026	2026-04-01	2026-07-30	abierto	2026-11-29 21:43:55	2026-11-29 21:43:55
3	1	Agosto - Noviembre 2026	2026-08-01	2026-11-30	abierto	2026-11-29 21:46:53	2026-11-29 21:46:53
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (id, username, email, email_verified_at, password, is_admin, remember_token, created_at, updated_at) FROM stdin;
1	admin	admin@example.com	2026-11-29 19:57:59	$2y$12$kbf3KBrUV1Gp30E6t18Z5uoe2kRgH.EulbVIEiJst3EVMI7p/IwDK	t	YzDDc5GL7t	2026-11-29 19:58:00	2026-11-29 19:58:00
\.


--
-- Data for Name: verificaciones_economicas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.verificaciones_economicas (id, decision_id, alternativa_id, user_id, calculo, manual, resultado, contexto, porcentaje, completa, coinciden_todos, provisional, observaciones, created_at, updated_at) FROM stdin;
1	1	1	1	{"alternativa_id":1,"alternativa":"A: Congelador nuevo","decision_id":1,"decision":"Renovar la refrigeraci\\u00f3n de la tienda","tmar":0.15,"tasa_isr":0.25,"despues_impuestos":false,"metodo":"lr","nombre_metodo":"L\\u00ednea recta","anio":1,"escudo_fiscal":true,"perdida_valor":0.15,"crecimiento_costo":0.08,"origen_costo":"Sistema de costos","provisional":true,"vida_economica_proyectada":true,"datos":{"inversion":780,"vida_util":10,"valor_salvamento":80,"beneficio_anual":900,"costo_operacion":256.84,"flujo_anual":643.16},"valores":{"vpn":2467.6460058941557,"tir":82.27355762576917,"caue":491.6835562376908,"bc":2.2041728021218545,"depreciacion":70,"valor_libros":710,"fedi":499.87000000000006,"vida_economica":5,"caue_minimo":476.32291668294505}}	{"vpn":2467.65,"tir":82.27,"caue":491.68,"bc":2.204,"depreciacion":70,"valor_libros":710,"fedi":499.87,"vida_economica":5,"caue_minimo":476.32}	{"filas":[{"clave":"vpn","nombre":"Valor presente neto (VPN)","unidad":"$","decimales":2,"sistema":2467.6460058941557,"manual":2467.65,"diferencia":0.003994105844412843,"error_relativo":0.00016185894714528036,"tolerancia":0.01,"estado":"coincide"},{"clave":"tir","nombre":"Tasa interna de rendimiento (TIR)","unidad":"%","decimales":2,"sistema":82.27355762576917,"manual":82.27,"diferencia":0.003557625769175843,"error_relativo":0.004324142375559006,"tolerancia":0.01,"estado":"coincide"},{"clave":"caue","nombre":"Valor anual equivalente neto","unidad":"$","decimales":2,"sistema":491.6835562376908,"manual":491.68,"diferencia":0.003556237690816033,"error_relativo":0.0007232777353849248,"tolerancia":0.01,"estado":"coincide"},{"clave":"bc","nombre":"Relaci\\u00f3n beneficio\\/costo","unidad":"","decimales":3,"sistema":2.2041728021218545,"manual":2.204,"diferencia":0.00017280212185433186,"error_relativo":0.007839771985571335,"tolerancia":0.001,"estado":"coincide"},{"clave":"depreciacion","nombre":"Depreciaci\\u00f3n del a\\u00f1o seleccionado","unidad":"$","decimales":2,"sistema":70,"manual":70,"diferencia":0,"error_relativo":0,"tolerancia":0.01,"estado":"coincide"},{"clave":"valor_libros","nombre":"Valor en libros","unidad":"$","decimales":2,"sistema":710,"manual":710,"diferencia":0,"error_relativo":0,"tolerancia":0.01,"estado":"coincide"},{"clave":"fedi","nombre":"Flujo de efectivo despu\\u00e9s de impuestos","unidad":"$","decimales":2,"sistema":499.87000000000006,"manual":499.87,"diferencia":5.684341886080802e-14,"error_relativo":1.1371640398665253e-14,"tolerancia":0.01,"estado":"coincide"},{"clave":"vida_economica","nombre":"Vida econ\\u00f3mica \\u00f3ptima","unidad":"a\\u00f1os","decimales":0,"sistema":5,"manual":5,"diferencia":0,"error_relativo":0,"tolerancia":0,"estado":"coincide"},{"clave":"caue_minimo","nombre":"CAUE m\\u00ednimo de vida econ\\u00f3mica","unidad":"$","decimales":2,"sistema":476.32291668294505,"manual":476.32,"diferencia":0.0029166829450559817,"error_relativo":0.0006123331132936889,"tolerancia":0.01,"estado":"coincide"}],"total":9,"aplicables":9,"evaluados":9,"coincidentes":9,"diferentes":0,"pendientes":0,"no_disponibles":0,"invalidos":0,"porcentaje":100,"completa":true,"coinciden_todos":true,"provisional":true}	{"empresa_id":1,"empresa":"Tienda Lilian","periodo_id":3,"periodo":"Agosto - Noviembre 2026","usuario":"admin","fecha_verificacion":"2026-11-29 23:07:47","evidencias":[]}	100.00	t	t	t	Valores manuales calculados de forma independiente fuera del sistema con las fórmulas de la guía: VPN = −P + FE(P/A) + VS(P/F); VA = VPN(A/P); B/C = VP beneficios / VP costos; depreciación en línea recta (P − VS)/n; FEDI = (B − CO − D)(1 − t) + D; vida económica con pérdida de valor de 15 % anual y crecimiento del costo de 8 % anual. PENDIENTE: repetir el cálculo a mano con factores de tabla y adjuntarlo como anexo. Datos provisionales.	2026-11-29 23:07:47	2026-11-29 23:07:47
2	1	1	1	{"alternativa_id":1,"alternativa":"A: Congelador nuevo","decision_id":1,"decision":"Renovar la refrigeraci\\u00f3n de la tienda","tmar":0.15,"tasa_isr":0.25,"despues_impuestos":true,"metodo":"lr","nombre_metodo":"L\\u00ednea recta","anio":1,"escudo_fiscal":true,"perdida_valor":0.15,"crecimiento_costo":0.08,"origen_costo":"Sistema de costos","provisional":true,"vida_economica_proyectada":true,"datos":{"inversion":780,"vida_util":10,"valor_salvamento":80,"beneficio_anual":900,"costo_operacion":256.84,"flujo_anual":643.16},"valores":{"vpn":1748.506649495504,"tir":63.668610274326035,"caue":348.393556237691,"bc":1.631598053607611,"depreciacion":70,"valor_libros":710,"fedi":499.87000000000006,"vida_economica":5,"caue_minimo":476.32291668294505}}	{"vpn":1748.51,"tir":63.67,"caue":348.39,"bc":1.632,"depreciacion":70,"valor_libros":710,"fedi":499.87,"vida_economica":5,"caue_minimo":476.32}	{"filas":[{"clave":"vpn","nombre":"Valor presente neto (VPN)","unidad":"$","decimales":2,"sistema":1748.506649495504,"manual":1748.51,"diferencia":0.0033505044959838415,"error_relativo":0.00019162091816754377,"tolerancia":0.01,"estado":"coincide"},{"clave":"tir","nombre":"Tasa interna de rendimiento (TIR)","unidad":"%","decimales":2,"sistema":63.668610274326035,"manual":63.67,"diferencia":0.0013897256739667796,"error_relativo":0.002182748560050128,"tolerancia":0.01,"estado":"coincide"},{"clave":"caue","nombre":"Valor anual equivalente neto","unidad":"$","decimales":2,"sistema":348.393556237691,"manual":348.39,"diferencia":0.0035562376909865634,"error_relativo":0.0010207530039850466,"tolerancia":0.01,"estado":"coincide"},{"clave":"bc","nombre":"Relaci\\u00f3n beneficio\\/costo","unidad":"","decimales":3,"sistema":1.631598053607611,"manual":1.632,"diferencia":0.00040194639238899654,"error_relativo":0.024635135565420463,"tolerancia":0.001,"estado":"coincide"},{"clave":"depreciacion","nombre":"Depreciaci\\u00f3n del a\\u00f1o seleccionado","unidad":"$","decimales":2,"sistema":70,"manual":70,"diferencia":0,"error_relativo":0,"tolerancia":0.01,"estado":"coincide"},{"clave":"valor_libros","nombre":"Valor en libros","unidad":"$","decimales":2,"sistema":710,"manual":710,"diferencia":0,"error_relativo":0,"tolerancia":0.01,"estado":"coincide"},{"clave":"fedi","nombre":"Flujo de efectivo despu\\u00e9s de impuestos","unidad":"$","decimales":2,"sistema":499.87000000000006,"manual":499.87,"diferencia":5.684341886080802e-14,"error_relativo":1.1371640398665253e-14,"tolerancia":0.01,"estado":"coincide"},{"clave":"vida_economica","nombre":"Vida econ\\u00f3mica \\u00f3ptima","unidad":"a\\u00f1os","decimales":0,"sistema":5,"manual":5,"diferencia":0,"error_relativo":0,"tolerancia":0,"estado":"coincide"},{"clave":"caue_minimo","nombre":"CAUE m\\u00ednimo de vida econ\\u00f3mica","unidad":"$","decimales":2,"sistema":476.32291668294505,"manual":476.32,"diferencia":0.0029166829450559817,"error_relativo":0.0006123331132936889,"tolerancia":0.01,"estado":"coincide"}],"total":9,"aplicables":9,"evaluados":9,"coincidentes":9,"diferentes":0,"pendientes":0,"no_disponibles":0,"invalidos":0,"porcentaje":100,"completa":true,"coinciden_todos":true,"provisional":true}	{"empresa_id":1,"empresa":"Tienda Lilian","periodo_id":3,"periodo":"Agosto - Noviembre 2026","usuario":"admin","fecha_verificacion":"2026-11-29 23:07:47","evidencias":[]}	100.00	t	t	t	Valores manuales calculados de forma independiente fuera del sistema con las fórmulas de la guía: VPN = −P + FE(P/A) + VS(P/F); VA = VPN(A/P); B/C = VP beneficios / VP costos; depreciación en línea recta (P − VS)/n; FEDI = (B − CO − D)(1 − t) + D; vida económica con pérdida de valor de 15 % anual y crecimiento del costo de 8 % anual. PENDIENTE: repetir el cálculo a mano con factores de tabla y adjuntarlo como anexo. Datos provisionales.	2026-11-29 23:07:47	2026-11-29 23:07:47
3	1	2	1	{"alternativa_id":2,"alternativa":"B: Congelador usado","decision_id":1,"decision":"Renovar la refrigeraci\\u00f3n de la tienda","tmar":0.15,"tasa_isr":0.25,"despues_impuestos":false,"metodo":"lr","nombre_metodo":"L\\u00ednea recta","anio":1,"escudo_fiscal":true,"perdida_valor":0.15,"crecimiento_costo":0.08,"origen_costo":"Sistema de costos","provisional":true,"vida_economica_proyectada":true,"datos":{"inversion":360,"vida_util":5,"valor_salvamento":40,"beneficio_anual":780,"costo_operacion":468.88,"flujo_anual":311.12},"valores":{"vpn":702.8095635052391,"tir":82.61925686104225,"caue":209.65902321231104,"bc":1.367602945860853,"depreciacion":64,"valor_libros":296,"fedi":249.34,"vida_economica":1,"caue_minimo":576.8800000000003}}	{"vpn":702.81,"tir":82.62,"caue":209.66,"bc":1.368,"depreciacion":64,"valor_libros":296,"fedi":249.34,"vida_economica":1,"caue_minimo":576.88}	{"filas":[{"clave":"vpn","nombre":"Valor presente neto (VPN)","unidad":"$","decimales":2,"sistema":702.8095635052391,"manual":702.81,"diferencia":0.00043649476083373884,"error_relativo":6.210711741837089e-5,"tolerancia":0.01,"estado":"coincide"},{"clave":"tir","nombre":"Tasa interna de rendimiento (TIR)","unidad":"%","decimales":2,"sistema":82.61925686104225,"manual":82.62,"diferencia":0.0007431389577590153,"error_relativo":0.000899474270276849,"tolerancia":0.01,"estado":"coincide"},{"clave":"caue","nombre":"Valor anual equivalente neto","unidad":"$","decimales":2,"sistema":209.65902321231104,"manual":209.66,"diferencia":0.0009767876889554827,"error_relativo":0.00046589346548960096,"tolerancia":0.01,"estado":"coincide"},{"clave":"bc","nombre":"Relaci\\u00f3n beneficio\\/costo","unidad":"","decimales":3,"sistema":1.367602945860853,"manual":1.368,"diferencia":0.00039705413914714605,"error_relativo":0.02903285199471517,"tolerancia":0.001,"estado":"coincide"},{"clave":"depreciacion","nombre":"Depreciaci\\u00f3n del a\\u00f1o seleccionado","unidad":"$","decimales":2,"sistema":64,"manual":64,"diferencia":0,"error_relativo":0,"tolerancia":0.01,"estado":"coincide"},{"clave":"valor_libros","nombre":"Valor en libros","unidad":"$","decimales":2,"sistema":296,"manual":296,"diferencia":0,"error_relativo":0,"tolerancia":0.01,"estado":"coincide"},{"clave":"fedi","nombre":"Flujo de efectivo despu\\u00e9s de impuestos","unidad":"$","decimales":2,"sistema":249.34,"manual":249.34,"diferencia":0,"error_relativo":0,"tolerancia":0.01,"estado":"coincide"},{"clave":"vida_economica","nombre":"Vida econ\\u00f3mica \\u00f3ptima","unidad":"a\\u00f1os","decimales":0,"sistema":1,"manual":1,"diferencia":0,"error_relativo":0,"tolerancia":0,"estado":"coincide"},{"clave":"caue_minimo","nombre":"CAUE m\\u00ednimo de vida econ\\u00f3mica","unidad":"$","decimales":2,"sistema":576.8800000000003,"manual":576.88,"diferencia":3.410605131648481e-13,"error_relativo":5.912157002580223e-14,"tolerancia":0.01,"estado":"coincide"}],"total":9,"aplicables":9,"evaluados":9,"coincidentes":9,"diferentes":0,"pendientes":0,"no_disponibles":0,"invalidos":0,"porcentaje":100,"completa":true,"coinciden_todos":true,"provisional":true}	{"empresa_id":1,"empresa":"Tienda Lilian","periodo_id":3,"periodo":"Agosto - Noviembre 2026","usuario":"admin","fecha_verificacion":"2026-11-29 23:07:47","evidencias":[]}	100.00	t	t	t	Valores manuales calculados de forma independiente fuera del sistema con las fórmulas de la guía: VPN = −P + FE(P/A) + VS(P/F); VA = VPN(A/P); B/C = VP beneficios / VP costos; depreciación en línea recta (P − VS)/n; FEDI = (B − CO − D)(1 − t) + D; vida económica con pérdida de valor de 15 % anual y crecimiento del costo de 8 % anual. PENDIENTE: repetir el cálculo a mano con factores de tabla y adjuntarlo como anexo. Datos provisionales.	2026-11-29 23:07:47	2026-11-29 23:07:47
4	1	3	1	{"alternativa_id":3,"alternativa":"C: Reparar el congelador actual","decision_id":1,"decision":"Renovar la refrigeraci\\u00f3n de la tienda","tmar":0.15,"tasa_isr":0.25,"despues_impuestos":false,"metodo":"lr","nombre_metodo":"L\\u00ednea recta","anio":1,"escudo_fiscal":true,"perdida_valor":0.15,"crecimiento_costo":0.08,"origen_costo":"Sistema de costos","provisional":true,"vida_economica_proyectada":true,"datos":{"inversion":290,"vida_util":3,"valor_salvamento":30,"beneficio_anual":600,"costo_operacion":759.36,"flujo_anual":-159.36},"valores":{"vpn":-634.1292676912961,"tir":null,"caue":-277.7340100791938,"bc":0.6835783883387005,"depreciacion":86.67,"valor_libros":203.33,"fedi":-97.85250000000003,"vida_economica":1,"caue_minimo":846.3600000000007}}	{"vpn":-634.13,"caue":-277.73,"bc":0.684,"depreciacion":86.67,"valor_libros":203.33,"fedi":-97.85,"vida_economica":1,"caue_minimo":846.36}	{"filas":[{"clave":"vpn","nombre":"Valor presente neto (VPN)","unidad":"$","decimales":2,"sistema":-634.1292676912961,"manual":-634.13,"diferencia":0.0007323087038457743,"error_relativo":0.00011548255870793104,"tolerancia":0.01,"estado":"coincide"},{"clave":"tir","nombre":"Tasa interna de rendimiento (TIR)","unidad":"%","decimales":2,"sistema":null,"manual":null,"diferencia":null,"error_relativo":null,"tolerancia":0.01,"estado":"no_disponible"},{"clave":"caue","nombre":"Valor anual equivalente neto","unidad":"$","decimales":2,"sistema":-277.7340100791938,"manual":-277.73,"diferencia":0.004010079193790261,"error_relativo":0.0014438560090810689,"tolerancia":0.01,"estado":"coincide"},{"clave":"bc","nombre":"Relaci\\u00f3n beneficio\\/costo","unidad":"","decimales":3,"sistema":0.6835783883387005,"manual":0.684,"diferencia":0.00042161166129950356,"error_relativo":0.06167714902809401,"tolerancia":0.001,"estado":"coincide"},{"clave":"depreciacion","nombre":"Depreciaci\\u00f3n del a\\u00f1o seleccionado","unidad":"$","decimales":2,"sistema":86.67,"manual":86.67,"diferencia":0,"error_relativo":0,"tolerancia":0.01,"estado":"coincide"},{"clave":"valor_libros","nombre":"Valor en libros","unidad":"$","decimales":2,"sistema":203.33,"manual":203.33,"diferencia":0,"error_relativo":0,"tolerancia":0.01,"estado":"coincide"},{"clave":"fedi","nombre":"Flujo de efectivo despu\\u00e9s de impuestos","unidad":"$","decimales":2,"sistema":-97.85250000000003,"manual":-97.85,"diferencia":0.002500000000040359,"error_relativo":0.002554865741846512,"tolerancia":0.01,"estado":"coincide"},{"clave":"vida_economica","nombre":"Vida econ\\u00f3mica \\u00f3ptima","unidad":"a\\u00f1os","decimales":0,"sistema":1,"manual":1,"diferencia":0,"error_relativo":0,"tolerancia":0,"estado":"coincide"},{"clave":"caue_minimo","nombre":"CAUE m\\u00ednimo de vida econ\\u00f3mica","unidad":"$","decimales":2,"sistema":846.3600000000007,"manual":846.36,"diferencia":6.821210263296962e-13,"error_relativo":8.059466732001696e-14,"tolerancia":0.01,"estado":"coincide"}],"total":9,"aplicables":8,"evaluados":8,"coincidentes":8,"diferentes":0,"pendientes":0,"no_disponibles":1,"invalidos":0,"porcentaje":100,"completa":true,"coinciden_todos":true,"provisional":true}	{"empresa_id":1,"empresa":"Tienda Lilian","periodo_id":3,"periodo":"Agosto - Noviembre 2026","usuario":"admin","fecha_verificacion":"2026-11-29 23:07:48","evidencias":[]}	100.00	t	t	t	Valores manuales calculados de forma independiente fuera del sistema con las fórmulas de la guía: VPN = −P + FE(P/A) + VS(P/F); VA = VPN(A/P); B/C = VP beneficios / VP costos; depreciación en línea recta (P − VS)/n; FEDI = (B − CO − D)(1 − t) + D; vida económica con pérdida de valor de 15 % anual y crecimiento del costo de 8 % anual. PENDIENTE: repetir el cálculo a mano con factores de tabla y adjuntarlo como anexo. Datos provisionales.	2026-11-29 23:07:48	2026-11-29 23:07:48
5	1	1	1	{"alternativa_id":1,"alternativa":"A: Congelador nuevo","decision_id":1,"decision":"Renovar la refrigeraci\\u00f3n de la tienda","tmar":0.12,"tasa_isr":0.1,"despues_impuestos":false,"metodo":"lr","nombre_metodo":"L\\u00ednea recta","anio":1,"escudo_fiscal":true,"perdida_valor":0.15,"crecimiento_costo":0.08,"origen_costo":"Sistema de costos","provisional":true,"vida_economica_proyectada":true,"datos":{"inversion":700,"vida_util":10,"valor_salvamento":70,"beneficio_anual":2007.5,"costo_operacion":250.04,"flujo_anual":1757.46},"valores":{"vpn":9252.579090072306,"tir":251.0649197052698,"caue":1637.5599765792972,"bc":5.426555314121928,"depreciacion":63,"valor_libros":637,"fedi":1588.0140000000001,"vida_economica":4,"caue_minimo":432.6365981577324}}	{"vpn":9252.58,"tir":251.06,"caue":1637.56,"bc":5.427,"depreciacion":63,"valor_libros":637,"fedi":1588.01,"vida_economica":4,"caue_minimo":432.64}	{"filas":[{"clave":"vpn","nombre":"Valor presente neto (VPN)","unidad":"$","decimales":2,"sistema":9252.579090072306,"manual":9252.58,"diferencia":0.0009099276940105483,"error_relativo":9.834314142603428e-6,"tolerancia":0.01,"estado":"coincide"},{"clave":"tir","nombre":"Tasa interna de rendimiento (TIR)","unidad":"%","decimales":2,"sistema":251.0649197052698,"manual":251.06,"diferencia":0.004919705269799124,"error_relativo":0.001959535117679708,"tolerancia":0.01,"estado":"coincide"},{"clave":"caue","nombre":"Valor anual equivalente neto","unidad":"$","decimales":2,"sistema":1637.5599765792972,"manual":1637.56,"diferencia":2.342070274607977e-5,"error_relativo":1.4302195388900093e-6,"tolerancia":0.01,"estado":"coincide"},{"clave":"bc","nombre":"Relaci\\u00f3n beneficio\\/costo","unidad":"","decimales":3,"sistema":5.426555314121928,"manual":5.427,"diferencia":0.0004446858780715601,"error_relativo":0.008194625362323701,"tolerancia":0.001,"estado":"coincide"},{"clave":"depreciacion","nombre":"Depreciaci\\u00f3n del a\\u00f1o seleccionado","unidad":"$","decimales":2,"sistema":63,"manual":63,"diferencia":0,"error_relativo":0,"tolerancia":0.01,"estado":"coincide"},{"clave":"valor_libros","nombre":"Valor en libros","unidad":"$","decimales":2,"sistema":637,"manual":637,"diferencia":0,"error_relativo":0,"tolerancia":0.01,"estado":"coincide"},{"clave":"fedi","nombre":"Flujo de efectivo despu\\u00e9s de impuestos","unidad":"$","decimales":2,"sistema":1588.0140000000001,"manual":1588.01,"diferencia":0.004000000000132786,"error_relativo":0.00025188694810831554,"tolerancia":0.01,"estado":"coincide"},{"clave":"vida_economica","nombre":"Vida econ\\u00f3mica \\u00f3ptima","unidad":"a\\u00f1os","decimales":0,"sistema":4,"manual":4,"diferencia":0,"error_relativo":0,"tolerancia":0,"estado":"coincide"},{"clave":"caue_minimo","nombre":"CAUE m\\u00ednimo de vida econ\\u00f3mica","unidad":"$","decimales":2,"sistema":432.6365981577324,"manual":432.64,"diferencia":0.0034018422675785587,"error_relativo":0.0007863047837525529,"tolerancia":0.01,"estado":"coincide"}],"total":9,"aplicables":9,"evaluados":9,"coincidentes":9,"diferentes":0,"pendientes":0,"no_disponibles":0,"invalidos":0,"porcentaje":100,"completa":true,"coinciden_todos":true,"provisional":true}	{"empresa_id":1,"empresa":"Tienda Lilian","periodo_id":3,"periodo":"Agosto - Noviembre 2026","usuario":"admin","fecha_verificacion":"2026-11-30 16:07:32","evidencias":[]}	100.00	t	t	t	Cálculo de control hecho fuera de la aplicación con las fórmulas de la guía y los datos de la entrevista a la propietaria (01/10/2026): VPN = −P + FE(P/A) + VS(P/F); VA = VPN(A/P); B/C = VP beneficios / VP costos; depreciación en línea recta; FEDI = (B − CO − D)(1 − t) + D; vida económica con 15 % de pérdida de valor y 8 % de crecimiento del costo. PENDIENTE: que el equipo lo repita a mano con factores de tabla y lo adjunte como anexo.	2026-11-30 16:07:32	2026-11-30 16:07:32
6	1	1	1	{"alternativa_id":1,"alternativa":"A: Congelador nuevo","decision_id":1,"decision":"Renovar la refrigeraci\\u00f3n de la tienda","tmar":0.12,"tasa_isr":0.1,"despues_impuestos":true,"metodo":"lr","nombre_metodo":"L\\u00ednea recta","anio":1,"escudo_fiscal":true,"perdida_valor":0.15,"crecimiento_costo":0.08,"origen_costo":"Sistema de costos","provisional":true,"vida_economica_proyectada":true,"datos":{"inversion":700,"vida_util":10,"valor_salvamento":70,"beneficio_anual":2007.5,"costo_operacion":250.04,"flujo_anual":1757.46},"valores":{"vpn":8295.171398800196,"tir":226.85767590184702,"caue":1468.1139765792968,"bc":3.7218242832262303,"depreciacion":63,"valor_libros":637,"fedi":1588.0140000000001,"vida_economica":4,"caue_minimo":432.6365981577324}}	{"vpn":8295.17,"tir":226.86,"caue":1468.11,"bc":3.722,"depreciacion":63,"valor_libros":637,"fedi":1588.01,"vida_economica":4,"caue_minimo":432.64}	{"filas":[{"clave":"vpn","nombre":"Valor presente neto (VPN)","unidad":"$","decimales":2,"sistema":8295.171398800196,"manual":8295.17,"diferencia":0.0013988001956022345,"error_relativo":1.6862824507816143e-5,"tolerancia":0.01,"estado":"coincide"},{"clave":"tir","nombre":"Tasa interna de rendimiento (TIR)","unidad":"%","decimales":2,"sistema":226.85767590184702,"manual":226.86,"diferencia":0.002324098152996612,"error_relativo":0.0010244741086046232,"tolerancia":0.01,"estado":"coincide"},{"clave":"caue","nombre":"Valor anual equivalente neto","unidad":"$","decimales":2,"sistema":1468.1139765792968,"manual":1468.11,"diferencia":0.003976579296931959,"error_relativo":0.0002708631182844116,"tolerancia":0.01,"estado":"coincide"},{"clave":"bc","nombre":"Relaci\\u00f3n beneficio\\/costo","unidad":"","decimales":3,"sistema":3.7218242832262303,"manual":3.722,"diferencia":0.0001757167737697074,"error_relativo":0.004721253890508471,"tolerancia":0.001,"estado":"coincide"},{"clave":"depreciacion","nombre":"Depreciaci\\u00f3n del a\\u00f1o seleccionado","unidad":"$","decimales":2,"sistema":63,"manual":63,"diferencia":0,"error_relativo":0,"tolerancia":0.01,"estado":"coincide"},{"clave":"valor_libros","nombre":"Valor en libros","unidad":"$","decimales":2,"sistema":637,"manual":637,"diferencia":0,"error_relativo":0,"tolerancia":0.01,"estado":"coincide"},{"clave":"fedi","nombre":"Flujo de efectivo despu\\u00e9s de impuestos","unidad":"$","decimales":2,"sistema":1588.0140000000001,"manual":1588.01,"diferencia":0.004000000000132786,"error_relativo":0.00025188694810831554,"tolerancia":0.01,"estado":"coincide"},{"clave":"vida_economica","nombre":"Vida econ\\u00f3mica \\u00f3ptima","unidad":"a\\u00f1os","decimales":0,"sistema":4,"manual":4,"diferencia":0,"error_relativo":0,"tolerancia":0,"estado":"coincide"},{"clave":"caue_minimo","nombre":"CAUE m\\u00ednimo de vida econ\\u00f3mica","unidad":"$","decimales":2,"sistema":432.6365981577324,"manual":432.64,"diferencia":0.0034018422675785587,"error_relativo":0.0007863047837525529,"tolerancia":0.01,"estado":"coincide"}],"total":9,"aplicables":9,"evaluados":9,"coincidentes":9,"diferentes":0,"pendientes":0,"no_disponibles":0,"invalidos":0,"porcentaje":100,"completa":true,"coinciden_todos":true,"provisional":true}	{"empresa_id":1,"empresa":"Tienda Lilian","periodo_id":3,"periodo":"Agosto - Noviembre 2026","usuario":"admin","fecha_verificacion":"2026-11-30 16:07:33","evidencias":[]}	100.00	t	t	t	Cálculo de control hecho fuera de la aplicación con las fórmulas de la guía y los datos de la entrevista a la propietaria (01/10/2026): VPN = −P + FE(P/A) + VS(P/F); VA = VPN(A/P); B/C = VP beneficios / VP costos; depreciación en línea recta; FEDI = (B − CO − D)(1 − t) + D; vida económica con 15 % de pérdida de valor y 8 % de crecimiento del costo. PENDIENTE: que el equipo lo repita a mano con factores de tabla y lo adjunte como anexo.	2026-11-30 16:07:33	2026-11-30 16:07:33
7	1	2	1	{"alternativa_id":2,"alternativa":"B: Congelador usado","decision_id":1,"decision":"Renovar la refrigeraci\\u00f3n de la tienda","tmar":0.12,"tasa_isr":0.1,"despues_impuestos":false,"metodo":"lr","nombre_metodo":"L\\u00ednea recta","anio":1,"escudo_fiscal":true,"perdida_valor":0.15,"crecimiento_costo":0.08,"origen_costo":"Sistema de costos","provisional":true,"vida_economica_proyectada":true,"datos":{"inversion":500,"vida_util":4,"valor_salvamento":50,"beneficio_anual":1204.5,"costo_operacion":561.08,"flujo_anual":643.42},"valores":{"vpn":1486.067220526603,"tir":124.07137918425724,"caue":489.26450366243915,"bc":1.6840607131046639,"depreciacion":112.5,"valor_libros":387.5,"fedi":590.328,"vida_economica":1,"caue_minimo":696.0799999999995}}	{"vpn":1486.07,"tir":124.07,"caue":489.26,"bc":1.684,"depreciacion":112.5,"valor_libros":387.5,"fedi":590.33,"vida_economica":1,"caue_minimo":696.08}	{"filas":[{"clave":"vpn","nombre":"Valor presente neto (VPN)","unidad":"$","decimales":2,"sistema":1486.067220526603,"manual":1486.07,"diferencia":0.0027794733969130903,"error_relativo":0.00018703550946559173,"tolerancia":0.01,"estado":"coincide"},{"clave":"tir","nombre":"Tasa interna de rendimiento (TIR)","unidad":"%","decimales":2,"sistema":124.07137918425724,"manual":124.07,"diferencia":0.0013791842572459245,"error_relativo":0.0011116054857403582,"tolerancia":0.01,"estado":"coincide"},{"clave":"caue","nombre":"Valor anual equivalente neto","unidad":"$","decimales":2,"sistema":489.26450366243915,"manual":489.26,"diferencia":0.004503662439162781,"error_relativo":0.000920496460595477,"tolerancia":0.01,"estado":"coincide"},{"clave":"bc","nombre":"Relaci\\u00f3n beneficio\\/costo","unidad":"","decimales":3,"sistema":1.6840607131046639,"manual":1.684,"diferencia":6.07131046639342e-5,"error_relativo":0.0036051612742634474,"tolerancia":0.001,"estado":"coincide"},{"clave":"depreciacion","nombre":"Depreciaci\\u00f3n del a\\u00f1o seleccionado","unidad":"$","decimales":2,"sistema":112.5,"manual":112.5,"diferencia":0,"error_relativo":0,"tolerancia":0.01,"estado":"coincide"},{"clave":"valor_libros","nombre":"Valor en libros","unidad":"$","decimales":2,"sistema":387.5,"manual":387.5,"diferencia":0,"error_relativo":0,"tolerancia":0.01,"estado":"coincide"},{"clave":"fedi","nombre":"Flujo de efectivo despu\\u00e9s de impuestos","unidad":"$","decimales":2,"sistema":590.328,"manual":590.33,"diferencia":0.002000000000066393,"error_relativo":0.0003387947039724345,"tolerancia":0.01,"estado":"coincide"},{"clave":"vida_economica","nombre":"Vida econ\\u00f3mica \\u00f3ptima","unidad":"a\\u00f1os","decimales":0,"sistema":1,"manual":1,"diferencia":0,"error_relativo":0,"tolerancia":0,"estado":"coincide"},{"clave":"caue_minimo","nombre":"CAUE m\\u00ednimo de vida econ\\u00f3mica","unidad":"$","decimales":2,"sistema":696.0799999999995,"manual":696.08,"diferencia":5.684341886080801e-13,"error_relativo":8.166219236410766e-14,"tolerancia":0.01,"estado":"coincide"}],"total":9,"aplicables":9,"evaluados":9,"coincidentes":9,"diferentes":0,"pendientes":0,"no_disponibles":0,"invalidos":0,"porcentaje":100,"completa":true,"coinciden_todos":true,"provisional":true}	{"empresa_id":1,"empresa":"Tienda Lilian","periodo_id":3,"periodo":"Agosto - Noviembre 2026","usuario":"admin","fecha_verificacion":"2026-11-30 16:07:33","evidencias":[]}	100.00	t	t	t	Cálculo de control hecho fuera de la aplicación con las fórmulas de la guía y los datos de la entrevista a la propietaria (01/10/2026): VPN = −P + FE(P/A) + VS(P/F); VA = VPN(A/P); B/C = VP beneficios / VP costos; depreciación en línea recta; FEDI = (B − CO − D)(1 − t) + D; vida económica con 15 % de pérdida de valor y 8 % de crecimiento del costo. PENDIENTE: que el equipo lo repita a mano con factores de tabla y lo adjunte como anexo.	2026-11-30 16:07:33	2026-11-30 16:07:33
8	1	3	1	{"alternativa_id":3,"alternativa":"C: Reparar el congelador actual","decision_id":1,"decision":"Renovar la refrigeraci\\u00f3n de la tienda","tmar":0.12,"tasa_isr":0.1,"despues_impuestos":false,"metodo":"lr","nombre_metodo":"L\\u00ednea recta","anio":1,"escudo_fiscal":true,"perdida_valor":0.15,"crecimiento_costo":0.08,"origen_costo":"Sistema de costos","provisional":true,"vida_economica_proyectada":true,"datos":{"inversion":350,"vida_util":1,"valor_salvamento":0,"beneficio_anual":0,"costo_operacion":1134.44,"flujo_anual":-1134.44},"valores":{"vpn":-1362.892857142857,"tir":null,"caue":-1526.439999999999,"bc":0,"depreciacion":350,"valor_libros":0,"fedi":-985.9960000000001,"vida_economica":1,"caue_minimo":1228.9399999999991}}	{"vpn":-1362.89,"caue":-1526.44,"bc":0,"depreciacion":350,"valor_libros":0,"fedi":-986,"vida_economica":1,"caue_minimo":1228.94}	{"filas":[{"clave":"vpn","nombre":"Valor presente neto (VPN)","unidad":"$","decimales":2,"sistema":-1362.892857142857,"manual":-1362.89,"diferencia":0.0028571428570103308,"error_relativo":0.00020963811219907566,"tolerancia":0.01,"estado":"coincide"},{"clave":"tir","nombre":"Tasa interna de rendimiento (TIR)","unidad":"%","decimales":2,"sistema":null,"manual":null,"diferencia":null,"error_relativo":null,"tolerancia":0.01,"estado":"no_disponible"},{"clave":"caue","nombre":"Valor anual equivalente neto","unidad":"$","decimales":2,"sistema":-1526.439999999999,"manual":-1526.44,"diferencia":1.1368683772161603e-12,"error_relativo":7.44784188842117e-14,"tolerancia":0.01,"estado":"coincide"},{"clave":"bc","nombre":"Relaci\\u00f3n beneficio\\/costo","unidad":"","decimales":3,"sistema":0,"manual":0,"diferencia":0,"error_relativo":null,"tolerancia":0.001,"estado":"coincide"},{"clave":"depreciacion","nombre":"Depreciaci\\u00f3n del a\\u00f1o seleccionado","unidad":"$","decimales":2,"sistema":350,"manual":350,"diferencia":0,"error_relativo":0,"tolerancia":0.01,"estado":"coincide"},{"clave":"valor_libros","nombre":"Valor en libros","unidad":"$","decimales":2,"sistema":0,"manual":0,"diferencia":0,"error_relativo":null,"tolerancia":0.01,"estado":"coincide"},{"clave":"fedi","nombre":"Flujo de efectivo despu\\u00e9s de impuestos","unidad":"$","decimales":2,"sistema":-985.9960000000001,"manual":-986,"diferencia":0.0039999999999054126,"error_relativo":0.00040568115894034176,"tolerancia":0.01,"estado":"coincide"},{"clave":"vida_economica","nombre":"Vida econ\\u00f3mica \\u00f3ptima","unidad":"a\\u00f1os","decimales":0,"sistema":1,"manual":1,"diferencia":0,"error_relativo":0,"tolerancia":0,"estado":"coincide"},{"clave":"caue_minimo","nombre":"CAUE m\\u00ednimo de vida econ\\u00f3mica","unidad":"$","decimales":2,"sistema":1228.9399999999991,"manual":1228.94,"diferencia":9.094947017729282e-13,"error_relativo":7.400643658542557e-14,"tolerancia":0.01,"estado":"coincide"}],"total":9,"aplicables":8,"evaluados":8,"coincidentes":8,"diferentes":0,"pendientes":0,"no_disponibles":1,"invalidos":0,"porcentaje":100,"completa":true,"coinciden_todos":true,"provisional":true}	{"empresa_id":1,"empresa":"Tienda Lilian","periodo_id":3,"periodo":"Agosto - Noviembre 2026","usuario":"admin","fecha_verificacion":"2026-11-30 16:07:34","evidencias":[]}	100.00	t	t	t	Cálculo de control hecho fuera de la aplicación con las fórmulas de la guía y los datos de la entrevista a la propietaria (01/10/2026): VPN = −P + FE(P/A) + VS(P/F); VA = VPN(A/P); B/C = VP beneficios / VP costos; depreciación en línea recta; FEDI = (B − CO − D)(1 − t) + D; vida económica con 15 % de pérdida de valor y 8 % de crecimiento del costo. PENDIENTE: que el equipo lo repita a mano con factores de tabla y lo adjunte como anexo.	2026-11-30 16:07:34	2026-11-30 16:07:34
\.


--
-- Name: alternativas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.alternativas_id_seq', 3, true);


--
-- Name: costeo_elementos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.costeo_elementos_id_seq', 24, true);


--
-- Name: costeos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.costeos_id_seq', 6, true);


--
-- Name: cuentas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.cuentas_id_seq', 88, true);


--
-- Name: decisiones_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.decisiones_id_seq', 1, true);


--
-- Name: detalle_partidas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.detalle_partidas_id_seq', 5914, true);


--
-- Name: empresas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.empresas_id_seq', 1, true);


--
-- Name: evidenciables_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.evidenciables_id_seq', 32, true);


--
-- Name: evidencias_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.evidencias_id_seq', 18, true);


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.failed_jobs_id_seq', 1, false);


--
-- Name: jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.jobs_id_seq', 1, false);


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.migrations_id_seq', 12, true);


--
-- Name: partidas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.partidas_id_seq', 2778, true);


--
-- Name: periodos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.periodos_id_seq', 3, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 1, true);


--
-- Name: verificaciones_economicas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.verificaciones_economicas_id_seq', 8, true);


--
-- Name: alternativas alternativas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alternativas
    ADD CONSTRAINT alternativas_pkey PRIMARY KEY (id);


--
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- Name: costeo_elementos costeo_elementos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.costeo_elementos
    ADD CONSTRAINT costeo_elementos_pkey PRIMARY KEY (id);


--
-- Name: costeos costeos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.costeos
    ADD CONSTRAINT costeos_pkey PRIMARY KEY (id);


--
-- Name: cuentas cuentas_codigo_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cuentas
    ADD CONSTRAINT cuentas_codigo_unique UNIQUE (codigo);


--
-- Name: cuentas cuentas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cuentas
    ADD CONSTRAINT cuentas_pkey PRIMARY KEY (id);


--
-- Name: decisiones decisiones_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.decisiones
    ADD CONSTRAINT decisiones_pkey PRIMARY KEY (id);


--
-- Name: detalle_partidas detalle_partidas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.detalle_partidas
    ADD CONSTRAINT detalle_partidas_pkey PRIMARY KEY (id);


--
-- Name: empresas empresas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.empresas
    ADD CONSTRAINT empresas_pkey PRIMARY KEY (id);


--
-- Name: evidenciables evidenciables_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.evidenciables
    ADD CONSTRAINT evidenciables_pkey PRIMARY KEY (id);


--
-- Name: evidenciables evidenciables_unico; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.evidenciables
    ADD CONSTRAINT evidenciables_unico UNIQUE (evidencia_id, evidenciable_type, evidenciable_id, campo);


--
-- Name: evidencias evidencias_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.evidencias
    ADD CONSTRAINT evidencias_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: partidas partidas_periodo_id_numero_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.partidas
    ADD CONSTRAINT partidas_periodo_id_numero_unique UNIQUE (periodo_id, numero);


--
-- Name: partidas partidas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.partidas
    ADD CONSTRAINT partidas_pkey PRIMARY KEY (id);


--
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- Name: periodos periodos_empresa_id_nombre_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.periodos
    ADD CONSTRAINT periodos_empresa_id_nombre_unique UNIQUE (empresa_id, nombre);


--
-- Name: periodos periodos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.periodos
    ADD CONSTRAINT periodos_pkey PRIMARY KEY (id);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_unique UNIQUE (username);


--
-- Name: verificaciones_economicas verificaciones_economicas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.verificaciones_economicas
    ADD CONSTRAINT verificaciones_economicas_pkey PRIMARY KEY (id);


--
-- Name: cache_expiration_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX cache_expiration_index ON public.cache USING btree (expiration);


--
-- Name: cache_locks_expiration_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX cache_locks_expiration_index ON public.cache_locks USING btree (expiration);


--
-- Name: evidenciables_evidenciable_type_evidenciable_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX evidenciables_evidenciable_type_evidenciable_id_index ON public.evidenciables USING btree (evidenciable_type, evidenciable_id);


--
-- Name: failed_jobs_connection_queue_failed_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX failed_jobs_connection_queue_failed_at_index ON public.failed_jobs USING btree (connection, queue, failed_at);


--
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- Name: partidas_periodo_id_fecha_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX partidas_periodo_id_fecha_index ON public.partidas USING btree (periodo_id, fecha);


--
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- Name: verif_decision_alt_fecha_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX verif_decision_alt_fecha_idx ON public.verificaciones_economicas USING btree (decision_id, alternativa_id, created_at);


--
-- Name: verif_estado_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX verif_estado_idx ON public.verificaciones_economicas USING btree (provisional, coinciden_todos);


--
-- Name: alternativas alternativas_costeo_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alternativas
    ADD CONSTRAINT alternativas_costeo_id_foreign FOREIGN KEY (costeo_id) REFERENCES public.costeos(id) ON DELETE SET NULL;


--
-- Name: alternativas alternativas_decision_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alternativas
    ADD CONSTRAINT alternativas_decision_id_foreign FOREIGN KEY (decision_id) REFERENCES public.decisiones(id) ON DELETE CASCADE;


--
-- Name: costeo_elementos costeo_elementos_costeo_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.costeo_elementos
    ADD CONSTRAINT costeo_elementos_costeo_id_foreign FOREIGN KEY (costeo_id) REFERENCES public.costeos(id) ON DELETE CASCADE;


--
-- Name: costeo_elementos costeo_elementos_cuenta_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.costeo_elementos
    ADD CONSTRAINT costeo_elementos_cuenta_id_foreign FOREIGN KEY (cuenta_id) REFERENCES public.cuentas(id) ON DELETE SET NULL;


--
-- Name: cuentas cuentas_padre_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cuentas
    ADD CONSTRAINT cuentas_padre_id_foreign FOREIGN KEY (padre_id) REFERENCES public.cuentas(id) ON DELETE RESTRICT;


--
-- Name: detalle_partidas detalle_partidas_cuenta_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.detalle_partidas
    ADD CONSTRAINT detalle_partidas_cuenta_id_foreign FOREIGN KEY (cuenta_id) REFERENCES public.cuentas(id) ON DELETE RESTRICT;


--
-- Name: detalle_partidas detalle_partidas_partida_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.detalle_partidas
    ADD CONSTRAINT detalle_partidas_partida_id_foreign FOREIGN KEY (partida_id) REFERENCES public.partidas(id) ON DELETE CASCADE;


--
-- Name: evidenciables evidenciables_evidencia_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.evidenciables
    ADD CONSTRAINT evidenciables_evidencia_id_foreign FOREIGN KEY (evidencia_id) REFERENCES public.evidencias(id) ON DELETE CASCADE;


--
-- Name: evidencias evidencias_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.evidencias
    ADD CONSTRAINT evidencias_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: partidas partidas_periodo_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.partidas
    ADD CONSTRAINT partidas_periodo_id_foreign FOREIGN KEY (periodo_id) REFERENCES public.periodos(id) ON DELETE RESTRICT;


--
-- Name: partidas partidas_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.partidas
    ADD CONSTRAINT partidas_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: periodos periodos_empresa_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.periodos
    ADD CONSTRAINT periodos_empresa_id_foreign FOREIGN KEY (empresa_id) REFERENCES public.empresas(id) ON DELETE RESTRICT;


--
-- Name: verificaciones_economicas verificaciones_economicas_alternativa_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.verificaciones_economicas
    ADD CONSTRAINT verificaciones_economicas_alternativa_id_foreign FOREIGN KEY (alternativa_id) REFERENCES public.alternativas(id) ON DELETE SET NULL;


--
-- Name: verificaciones_economicas verificaciones_economicas_decision_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.verificaciones_economicas
    ADD CONSTRAINT verificaciones_economicas_decision_id_foreign FOREIGN KEY (decision_id) REFERENCES public.decisiones(id) ON DELETE SET NULL;


--
-- Name: verificaciones_economicas verificaciones_economicas_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.verificaciones_economicas
    ADD CONSTRAINT verificaciones_economicas_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- PostgreSQL database dump complete
--

\unrestrict hGvLKervtzSvuq2eQKDHw9hriGgFxwAN9C2N6sghnlJzlRfqSAaCdkOfUl0goPt

