--
-- PostgreSQL database dump
--

\restrict ag2bkwx4PNfUEJ0FPudQPUOp6NDWWCZhT5it9egAjF10LTAvhvD4gQ4MqtdlQ3F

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

ALTER TABLE IF EXISTS ONLY public.verificaciones_economicas DROP CONSTRAINT IF EXISTS verificaciones_economicas_user_id_foreign;
ALTER TABLE IF EXISTS ONLY public.verificaciones_economicas DROP CONSTRAINT IF EXISTS verificaciones_economicas_decision_id_foreign;
ALTER TABLE IF EXISTS ONLY public.verificaciones_economicas DROP CONSTRAINT IF EXISTS verificaciones_economicas_alternativa_id_foreign;
ALTER TABLE IF EXISTS ONLY public.periodos DROP CONSTRAINT IF EXISTS periodos_empresa_id_foreign;
ALTER TABLE IF EXISTS ONLY public.partidas DROP CONSTRAINT IF EXISTS partidas_user_id_foreign;
ALTER TABLE IF EXISTS ONLY public.partidas DROP CONSTRAINT IF EXISTS partidas_periodo_id_foreign;
ALTER TABLE IF EXISTS ONLY public.evidencias DROP CONSTRAINT IF EXISTS evidencias_user_id_foreign;
ALTER TABLE IF EXISTS ONLY public.evidenciables DROP CONSTRAINT IF EXISTS evidenciables_evidencia_id_foreign;
ALTER TABLE IF EXISTS ONLY public.detalle_partidas DROP CONSTRAINT IF EXISTS detalle_partidas_partida_id_foreign;
ALTER TABLE IF EXISTS ONLY public.detalle_partidas DROP CONSTRAINT IF EXISTS detalle_partidas_cuenta_id_foreign;
ALTER TABLE IF EXISTS ONLY public.cuentas DROP CONSTRAINT IF EXISTS cuentas_padre_id_foreign;
ALTER TABLE IF EXISTS ONLY public.costeo_elementos DROP CONSTRAINT IF EXISTS costeo_elementos_cuenta_id_foreign;
ALTER TABLE IF EXISTS ONLY public.costeo_elementos DROP CONSTRAINT IF EXISTS costeo_elementos_costeo_id_foreign;
ALTER TABLE IF EXISTS ONLY public.alternativas DROP CONSTRAINT IF EXISTS alternativas_decision_id_foreign;
ALTER TABLE IF EXISTS ONLY public.alternativas DROP CONSTRAINT IF EXISTS alternativas_costeo_id_foreign;
DROP INDEX IF EXISTS public.verif_estado_idx;
DROP INDEX IF EXISTS public.verif_decision_alt_fecha_idx;
DROP INDEX IF EXISTS public.sessions_user_id_index;
DROP INDEX IF EXISTS public.sessions_last_activity_index;
DROP INDEX IF EXISTS public.partidas_periodo_id_fecha_index;
DROP INDEX IF EXISTS public.jobs_queue_index;
DROP INDEX IF EXISTS public.failed_jobs_connection_queue_failed_at_index;
DROP INDEX IF EXISTS public.evidenciables_evidenciable_type_evidenciable_id_index;
DROP INDEX IF EXISTS public.cache_locks_expiration_index;
DROP INDEX IF EXISTS public.cache_expiration_index;
ALTER TABLE IF EXISTS ONLY public.verificaciones_economicas DROP CONSTRAINT IF EXISTS verificaciones_economicas_pkey;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_username_unique;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_email_unique;
ALTER TABLE IF EXISTS ONLY public.sessions DROP CONSTRAINT IF EXISTS sessions_pkey;
ALTER TABLE IF EXISTS ONLY public.periodos DROP CONSTRAINT IF EXISTS periodos_pkey;
ALTER TABLE IF EXISTS ONLY public.periodos DROP CONSTRAINT IF EXISTS periodos_empresa_id_nombre_unique;
ALTER TABLE IF EXISTS ONLY public.password_reset_tokens DROP CONSTRAINT IF EXISTS password_reset_tokens_pkey;
ALTER TABLE IF EXISTS ONLY public.partidas DROP CONSTRAINT IF EXISTS partidas_pkey;
ALTER TABLE IF EXISTS ONLY public.partidas DROP CONSTRAINT IF EXISTS partidas_periodo_id_numero_unique;
ALTER TABLE IF EXISTS ONLY public.migrations DROP CONSTRAINT IF EXISTS migrations_pkey;
ALTER TABLE IF EXISTS ONLY public.jobs DROP CONSTRAINT IF EXISTS jobs_pkey;
ALTER TABLE IF EXISTS ONLY public.job_batches DROP CONSTRAINT IF EXISTS job_batches_pkey;
ALTER TABLE IF EXISTS ONLY public.failed_jobs DROP CONSTRAINT IF EXISTS failed_jobs_uuid_unique;
ALTER TABLE IF EXISTS ONLY public.failed_jobs DROP CONSTRAINT IF EXISTS failed_jobs_pkey;
ALTER TABLE IF EXISTS ONLY public.evidencias DROP CONSTRAINT IF EXISTS evidencias_pkey;
ALTER TABLE IF EXISTS ONLY public.evidenciables DROP CONSTRAINT IF EXISTS evidenciables_unico;
ALTER TABLE IF EXISTS ONLY public.evidenciables DROP CONSTRAINT IF EXISTS evidenciables_pkey;
ALTER TABLE IF EXISTS ONLY public.empresas DROP CONSTRAINT IF EXISTS empresas_pkey;
ALTER TABLE IF EXISTS ONLY public.detalle_partidas DROP CONSTRAINT IF EXISTS detalle_partidas_pkey;
ALTER TABLE IF EXISTS ONLY public.decisiones DROP CONSTRAINT IF EXISTS decisiones_pkey;
ALTER TABLE IF EXISTS ONLY public.cuentas DROP CONSTRAINT IF EXISTS cuentas_pkey;
ALTER TABLE IF EXISTS ONLY public.cuentas DROP CONSTRAINT IF EXISTS cuentas_codigo_unique;
ALTER TABLE IF EXISTS ONLY public.costeos DROP CONSTRAINT IF EXISTS costeos_pkey;
ALTER TABLE IF EXISTS ONLY public.costeo_elementos DROP CONSTRAINT IF EXISTS costeo_elementos_pkey;
ALTER TABLE IF EXISTS ONLY public.cache DROP CONSTRAINT IF EXISTS cache_pkey;
ALTER TABLE IF EXISTS ONLY public.cache_locks DROP CONSTRAINT IF EXISTS cache_locks_pkey;
ALTER TABLE IF EXISTS ONLY public.alternativas DROP CONSTRAINT IF EXISTS alternativas_pkey;
ALTER TABLE IF EXISTS public.verificaciones_economicas ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.users ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.periodos ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.partidas ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.migrations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.jobs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.failed_jobs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.evidencias ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.evidenciables ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.empresas ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.detalle_partidas ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.decisiones ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.cuentas ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.costeos ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.costeo_elementos ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.alternativas ALTER COLUMN id DROP DEFAULT;
DROP SEQUENCE IF EXISTS public.verificaciones_economicas_id_seq;
DROP TABLE IF EXISTS public.verificaciones_economicas;
DROP SEQUENCE IF EXISTS public.users_id_seq;
DROP TABLE IF EXISTS public.users;
DROP TABLE IF EXISTS public.sessions;
DROP SEQUENCE IF EXISTS public.periodos_id_seq;
DROP TABLE IF EXISTS public.periodos;
DROP TABLE IF EXISTS public.password_reset_tokens;
DROP SEQUENCE IF EXISTS public.partidas_id_seq;
DROP TABLE IF EXISTS public.partidas;
DROP SEQUENCE IF EXISTS public.migrations_id_seq;
DROP TABLE IF EXISTS public.migrations;
DROP SEQUENCE IF EXISTS public.jobs_id_seq;
DROP TABLE IF EXISTS public.jobs;
DROP TABLE IF EXISTS public.job_batches;
DROP SEQUENCE IF EXISTS public.failed_jobs_id_seq;
DROP TABLE IF EXISTS public.failed_jobs;
DROP SEQUENCE IF EXISTS public.evidencias_id_seq;
DROP TABLE IF EXISTS public.evidencias;
DROP SEQUENCE IF EXISTS public.evidenciables_id_seq;
DROP TABLE IF EXISTS public.evidenciables;
DROP SEQUENCE IF EXISTS public.empresas_id_seq;
DROP TABLE IF EXISTS public.empresas;
DROP SEQUENCE IF EXISTS public.detalle_partidas_id_seq;
DROP TABLE IF EXISTS public.detalle_partidas;
DROP SEQUENCE IF EXISTS public.decisiones_id_seq;
DROP TABLE IF EXISTS public.decisiones;
DROP SEQUENCE IF EXISTS public.cuentas_id_seq;
DROP TABLE IF EXISTS public.cuentas;
DROP SEQUENCE IF EXISTS public.costeos_id_seq;
DROP TABLE IF EXISTS public.costeos;
DROP SEQUENCE IF EXISTS public.costeo_elementos_id_seq;
DROP TABLE IF EXISTS public.costeo_elementos;
DROP TABLE IF EXISTS public.cache_locks;
DROP TABLE IF EXISTS public.cache;
DROP SEQUENCE IF EXISTS public.alternativas_id_seq;
DROP TABLE IF EXISTS public.alternativas;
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
1	1	4	A: Congelador nuevo	Comprar un congelador horizontal nuevo de 15 pies³. Inversión = precio + transporte (supuesto $780). Vida útil 10 años según garantía/ficha técnica (supuesto); salvamento $80. Beneficio anual = margen bruto del 23 % (estado de resultados) sobre unos $326 al mes de ventas de productos fríos (helados, carnes, hielo, lácteos) = $900. Costo de operación: costeo Refrigeración A. DATOS SUPUESTOS.	780.00	10	80.00	900.00	\N	t	2026-11-29 23:06:50	2026-11-29 23:06:50
2	1	5	B: Congelador usado	Comprar un congelador horizontal usado de 12 pies³ (3 a 4 años de uso). Inversión supuesta $360 (precio + transporte); vida restante 5 años; salvamento $40. Beneficio anual = 23 % de margen sobre unos $283 al mes de ventas de productos fríos (menos capacidad y más días parado) = $780. Costo de operación: costeo Refrigeración B. DATOS SUPUESTOS.	360.00	5	40.00	780.00	\N	t	2026-11-29 23:06:50	2026-11-29 23:06:50
3	1	6	C: Reparar el congelador actual	Seguir con el congelador actual (defensor): cambio de compresor y recarga de gas. Inversión = valor de mercado hoy $120 + reparación $170 = $290; dura 3 años más; salvamento $30. Beneficio anual = 23 % de margen sobre unos $217 al mes de ventas de productos fríos (se pierden ventas cuando falla) = $600. Costo de operación: costeo Refrigeración C. DATOS SUPUESTOS.	290.00	3	30.00	600.00	\N	t	2026-11-29 23:06:50	2026-11-29 23:06:50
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
13	4	cif	variable	Energía eléctrica del congelador (ficha técnica × tarifa)	396.00	kWh	0.24	66	t	2026-11-29 23:06:27	2026-11-29 23:06:27
14	4	cif	fijo	Mantenimiento preventivo (limpieza de condensador y revisión)	1.00	servicios	25.00	\N	t	2026-11-29 23:06:27	2026-11-29 23:06:27
15	4	mpd	variable	Mercadería fría dañada (merma)	12.00	meses	8.00	54	t	2026-11-29 23:06:28	2026-11-29 23:06:28
16	4	mod	fijo	Limpieza y descongelado del equipo	24.00	horas	1.70	59	t	2026-11-29 23:06:28	2026-11-29 23:06:28
17	5	cif	variable	Energía eléctrica del congelador (etiqueta × tarifa)	657.00	kWh	0.24	66	t	2026-11-29 23:06:28	2026-11-29 23:06:28
18	5	cif	fijo	Mantenimiento y reparaciones (técnico)	2.00	servicios	35.00	\N	t	2026-11-29 23:06:28	2026-11-29 23:06:28
19	5	mpd	variable	Mercadería fría dañada (merma)	12.00	meses	15.00	54	t	2026-11-29 23:06:28	2026-11-29 23:06:28
20	5	mod	fijo	Limpieza y descongelado del equipo	36.00	horas	1.70	59	t	2026-11-29 23:06:28	2026-11-29 23:06:28
21	6	cif	variable	Energía eléctrica del congelador actual (recibos × tarifa)	949.00	kWh	0.24	66	t	2026-11-29 23:06:28	2026-11-29 23:06:28
22	6	cif	fijo	Reparaciones (técnico)	3.00	servicios	38.00	\N	t	2026-11-29 23:06:29	2026-11-29 23:06:29
23	6	mpd	variable	Mercadería fría dañada (merma)	12.00	meses	28.00	54	t	2026-11-29 23:06:29	2026-11-29 23:06:29
24	6	mod	fijo	Limpieza y descongelado del equipo	48.00	horas	1.70	59	t	2026-11-29 23:06:29	2026-11-29 23:06:29
\.


--
-- Data for Name: costeos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.costeos (id, nombre, descripcion, sistema, unidad, volumen_anual, provisional, created_at, updated_at) FROM stdin;
1	Alternativa A: estantes metálicos nuevos	6 góndolas metálicas nuevas de 2 m. Inversión supuesta: $1,800; vida útil supuesta: 10 años.	estandar	metro lineal de exhibición	12.00	t	2026-11-29 22:05:51	2026-11-29 22:05:51
2	Alternativa B: estantes metálicos usados	5 estantes metálicos usados de 2 m. Inversión supuesta: $900; vida útil supuesta: 5 años.	estandar	metro lineal de exhibición	10.00	t	2026-11-29 22:05:51	2026-11-29 22:05:51
3	Alternativa C: estantes de madera a la medida	Estantería de madera hecha por un carpintero, 12 m lineales. Inversión supuesta: $1,200; vida útil supuesta: 7 años.	estandar	metro lineal de exhibición	12.00	t	2026-11-29 22:05:51	2026-11-29 22:05:51
4	Refrigeración A: congelador nuevo	Congelador horizontal nuevo de 15 pies³, bajo consumo y con garantía. Inversión supuesta: $780; vida útil supuesta: 10 años. DATOS SUPUESTOS: cambiarlos por la cotización, la ficha técnica (kWh) y el recibo de luz reales.	estandar	mes de operación	12.00	t	2026-11-29 23:06:27	2026-11-29 23:06:27
5	Refrigeración B: congelador usado	Congelador horizontal usado de 12 pies³, con 3 a 4 años de uso. Inversión supuesta: $360 (precio + transporte); vida útil restante supuesta: 5 años. DATOS SUPUESTOS: cambiarlos por 2 anuncios o cotizaciones reales.	estandar	mes de operación	12.00	t	2026-11-29 23:06:28	2026-11-29 23:06:28
6	Refrigeración C: reparar el congelador actual	Seguir con el congelador actual: cambio de compresor y recarga de gas. Inversión supuesta: valor de mercado hoy $120 + reparación $170 = $290; vida restante supuesta: 3 años. DATOS SUPUESTOS: cambiarlos por 2 presupuestos de técnicos y los recibos de luz.	estandar	mes de operación	12.00	t	2026-11-29 23:06:28	2026-11-29 23:06:28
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
1	Renovar la refrigeración de la tienda	El congelador actual de Tienda Lilian falla con frecuencia: gasta mucha luz, se daña mercadería fría y se pierden ventas de helados, carnes, hielo y lácteos. Se comparan tres alternativas mutuamente excluyentes: comprar un congelador nuevo, comprar uno usado o reparar el actual. TMAR supuesta: 15 % (tasa de préstamo pyme + prima de riesgo; verificar con la tabla del banco o del BCR). ISR supuesto: 25 % (verificar con la Ley del ISR y los ingresos anuales de la tienda). Datos provisionales hasta tener cotizaciones, ficha técnica y recibos de luz.	15.0000	25.00	t	2026-11-29 23:06:36	2026-11-29 23:06:36
\.


--
-- Data for Name: detalle_partidas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.detalle_partidas (id, partida_id, cuenta_id, concepto, debe, haber, created_at, updated_at) FROM stdin;
1	1	4	COMPRA	600.00	0.00	2026-11-29 22:23:34	2026-11-29 22:23:34
2	1	6	COMPRA	0.00	600.00	2026-11-29 22:23:34	2026-11-29 22:23:34
3	2	4	Efectivo en caja	1000.00	0.00	2026-11-29 22:34:52	2026-11-29 22:34:52
4	2	6	Saldo en cuenta bancaria	1850.00	0.00	2026-11-29 22:34:52	2026-11-29 22:34:52
5	2	11	Mercadería según conteo inicial	3600.00	0.00	2026-11-29 22:34:52	2026-11-29 22:34:52
6	2	21	Estantes, vitrina, congelador y refrigeradora	2800.00	0.00	2026-11-29 22:34:52	2026-11-29 22:34:52
7	2	26	Depreciación acumulada a la fecha	0.00	560.00	2026-11-29 22:34:52	2026-11-29 22:34:52
8	2	46	Capital de la propietaria	0.00	8690.00	2026-11-29 22:34:52	2026-11-29 22:34:52
9	3	5	Fondo fijo de caja chica	50.00	0.00	2026-11-29 22:35:00	2026-11-29 22:35:00
10	3	4	Salida de caja general	0.00	50.00	2026-11-29 22:35:00	2026-11-29 22:35:00
11	4	55	harina de maíz	91.55	0.00	2026-11-29 22:35:00	2026-11-29 22:35:00
12	4	4	Pago de contado	0.00	91.55	2026-11-29 22:35:00	2026-11-29 22:35:00
13	5	55	Coca-Cola, Fanta y Agua Cristal	221.17	0.00	2026-11-29 22:35:00	2026-11-29 22:35:00
14	5	4	Pago de contado	0.00	221.17	2026-11-29 22:35:00	2026-11-29 22:35:00
15	6	55	tomate, cebolla, chile verde y plátano	56.00	0.00	2026-11-29 22:35:00	2026-11-29 22:35:00
16	6	4	Pago de contado	0.00	56.00	2026-11-29 22:35:00	2026-11-29 22:35:00
17	7	56	Flete en pick-up	6.00	0.00	2026-11-29 22:35:00	2026-11-29 22:35:00
18	7	4	Pago de contado	0.00	6.00	2026-11-29 22:35:00	2026-11-29 22:35:00
19	8	55	leche, queso, crema y yogur	201.58	0.00	2026-11-29 22:35:00	2026-11-29 22:35:00
20	8	4	Pago de contado	0.00	201.58	2026-11-29 22:35:00	2026-11-29 22:35:00
21	9	55	arroz, frijol, sal, azúcar y aceite	405.11	0.00	2026-11-29 22:35:00	2026-11-29 22:35:00
22	9	32	Compra al crédito	0.00	405.11	2026-11-29 22:35:00	2026-11-29 22:35:00
23	10	55	huevos (cajillas de 30)	120.74	0.00	2026-11-29 22:35:01	2026-11-29 22:35:01
24	10	4	Pago de contado	0.00	120.74	2026-11-29 22:35:01	2026-11-29 22:35:01
25	11	4	Efectivo del corte	853.61	0.00	2026-11-29 22:35:01	2026-11-29 22:35:01
26	11	81	Ventas de mercadería	0.00	853.61	2026-11-29 22:35:01	2026-11-29 22:35:01
27	12	55	pan de caja y pastelitos	87.24	0.00	2026-11-29 22:35:01	2026-11-29 22:35:01
28	12	4	Pago de contado	0.00	87.24	2026-11-29 22:35:01	2026-11-29 22:35:01
29	13	55	boquitas y galletas	143.58	0.00	2026-11-29 22:35:01	2026-11-29 22:35:01
30	13	4	Pago de contado	0.00	143.58	2026-11-29 22:35:01	2026-11-29 22:35:01
31	14	66	Consumo del mes anterior	49.21	0.00	2026-11-29 22:35:01	2026-11-29 22:35:01
32	14	4	Pago de contado	0.00	49.21	2026-11-29 22:35:01	2026-11-29 22:35:01
33	15	8	Libreta de fiados	44.07	0.00	2026-11-29 22:35:01	2026-11-29 22:35:01
34	15	81	Venta al crédito	0.00	44.07	2026-11-29 22:35:01	2026-11-29 22:35:01
35	16	55	Big Cola, Cifrut y Agua Cielo	73.57	0.00	2026-11-29 22:35:01	2026-11-29 22:35:01
36	16	4	Pago de contado	0.00	73.57	2026-11-29 22:35:01	2026-11-29 22:35:01
37	17	4	Efectivo del corte	608.02	0.00	2026-11-29 22:35:01	2026-11-29 22:35:01
38	17	81	Ventas de mercadería	0.00	608.02	2026-11-29 22:35:01	2026-11-29 22:35:01
39	18	6	Depósito con boleta	250.00	0.00	2026-11-29 22:35:01	2026-11-29 22:35:01
40	18	4	Salida de efectivo	0.00	250.00	2026-11-29 22:35:01	2026-11-29 22:35:01
41	19	55	boquitas	122.75	0.00	2026-11-29 22:35:02	2026-11-29 22:35:02
42	19	4	Pago de contado	0.00	122.75	2026-11-29 22:35:02	2026-11-29 22:35:02
43	20	67	Consumo del mes anterior	11.60	0.00	2026-11-29 22:35:02	2026-11-29 22:35:02
44	20	4	Pago de contado	0.00	11.60	2026-11-29 22:35:02	2026-11-29 22:35:02
45	21	55	Coca-Cola, Fanta y Agua Cristal	253.60	0.00	2026-11-29 22:35:02	2026-11-29 22:35:02
46	21	4	Pago de contado	0.00	253.60	2026-11-29 22:35:02	2026-11-29 22:35:02
47	22	55	detergente, lejía y jabón de lavar	147.09	0.00	2026-11-29 22:35:02	2026-11-29 22:35:02
48	22	32	Compra al crédito	0.00	147.09	2026-11-29 22:35:02	2026-11-29 22:35:02
49	23	70	Bolsas y limpieza	11.19	0.00	2026-11-29 22:35:02	2026-11-29 22:35:02
50	23	5	Pago con caja chica	0.00	11.19	2026-11-29 22:35:02	2026-11-29 22:35:02
51	24	55	leche, queso, crema y yogur	204.90	0.00	2026-11-29 22:35:02	2026-11-29 22:35:02
52	24	4	Pago de contado	0.00	204.90	2026-11-29 22:35:02	2026-11-29 22:35:02
53	25	68	Plan mensual	25.00	0.00	2026-11-29 22:35:02	2026-11-29 22:35:02
54	25	4	Pago de contado	0.00	25.00	2026-11-29 22:35:02	2026-11-29 22:35:02
55	26	32	Cancelación de saldo	405.11	0.00	2026-11-29 22:35:02	2026-11-29 22:35:02
56	26	6	Pago al proveedor	0.00	405.11	2026-11-29 22:35:02	2026-11-29 22:35:02
57	27	55	pan francés y pan dulce	75.87	0.00	2026-11-29 22:35:03	2026-11-29 22:35:03
58	27	4	Pago de contado	0.00	75.87	2026-11-29 22:35:03	2026-11-29 22:35:03
59	28	4	Efectivo del corte	866.76	0.00	2026-11-29 22:35:03	2026-11-29 22:35:03
60	28	81	Ventas de mercadería	0.00	866.76	2026-11-29 22:35:03	2026-11-29 22:35:03
61	29	55	pan de caja y pastelitos	80.80	0.00	2026-11-29 22:35:03	2026-11-29 22:35:03
62	29	4	Pago de contado	0.00	80.80	2026-11-29 22:35:03	2026-11-29 22:35:03
63	30	55	café instantáneo	69.03	0.00	2026-11-29 22:35:03	2026-11-29 22:35:03
64	30	4	Pago de contado	0.00	69.03	2026-11-29 22:35:03	2026-11-29 22:35:03
65	31	55	pan dulce y quesadillas	25.06	0.00	2026-11-29 22:35:03	2026-11-29 22:35:03
66	31	4	Pago de contado	0.00	25.06	2026-11-29 22:35:03	2026-11-29 22:35:03
67	32	4	Abono del cliente	44.07	0.00	2026-11-29 22:35:03	2026-11-29 22:35:03
68	32	8	Cancelación de fiado	0.00	44.07	2026-11-29 22:35:03	2026-11-29 22:35:03
69	33	55	dulces, galletas y confitería	35.01	0.00	2026-11-29 22:35:03	2026-11-29 22:35:03
70	33	4	Pago de contado	0.00	35.01	2026-11-29 22:35:03	2026-11-29 22:35:03
71	34	4	Efectivo del corte	585.85	0.00	2026-11-29 22:35:03	2026-11-29 22:35:03
72	34	81	Ventas de mercadería	0.00	585.85	2026-11-29 22:35:03	2026-11-29 22:35:03
73	35	6	Depósito con boleta	600.00	0.00	2026-11-29 22:35:03	2026-11-29 22:35:03
74	35	4	Salida de efectivo	0.00	600.00	2026-11-29 22:35:03	2026-11-29 22:35:03
75	36	55	harina de maíz	99.85	0.00	2026-11-29 22:35:04	2026-11-29 22:35:04
76	36	4	Pago de contado	0.00	99.85	2026-11-29 22:35:04	2026-11-29 22:35:04
77	37	55	champú, jabón de baño y pasta dental	98.74	0.00	2026-11-29 22:35:04	2026-11-29 22:35:04
78	37	4	Pago de contado	0.00	98.74	2026-11-29 22:35:04	2026-11-29 22:35:04
79	38	32	Cancelación de saldo	147.09	0.00	2026-11-29 22:35:04	2026-11-29 22:35:04
80	38	6	Pago al proveedor	0.00	147.09	2026-11-29 22:35:04	2026-11-29 22:35:04
81	39	8	Libreta de fiados	40.17	0.00	2026-11-29 22:35:04	2026-11-29 22:35:04
82	39	81	Venta al crédito	0.00	40.17	2026-11-29 22:35:04	2026-11-29 22:35:04
83	40	55	Coca-Cola, Fanta y Agua Cristal	227.86	0.00	2026-11-29 22:35:04	2026-11-29 22:35:04
84	40	4	Pago de contado	0.00	227.86	2026-11-29 22:35:04	2026-11-29 22:35:04
85	41	55	tomate, cebolla, chile verde y plátano	52.11	0.00	2026-11-29 22:35:04	2026-11-29 22:35:04
86	41	4	Pago de contado	0.00	52.11	2026-11-29 22:35:04	2026-11-29 22:35:04
87	42	56	Flete en pick-up	6.00	0.00	2026-11-29 22:35:04	2026-11-29 22:35:04
88	42	4	Pago de contado	0.00	6.00	2026-11-29 22:35:04	2026-11-29 22:35:04
89	43	55	leche, queso, crema y yogur	185.83	0.00	2026-11-29 22:35:04	2026-11-29 22:35:04
90	43	4	Pago de contado	0.00	185.83	2026-11-29 22:35:04	2026-11-29 22:35:04
91	44	55	arroz, frijol, sal, azúcar y aceite	422.68	0.00	2026-11-29 22:35:05	2026-11-29 22:35:05
92	44	32	Compra al crédito	0.00	422.68	2026-11-29 22:35:05	2026-11-29 22:35:05
93	45	55	huevos (cajillas de 30)	116.70	0.00	2026-11-29 22:35:05	2026-11-29 22:35:05
94	45	4	Pago de contado	0.00	116.70	2026-11-29 22:35:05	2026-11-29 22:35:05
95	46	4	Efectivo del corte	815.45	0.00	2026-11-29 22:35:05	2026-11-29 22:35:05
96	46	81	Ventas de mercadería	0.00	815.45	2026-11-29 22:35:05	2026-11-29 22:35:05
97	47	55	pan de caja y pastelitos	85.67	0.00	2026-11-29 22:35:05	2026-11-29 22:35:05
98	47	4	Pago de contado	0.00	85.67	2026-11-29 22:35:05	2026-11-29 22:35:05
99	48	55	boquitas y galletas	139.24	0.00	2026-11-29 22:35:05	2026-11-29 22:35:05
100	48	4	Pago de contado	0.00	139.24	2026-11-29 22:35:05	2026-11-29 22:35:05
101	49	55	Big Cola, Cifrut y Agua Cielo	67.18	0.00	2026-11-29 22:35:05	2026-11-29 22:35:05
102	49	4	Pago de contado	0.00	67.18	2026-11-29 22:35:05	2026-11-29 22:35:05
103	50	4	Efectivo del corte	553.45	0.00	2026-11-29 22:35:05	2026-11-29 22:35:05
104	50	81	Ventas de mercadería	0.00	553.45	2026-11-29 22:35:05	2026-11-29 22:35:05
105	51	6	Depósito con boleta	250.00	0.00	2026-11-29 22:35:05	2026-11-29 22:35:05
106	51	4	Salida de efectivo	0.00	250.00	2026-11-29 22:35:05	2026-11-29 22:35:05
107	52	55	boquitas	110.14	0.00	2026-11-29 22:35:05	2026-11-29 22:35:05
108	52	4	Pago de contado	0.00	110.14	2026-11-29 22:35:05	2026-11-29 22:35:05
109	53	70	Papelería y bolsas	14.74	0.00	2026-11-29 22:35:09	2026-11-29 22:35:09
110	53	5	Pago con caja chica	0.00	14.74	2026-11-29 22:35:09	2026-11-29 22:35:09
111	54	55	Coca-Cola, Fanta y Agua Cristal	268.10	0.00	2026-11-29 22:35:09	2026-11-29 22:35:09
112	54	4	Pago de contado	0.00	268.10	2026-11-29 22:35:09	2026-11-29 22:35:09
113	55	55	leche, queso, crema y yogur	180.80	0.00	2026-11-29 22:35:09	2026-11-29 22:35:09
114	55	4	Pago de contado	0.00	180.80	2026-11-29 22:35:09	2026-11-29 22:35:09
115	56	5	Reposición	25.93	0.00	2026-11-29 22:35:09	2026-11-29 22:35:09
116	56	4	Salida de caja general	0.00	25.93	2026-11-29 22:35:09	2026-11-29 22:35:09
117	57	32	Cancelación de saldo	422.68	0.00	2026-11-29 22:35:09	2026-11-29 22:35:09
118	57	6	Pago al proveedor	0.00	422.68	2026-11-29 22:35:09	2026-11-29 22:35:09
119	58	8	Libreta de fiados	45.77	0.00	2026-11-29 22:35:09	2026-11-29 22:35:09
120	58	81	Venta al crédito	0.00	45.77	2026-11-29 22:35:09	2026-11-29 22:35:09
121	59	55	pan francés y pan dulce	70.34	0.00	2026-11-29 22:35:09	2026-11-29 22:35:09
122	59	4	Pago de contado	0.00	70.34	2026-11-29 22:35:09	2026-11-29 22:35:09
123	60	4	Efectivo del corte	826.45	0.00	2026-11-29 22:35:09	2026-11-29 22:35:09
124	60	81	Ventas de mercadería	0.00	826.45	2026-11-29 22:35:09	2026-11-29 22:35:09
125	61	55	pan de caja y pastelitos	87.73	0.00	2026-11-29 22:35:10	2026-11-29 22:35:10
126	61	4	Pago de contado	0.00	87.73	2026-11-29 22:35:10	2026-11-29 22:35:10
127	62	4	Abono del cliente	40.17	0.00	2026-11-29 22:35:10	2026-11-29 22:35:10
128	62	8	Cancelación de fiado	0.00	40.17	2026-11-29 22:35:10	2026-11-29 22:35:10
129	63	55	pan dulce y quesadillas	29.92	0.00	2026-11-29 22:35:10	2026-11-29 22:35:10
130	63	4	Pago de contado	0.00	29.92	2026-11-29 22:35:10	2026-11-29 22:35:10
131	64	55	dulces, galletas y confitería	44.83	0.00	2026-11-29 22:35:10	2026-11-29 22:35:10
132	64	4	Pago de contado	0.00	44.83	2026-11-29 22:35:10	2026-11-29 22:35:10
133	65	4	Efectivo del corte	563.02	0.00	2026-11-29 22:35:10	2026-11-29 22:35:10
134	65	81	Ventas de mercadería	0.00	563.02	2026-11-29 22:35:10	2026-11-29 22:35:10
135	66	6	Depósito con boleta	650.00	0.00	2026-11-29 22:35:10	2026-11-29 22:35:10
136	66	4	Salida de efectivo	0.00	650.00	2026-11-29 22:35:10	2026-11-29 22:35:10
137	67	55	Coca-Cola, Fanta y Agua Cristal	239.74	0.00	2026-11-29 22:35:10	2026-11-29 22:35:10
138	67	4	Pago de contado	0.00	239.74	2026-11-29 22:35:10	2026-11-29 22:35:10
139	68	4	Efectivo del corte	651.56	0.00	2026-11-29 22:35:10	2026-11-29 22:35:10
140	68	81	Ventas de mercadería	0.00	651.56	2026-11-29 22:35:10	2026-11-29 22:35:10
141	69	4	Comisión	19.91	0.00	2026-11-29 22:35:10	2026-11-29 22:35:10
142	69	85	Comisión por recargas	0.00	19.91	2026-11-29 22:35:10	2026-11-29 22:35:10
143	70	76	Cargo del banco	2.50	0.00	2026-11-29 22:35:11	2026-11-29 22:35:11
144	70	6	Débito en cuenta	0.00	2.50	2026-11-29 22:35:11	2026-11-29 22:35:11
145	71	59	2 sueldos de $408.80	817.60	0.00	2026-11-29 22:35:11	2026-11-29 22:35:11
146	71	36	ISSS laboral 3 %	0.00	24.52	2026-11-29 22:35:11	2026-11-29 22:35:11
147	71	37	AFP laboral 7.25 %	0.00	59.28	2026-11-29 22:35:11	2026-11-29 22:35:11
148	71	41	Sueldos netos por pagar	0.00	733.80	2026-11-29 22:35:11	2026-11-29 22:35:11
149	72	65	Cuota patronal	132.86	0.00	2026-11-29 22:35:11	2026-11-29 22:35:11
150	72	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-29 22:35:11	2026-11-29 22:35:11
151	72	37	AFP patronal 8.75 %	0.00	71.54	2026-11-29 22:35:11	2026-11-29 22:35:11
152	73	41	Sueldos pagados	733.80	0.00	2026-11-29 22:35:11	2026-11-29 22:35:11
153	73	6	Pago por transferencia	0.00	733.80	2026-11-29 22:35:11	2026-11-29 22:35:11
154	74	55	harina de maíz	98.89	0.00	2026-11-29 22:35:11	2026-11-29 22:35:11
155	74	4	Pago de contado	0.00	98.89	2026-11-29 22:35:11	2026-11-29 22:35:11
156	75	55	Coca-Cola, Fanta y Agua Cristal	260.30	0.00	2026-11-29 22:35:11	2026-11-29 22:35:11
157	75	4	Pago de contado	0.00	260.30	2026-11-29 22:35:11	2026-11-29 22:35:11
158	76	55	tomate, cebolla, chile verde y plátano	58.03	0.00	2026-11-29 22:35:11	2026-11-29 22:35:11
159	76	4	Pago de contado	0.00	58.03	2026-11-29 22:35:11	2026-11-29 22:35:11
160	77	56	Flete en pick-up	6.00	0.00	2026-11-29 22:35:11	2026-11-29 22:35:11
161	77	4	Pago de contado	0.00	6.00	2026-11-29 22:35:11	2026-11-29 22:35:11
162	78	55	leche, queso, crema y yogur	191.96	0.00	2026-11-29 22:35:12	2026-11-29 22:35:12
163	78	4	Pago de contado	0.00	191.96	2026-11-29 22:35:12	2026-11-29 22:35:12
164	79	55	arroz, frijol, sal, azúcar y aceite	373.00	0.00	2026-11-29 22:35:12	2026-11-29 22:35:12
165	79	32	Compra al crédito	0.00	373.00	2026-11-29 22:35:12	2026-11-29 22:35:12
166	80	55	huevos (cajillas de 30)	124.69	0.00	2026-11-29 22:35:12	2026-11-29 22:35:12
167	80	4	Pago de contado	0.00	124.69	2026-11-29 22:35:12	2026-11-29 22:35:12
168	81	4	Efectivo del corte	766.53	0.00	2026-11-29 22:35:12	2026-11-29 22:35:12
169	81	81	Ventas de mercadería	0.00	766.53	2026-11-29 22:35:12	2026-11-29 22:35:12
170	82	55	pan de caja y pastelitos	89.81	0.00	2026-11-29 22:35:12	2026-11-29 22:35:12
171	82	4	Pago de contado	0.00	89.81	2026-11-29 22:35:12	2026-11-29 22:35:12
172	83	55	boquitas y galletas	145.08	0.00	2026-11-29 22:35:12	2026-11-29 22:35:12
173	83	4	Pago de contado	0.00	145.08	2026-11-29 22:35:12	2026-11-29 22:35:12
174	84	66	Consumo del mes anterior	47.20	0.00	2026-11-29 22:35:12	2026-11-29 22:35:12
175	84	4	Pago de contado	0.00	47.20	2026-11-29 22:35:12	2026-11-29 22:35:12
176	85	8	Libreta de fiados	38.99	0.00	2026-11-29 22:35:12	2026-11-29 22:35:12
177	85	81	Venta al crédito	0.00	38.99	2026-11-29 22:35:12	2026-11-29 22:35:12
178	86	55	Big Cola, Cifrut y Agua Cielo	57.32	0.00	2026-11-29 22:35:12	2026-11-29 22:35:12
179	86	4	Pago de contado	0.00	57.32	2026-11-29 22:35:12	2026-11-29 22:35:12
180	87	4	Efectivo del corte	642.38	0.00	2026-11-29 22:35:13	2026-11-29 22:35:13
181	87	81	Ventas de mercadería	0.00	642.38	2026-11-29 22:35:13	2026-11-29 22:35:13
182	88	6	Depósito con boleta	750.00	0.00	2026-11-29 22:35:13	2026-11-29 22:35:13
183	88	4	Salida de efectivo	0.00	750.00	2026-11-29 22:35:13	2026-11-29 22:35:13
184	89	55	boquitas	130.53	0.00	2026-11-29 22:35:13	2026-11-29 22:35:13
185	89	4	Pago de contado	0.00	130.53	2026-11-29 22:35:13	2026-11-29 22:35:13
186	90	67	Consumo del mes anterior	10.56	0.00	2026-11-29 22:35:13	2026-11-29 22:35:13
187	90	4	Pago de contado	0.00	10.56	2026-11-29 22:35:13	2026-11-29 22:35:13
188	91	55	Coca-Cola, Fanta y Agua Cristal	250.10	0.00	2026-11-29 22:35:13	2026-11-29 22:35:13
189	91	4	Pago de contado	0.00	250.10	2026-11-29 22:35:13	2026-11-29 22:35:13
190	92	55	detergente, lejía y jabón de lavar	153.71	0.00	2026-11-29 22:35:13	2026-11-29 22:35:13
191	92	32	Compra al crédito	0.00	153.71	2026-11-29 22:35:13	2026-11-29 22:35:13
192	93	70	Bolsas y limpieza	12.60	0.00	2026-11-29 22:35:13	2026-11-29 22:35:13
193	93	5	Pago con caja chica	0.00	12.60	2026-11-29 22:35:13	2026-11-29 22:35:13
194	94	55	leche, queso, crema y yogur	209.81	0.00	2026-11-29 22:35:13	2026-11-29 22:35:13
195	94	4	Pago de contado	0.00	209.81	2026-11-29 22:35:13	2026-11-29 22:35:13
196	95	68	Plan mensual	25.00	0.00	2026-11-29 22:35:14	2026-11-29 22:35:14
197	95	4	Pago de contado	0.00	25.00	2026-11-29 22:35:14	2026-11-29 22:35:14
198	96	36	ISSS laboral y patronal	85.84	0.00	2026-11-29 22:35:14	2026-11-29 22:35:14
199	96	37	AFP laboral y patronal	130.82	0.00	2026-11-29 22:35:14	2026-11-29 22:35:14
200	96	6	Pago en línea	0.00	216.66	2026-11-29 22:35:14	2026-11-29 22:35:14
201	97	32	Cancelación de saldo	373.00	0.00	2026-11-29 22:35:14	2026-11-29 22:35:14
202	97	6	Pago al proveedor	0.00	373.00	2026-11-29 22:35:14	2026-11-29 22:35:14
203	98	55	pan francés y pan dulce	82.12	0.00	2026-11-29 22:35:14	2026-11-29 22:35:14
204	98	4	Pago de contado	0.00	82.12	2026-11-29 22:35:14	2026-11-29 22:35:14
205	99	4	Efectivo del corte	758.92	0.00	2026-11-29 22:35:14	2026-11-29 22:35:14
206	99	81	Ventas de mercadería	0.00	758.92	2026-11-29 22:35:14	2026-11-29 22:35:14
207	100	55	pan de caja y pastelitos	89.18	0.00	2026-11-29 22:35:14	2026-11-29 22:35:14
208	100	4	Pago de contado	0.00	89.18	2026-11-29 22:35:14	2026-11-29 22:35:14
209	101	55	café instantáneo	65.12	0.00	2026-11-29 22:35:14	2026-11-29 22:35:14
210	101	4	Pago de contado	0.00	65.12	2026-11-29 22:35:14	2026-11-29 22:35:14
211	102	55	pan dulce y quesadillas	32.08	0.00	2026-11-29 22:36:21	2026-11-29 22:36:21
212	102	4	Pago de contado	0.00	32.08	2026-11-29 22:36:21	2026-11-29 22:36:21
213	103	4	Abono del cliente	38.99	0.00	2026-11-29 22:36:21	2026-11-29 22:36:21
214	103	8	Cancelación de fiado	0.00	38.99	2026-11-29 22:36:21	2026-11-29 22:36:21
215	104	55	dulces, galletas y confitería	47.84	0.00	2026-11-29 22:36:21	2026-11-29 22:36:21
216	104	4	Pago de contado	0.00	47.84	2026-11-29 22:36:21	2026-11-29 22:36:21
217	105	4	Efectivo del corte	661.26	0.00	2026-11-29 22:36:22	2026-11-29 22:36:22
218	105	81	Ventas de mercadería	0.00	661.26	2026-11-29 22:36:22	2026-11-29 22:36:22
219	106	6	Depósito con boleta	500.00	0.00	2026-11-29 22:36:22	2026-11-29 22:36:22
220	106	4	Salida de efectivo	0.00	500.00	2026-11-29 22:36:22	2026-11-29 22:36:22
221	107	55	harina de maíz	95.73	0.00	2026-11-29 22:36:22	2026-11-29 22:36:22
222	107	4	Pago de contado	0.00	95.73	2026-11-29 22:36:22	2026-11-29 22:36:22
223	108	55	champú, jabón de baño y pasta dental	96.68	0.00	2026-11-29 22:36:22	2026-11-29 22:36:22
224	108	4	Pago de contado	0.00	96.68	2026-11-29 22:36:22	2026-11-29 22:36:22
225	109	32	Cancelación de saldo	153.71	0.00	2026-11-29 22:36:22	2026-11-29 22:36:22
226	109	6	Pago al proveedor	0.00	153.71	2026-11-29 22:36:22	2026-11-29 22:36:22
227	110	8	Libreta de fiados	31.86	0.00	2026-11-29 22:36:22	2026-11-29 22:36:22
228	110	81	Venta al crédito	0.00	31.86	2026-11-29 22:36:22	2026-11-29 22:36:22
229	111	55	Coca-Cola, Fanta y Agua Cristal	229.32	0.00	2026-11-29 22:36:22	2026-11-29 22:36:22
230	111	4	Pago de contado	0.00	229.32	2026-11-29 22:36:22	2026-11-29 22:36:22
231	112	55	tomate, cebolla, chile verde y plátano	56.14	0.00	2026-11-29 22:36:22	2026-11-29 22:36:22
232	112	4	Pago de contado	0.00	56.14	2026-11-29 22:36:22	2026-11-29 22:36:22
233	113	56	Flete en pick-up	6.00	0.00	2026-11-29 22:36:22	2026-11-29 22:36:22
234	113	4	Pago de contado	0.00	6.00	2026-11-29 22:36:22	2026-11-29 22:36:22
235	114	55	leche, queso, crema y yogur	189.53	0.00	2026-11-29 22:36:23	2026-11-29 22:36:23
236	114	4	Pago de contado	0.00	189.53	2026-11-29 22:36:23	2026-11-29 22:36:23
237	115	4	Reintegro	12.60	0.00	2026-11-29 22:36:23	2026-11-29 22:36:23
238	115	83	Yogur vencido	0.00	12.60	2026-11-29 22:36:23	2026-11-29 22:36:23
239	116	55	arroz, frijol, sal, azúcar y aceite	398.25	0.00	2026-11-29 22:36:23	2026-11-29 22:36:23
240	116	32	Compra al crédito	0.00	398.25	2026-11-29 22:36:23	2026-11-29 22:36:23
241	117	55	huevos (cajillas de 30)	116.31	0.00	2026-11-29 22:36:23	2026-11-29 22:36:23
242	117	4	Pago de contado	0.00	116.31	2026-11-29 22:36:23	2026-11-29 22:36:23
243	118	4	Efectivo del corte	766.27	0.00	2026-11-29 22:36:23	2026-11-29 22:36:23
244	118	81	Ventas de mercadería	0.00	766.27	2026-11-29 22:36:23	2026-11-29 22:36:23
245	119	55	pan de caja y pastelitos	86.37	0.00	2026-11-29 22:36:23	2026-11-29 22:36:23
246	119	4	Pago de contado	0.00	86.37	2026-11-29 22:36:23	2026-11-29 22:36:23
247	120	55	boquitas y galletas	123.84	0.00	2026-11-29 22:36:23	2026-11-29 22:36:23
248	120	4	Pago de contado	0.00	123.84	2026-11-29 22:36:23	2026-11-29 22:36:23
249	121	55	Big Cola, Cifrut y Agua Cielo	70.50	0.00	2026-11-29 22:36:23	2026-11-29 22:36:23
250	121	4	Pago de contado	0.00	70.50	2026-11-29 22:36:23	2026-11-29 22:36:23
251	122	4	Efectivo del corte	655.25	0.00	2026-11-29 22:36:24	2026-11-29 22:36:24
252	122	81	Ventas de mercadería	0.00	655.25	2026-11-29 22:36:24	2026-11-29 22:36:24
253	123	6	Depósito con boleta	350.00	0.00	2026-11-29 22:36:24	2026-11-29 22:36:24
254	123	4	Salida de efectivo	0.00	350.00	2026-11-29 22:36:24	2026-11-29 22:36:24
255	124	55	boquitas	121.97	0.00	2026-11-29 22:36:24	2026-11-29 22:36:24
256	124	4	Pago de contado	0.00	121.97	2026-11-29 22:36:24	2026-11-29 22:36:24
257	125	70	Papelería y bolsas	12.14	0.00	2026-11-29 22:36:24	2026-11-29 22:36:24
258	125	5	Pago con caja chica	0.00	12.14	2026-11-29 22:36:24	2026-11-29 22:36:24
259	126	55	Coca-Cola, Fanta y Agua Cristal	221.27	0.00	2026-11-29 22:36:24	2026-11-29 22:36:24
260	126	4	Pago de contado	0.00	221.27	2026-11-29 22:36:24	2026-11-29 22:36:24
261	127	55	leche, queso, crema y yogur	185.59	0.00	2026-11-29 22:36:24	2026-11-29 22:36:24
262	127	4	Pago de contado	0.00	185.59	2026-11-29 22:36:24	2026-11-29 22:36:24
263	128	5	Reposición	24.74	0.00	2026-11-29 22:36:24	2026-11-29 22:36:24
264	128	4	Salida de caja general	0.00	24.74	2026-11-29 22:36:24	2026-11-29 22:36:24
265	129	32	Cancelación de saldo	398.25	0.00	2026-11-29 22:36:24	2026-11-29 22:36:24
266	129	6	Pago al proveedor	0.00	398.25	2026-11-29 22:36:24	2026-11-29 22:36:24
267	130	8	Libreta de fiados	28.55	0.00	2026-11-29 22:36:25	2026-11-29 22:36:25
268	130	81	Venta al crédito	0.00	28.55	2026-11-29 22:36:25	2026-11-29 22:36:25
269	131	55	pan francés y pan dulce	79.68	0.00	2026-11-29 22:36:25	2026-11-29 22:36:25
270	131	4	Pago de contado	0.00	79.68	2026-11-29 22:36:25	2026-11-29 22:36:25
271	132	4	Efectivo del corte	835.35	0.00	2026-11-29 22:36:25	2026-11-29 22:36:25
272	132	81	Ventas de mercadería	0.00	835.35	2026-11-29 22:36:25	2026-11-29 22:36:25
273	133	55	pan de caja y pastelitos	84.55	0.00	2026-11-29 22:36:25	2026-11-29 22:36:25
274	133	4	Pago de contado	0.00	84.55	2026-11-29 22:36:25	2026-11-29 22:36:25
275	134	4	Abono del cliente	31.86	0.00	2026-11-29 22:36:25	2026-11-29 22:36:25
276	134	8	Cancelación de fiado	0.00	31.86	2026-11-29 22:36:25	2026-11-29 22:36:25
277	135	55	pan dulce y quesadillas	31.88	0.00	2026-11-29 22:36:25	2026-11-29 22:36:25
278	135	4	Pago de contado	0.00	31.88	2026-11-29 22:36:25	2026-11-29 22:36:25
279	136	55	dulces, galletas y confitería	48.61	0.00	2026-11-29 22:36:25	2026-11-29 22:36:25
280	136	4	Pago de contado	0.00	48.61	2026-11-29 22:36:25	2026-11-29 22:36:25
281	137	4	Efectivo del corte	636.66	0.00	2026-11-29 22:36:25	2026-11-29 22:36:25
282	137	81	Ventas de mercadería	0.00	636.66	2026-11-29 22:36:25	2026-11-29 22:36:25
283	138	6	Depósito con boleta	750.00	0.00	2026-11-29 22:36:26	2026-11-29 22:36:26
284	138	4	Salida de efectivo	0.00	750.00	2026-11-29 22:36:26	2026-11-29 22:36:26
285	139	55	Coca-Cola, Fanta y Agua Cristal	244.35	0.00	2026-11-29 22:36:26	2026-11-29 22:36:26
286	139	4	Pago de contado	0.00	244.35	2026-11-29 22:36:26	2026-11-29 22:36:26
287	140	4	Efectivo del corte	375.36	0.00	2026-11-29 22:36:26	2026-11-29 22:36:26
288	140	81	Ventas de mercadería	0.00	375.36	2026-11-29 22:36:26	2026-11-29 22:36:26
289	141	4	Comisión	23.42	0.00	2026-11-29 22:36:26	2026-11-29 22:36:26
290	141	85	Comisión por recargas	0.00	23.42	2026-11-29 22:36:26	2026-11-29 22:36:26
291	142	76	Cargo del banco	2.50	0.00	2026-11-29 22:36:26	2026-11-29 22:36:26
292	142	6	Débito en cuenta	0.00	2.50	2026-11-29 22:36:26	2026-11-29 22:36:26
293	143	59	2 sueldos de $408.80	817.60	0.00	2026-11-29 22:36:26	2026-11-29 22:36:26
294	143	36	ISSS laboral 3 %	0.00	24.52	2026-11-29 22:36:26	2026-11-29 22:36:26
295	143	37	AFP laboral 7.25 %	0.00	59.28	2026-11-29 22:36:26	2026-11-29 22:36:26
296	143	41	Sueldos netos por pagar	0.00	733.80	2026-11-29 22:36:26	2026-11-29 22:36:26
297	144	65	Cuota patronal	132.86	0.00	2026-11-29 22:36:26	2026-11-29 22:36:26
298	144	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-29 22:36:26	2026-11-29 22:36:26
299	144	37	AFP patronal 8.75 %	0.00	71.54	2026-11-29 22:36:26	2026-11-29 22:36:26
300	145	41	Sueldos pagados	733.80	0.00	2026-11-29 22:36:26	2026-11-29 22:36:26
301	145	6	Pago por transferencia	0.00	733.80	2026-11-29 22:36:26	2026-11-29 22:36:26
302	146	55	harina de maíz	98.07	0.00	2026-11-29 22:36:26	2026-11-29 22:36:26
303	146	4	Pago de contado	0.00	98.07	2026-11-29 22:36:26	2026-11-29 22:36:26
304	147	55	Coca-Cola, Fanta y Agua Cristal	230.91	0.00	2026-11-29 22:36:27	2026-11-29 22:36:27
305	147	4	Pago de contado	0.00	230.91	2026-11-29 22:36:27	2026-11-29 22:36:27
306	148	55	tomate, cebolla, chile verde y plátano	49.92	0.00	2026-11-29 22:36:27	2026-11-29 22:36:27
307	148	4	Pago de contado	0.00	49.92	2026-11-29 22:36:27	2026-11-29 22:36:27
308	149	56	Flete en pick-up	6.00	0.00	2026-11-29 22:36:27	2026-11-29 22:36:27
309	149	4	Pago de contado	0.00	6.00	2026-11-29 22:36:27	2026-11-29 22:36:27
310	150	55	leche, queso, crema y yogur	207.80	0.00	2026-11-29 22:36:27	2026-11-29 22:36:27
311	150	4	Pago de contado	0.00	207.80	2026-11-29 22:36:27	2026-11-29 22:36:27
312	151	55	arroz, frijol, sal, azúcar y aceite	433.80	0.00	2026-11-29 22:36:27	2026-11-29 22:36:27
313	151	32	Compra al crédito	0.00	433.80	2026-11-29 22:36:27	2026-11-29 22:36:27
314	152	55	huevos (cajillas de 30)	120.88	0.00	2026-11-29 22:36:27	2026-11-29 22:36:27
315	152	4	Pago de contado	0.00	120.88	2026-11-29 22:36:27	2026-11-29 22:36:27
316	153	4	Efectivo del corte	868.07	0.00	2026-11-29 22:36:27	2026-11-29 22:36:27
317	153	81	Ventas de mercadería	0.00	868.07	2026-11-29 22:36:27	2026-11-29 22:36:27
318	154	55	pan de caja y pastelitos	83.44	0.00	2026-11-29 22:36:27	2026-11-29 22:36:27
319	154	4	Pago de contado	0.00	83.44	2026-11-29 22:36:27	2026-11-29 22:36:27
320	155	55	boquitas y galletas	148.83	0.00	2026-11-29 22:36:28	2026-11-29 22:36:28
321	155	4	Pago de contado	0.00	148.83	2026-11-29 22:36:28	2026-11-29 22:36:28
322	156	66	Consumo del mes anterior	44.33	0.00	2026-11-29 22:36:28	2026-11-29 22:36:28
323	156	4	Pago de contado	0.00	44.33	2026-11-29 22:36:28	2026-11-29 22:36:28
324	157	8	Libreta de fiados	44.92	0.00	2026-11-29 22:36:28	2026-11-29 22:36:28
325	157	81	Venta al crédito	0.00	44.92	2026-11-29 22:36:28	2026-11-29 22:36:28
326	158	55	Big Cola, Cifrut y Agua Cielo	56.70	0.00	2026-11-29 22:36:28	2026-11-29 22:36:28
327	158	4	Pago de contado	0.00	56.70	2026-11-29 22:36:28	2026-11-29 22:36:28
328	159	4	Efectivo del corte	615.21	0.00	2026-11-29 22:36:28	2026-11-29 22:36:28
329	159	81	Ventas de mercadería	0.00	615.21	2026-11-29 22:36:28	2026-11-29 22:36:28
330	160	6	Depósito con boleta	550.00	0.00	2026-11-29 22:36:28	2026-11-29 22:36:28
331	160	4	Salida de efectivo	0.00	550.00	2026-11-29 22:36:28	2026-11-29 22:36:28
332	161	55	boquitas	121.62	0.00	2026-11-29 22:36:28	2026-11-29 22:36:28
333	161	4	Pago de contado	0.00	121.62	2026-11-29 22:36:28	2026-11-29 22:36:28
334	162	67	Consumo del mes anterior	11.21	0.00	2026-11-29 22:36:28	2026-11-29 22:36:28
335	162	4	Pago de contado	0.00	11.21	2026-11-29 22:36:28	2026-11-29 22:36:28
336	163	55	Coca-Cola, Fanta y Agua Cristal	261.73	0.00	2026-11-29 22:36:28	2026-11-29 22:36:28
337	163	4	Pago de contado	0.00	261.73	2026-11-29 22:36:28	2026-11-29 22:36:28
338	164	55	detergente, lejía y jabón de lavar	147.85	0.00	2026-11-29 22:36:29	2026-11-29 22:36:29
339	164	32	Compra al crédito	0.00	147.85	2026-11-29 22:36:29	2026-11-29 22:36:29
340	165	70	Bolsas y limpieza	14.92	0.00	2026-11-29 22:36:29	2026-11-29 22:36:29
341	165	5	Pago con caja chica	0.00	14.92	2026-11-29 22:36:29	2026-11-29 22:36:29
342	166	55	leche, queso, crema y yogur	203.76	0.00	2026-11-29 22:36:29	2026-11-29 22:36:29
343	166	4	Pago de contado	0.00	203.76	2026-11-29 22:36:29	2026-11-29 22:36:29
344	167	68	Plan mensual	25.00	0.00	2026-11-29 22:36:29	2026-11-29 22:36:29
345	167	4	Pago de contado	0.00	25.00	2026-11-29 22:36:29	2026-11-29 22:36:29
346	168	36	ISSS laboral y patronal	85.84	0.00	2026-11-29 22:36:29	2026-11-29 22:36:29
347	168	37	AFP laboral y patronal	130.82	0.00	2026-11-29 22:36:29	2026-11-29 22:36:29
348	168	6	Pago en línea	0.00	216.66	2026-11-29 22:36:29	2026-11-29 22:36:29
349	169	32	Cancelación de saldo	433.80	0.00	2026-11-29 22:36:29	2026-11-29 22:36:29
350	169	6	Pago al proveedor	0.00	433.80	2026-11-29 22:36:29	2026-11-29 22:36:29
351	170	55	pan francés y pan dulce	82.77	0.00	2026-11-29 22:36:29	2026-11-29 22:36:29
352	170	4	Pago de contado	0.00	82.77	2026-11-29 22:36:29	2026-11-29 22:36:29
353	171	4	Efectivo del corte	824.77	0.00	2026-11-29 22:36:29	2026-11-29 22:36:29
354	171	81	Ventas de mercadería	0.00	824.77	2026-11-29 22:36:29	2026-11-29 22:36:29
355	172	55	pan de caja y pastelitos	86.04	0.00	2026-11-29 22:36:30	2026-11-29 22:36:30
356	172	4	Pago de contado	0.00	86.04	2026-11-29 22:36:30	2026-11-29 22:36:30
357	173	55	café instantáneo	65.89	0.00	2026-11-29 22:36:30	2026-11-29 22:36:30
358	173	4	Pago de contado	0.00	65.89	2026-11-29 22:36:30	2026-11-29 22:36:30
359	174	55	pan dulce y quesadillas	30.82	0.00	2026-11-29 22:36:30	2026-11-29 22:36:30
360	174	4	Pago de contado	0.00	30.82	2026-11-29 22:36:30	2026-11-29 22:36:30
361	175	4	Abono del cliente	44.92	0.00	2026-11-29 22:36:30	2026-11-29 22:36:30
362	175	8	Cancelación de fiado	0.00	44.92	2026-11-29 22:36:30	2026-11-29 22:36:30
363	176	55	dulces, galletas y confitería	46.11	0.00	2026-11-29 22:36:30	2026-11-29 22:36:30
364	176	4	Pago de contado	0.00	46.11	2026-11-29 22:36:30	2026-11-29 22:36:30
365	177	4	Efectivo del corte	572.61	0.00	2026-11-29 22:36:30	2026-11-29 22:36:30
366	177	81	Ventas de mercadería	0.00	572.61	2026-11-29 22:36:30	2026-11-29 22:36:30
367	178	6	Depósito con boleta	550.00	0.00	2026-11-29 22:36:30	2026-11-29 22:36:30
368	178	4	Salida de efectivo	0.00	550.00	2026-11-29 22:36:30	2026-11-29 22:36:30
369	179	55	harina de maíz	86.59	0.00	2026-11-29 22:36:30	2026-11-29 22:36:30
370	179	4	Pago de contado	0.00	86.59	2026-11-29 22:36:30	2026-11-29 22:36:30
371	180	55	champú, jabón de baño y pasta dental	98.05	0.00	2026-11-29 22:36:30	2026-11-29 22:36:30
372	180	4	Pago de contado	0.00	98.05	2026-11-29 22:36:30	2026-11-29 22:36:30
373	181	32	Cancelación de saldo	147.85	0.00	2026-11-29 22:36:31	2026-11-29 22:36:31
374	181	6	Pago al proveedor	0.00	147.85	2026-11-29 22:36:31	2026-11-29 22:36:31
375	182	8	Libreta de fiados	25.58	0.00	2026-11-29 22:36:31	2026-11-29 22:36:31
376	182	81	Venta al crédito	0.00	25.58	2026-11-29 22:36:31	2026-11-29 22:36:31
377	183	55	Coca-Cola, Fanta y Agua Cristal	220.34	0.00	2026-11-29 22:36:31	2026-11-29 22:36:31
378	183	4	Pago de contado	0.00	220.34	2026-11-29 22:36:31	2026-11-29 22:36:31
379	184	55	tomate, cebolla, chile verde y plátano	55.63	0.00	2026-11-29 22:36:31	2026-11-29 22:36:31
380	184	4	Pago de contado	0.00	55.63	2026-11-29 22:36:31	2026-11-29 22:36:31
381	185	56	Flete en pick-up	6.00	0.00	2026-11-29 22:36:31	2026-11-29 22:36:31
382	185	4	Pago de contado	0.00	6.00	2026-11-29 22:36:31	2026-11-29 22:36:31
383	186	55	leche, queso, crema y yogur	193.77	0.00	2026-11-29 22:36:31	2026-11-29 22:36:31
384	186	4	Pago de contado	0.00	193.77	2026-11-29 22:36:31	2026-11-29 22:36:31
385	187	55	arroz, frijol, sal, azúcar y aceite	437.03	0.00	2026-11-29 22:36:31	2026-11-29 22:36:31
386	187	32	Compra al crédito	0.00	437.03	2026-11-29 22:36:31	2026-11-29 22:36:31
387	188	55	huevos (cajillas de 30)	111.67	0.00	2026-11-29 22:36:31	2026-11-29 22:36:31
388	188	4	Pago de contado	0.00	111.67	2026-11-29 22:36:31	2026-11-29 22:36:31
389	189	4	Efectivo del corte	867.82	0.00	2026-11-29 22:36:32	2026-11-29 22:36:32
390	189	81	Ventas de mercadería	0.00	867.82	2026-11-29 22:36:32	2026-11-29 22:36:32
391	190	55	pan de caja y pastelitos	94.37	0.00	2026-11-29 22:36:32	2026-11-29 22:36:32
392	190	4	Pago de contado	0.00	94.37	2026-11-29 22:36:32	2026-11-29 22:36:32
393	191	55	boquitas y galletas	125.67	0.00	2026-11-29 22:36:32	2026-11-29 22:36:32
394	191	4	Pago de contado	0.00	125.67	2026-11-29 22:36:32	2026-11-29 22:36:32
395	192	55	Big Cola, Cifrut y Agua Cielo	65.63	0.00	2026-11-29 22:36:32	2026-11-29 22:36:32
396	192	4	Pago de contado	0.00	65.63	2026-11-29 22:36:32	2026-11-29 22:36:32
397	193	4	Efectivo del corte	560.88	0.00	2026-11-29 22:36:32	2026-11-29 22:36:32
398	193	81	Ventas de mercadería	0.00	560.88	2026-11-29 22:36:32	2026-11-29 22:36:32
399	194	6	Depósito con boleta	350.00	0.00	2026-11-29 22:36:32	2026-11-29 22:36:32
400	194	4	Salida de efectivo	0.00	350.00	2026-11-29 22:36:32	2026-11-29 22:36:32
401	195	55	boquitas	118.19	0.00	2026-11-29 22:36:32	2026-11-29 22:36:32
402	195	4	Pago de contado	0.00	118.19	2026-11-29 22:36:32	2026-11-29 22:36:32
403	196	70	Papelería y bolsas	12.97	0.00	2026-11-29 22:36:32	2026-11-29 22:36:32
404	196	5	Pago con caja chica	0.00	12.97	2026-11-29 22:36:32	2026-11-29 22:36:32
405	197	55	Coca-Cola, Fanta y Agua Cristal	262.55	0.00	2026-11-29 22:36:32	2026-11-29 22:36:32
406	197	4	Pago de contado	0.00	262.55	2026-11-29 22:36:32	2026-11-29 22:36:32
407	198	55	leche, queso, crema y yogur	198.64	0.00	2026-11-29 22:36:33	2026-11-29 22:36:33
408	198	4	Pago de contado	0.00	198.64	2026-11-29 22:36:33	2026-11-29 22:36:33
409	199	5	Reposición	27.89	0.00	2026-11-29 22:36:33	2026-11-29 22:36:33
410	199	4	Salida de caja general	0.00	27.89	2026-11-29 22:36:33	2026-11-29 22:36:33
411	200	32	Cancelación de saldo	437.03	0.00	2026-11-29 22:36:33	2026-11-29 22:36:33
412	200	6	Pago al proveedor	0.00	437.03	2026-11-29 22:36:33	2026-11-29 22:36:33
413	201	8	Libreta de fiados	49.42	0.00	2026-11-29 22:36:33	2026-11-29 22:36:33
414	201	81	Venta al crédito	0.00	49.42	2026-11-29 22:36:33	2026-11-29 22:36:33
415	202	55	pan francés y pan dulce	70.14	0.00	2026-11-29 22:37:35	2026-11-29 22:37:35
416	202	4	Pago de contado	0.00	70.14	2026-11-29 22:37:35	2026-11-29 22:37:35
417	203	4	Efectivo del corte	849.95	0.00	2026-11-29 22:37:35	2026-11-29 22:37:35
418	203	81	Ventas de mercadería	0.00	849.95	2026-11-29 22:37:35	2026-11-29 22:37:35
419	204	55	pan de caja y pastelitos	91.55	0.00	2026-11-29 22:37:35	2026-11-29 22:37:35
420	204	4	Pago de contado	0.00	91.55	2026-11-29 22:37:35	2026-11-29 22:37:35
421	205	4	Abono del cliente	25.58	0.00	2026-11-29 22:37:35	2026-11-29 22:37:35
422	205	8	Cancelación de fiado	0.00	25.58	2026-11-29 22:37:35	2026-11-29 22:37:35
423	206	55	pan dulce y quesadillas	32.87	0.00	2026-11-29 22:37:36	2026-11-29 22:37:36
424	206	4	Pago de contado	0.00	32.87	2026-11-29 22:37:36	2026-11-29 22:37:36
425	207	55	dulces, galletas y confitería	37.05	0.00	2026-11-29 22:37:36	2026-11-29 22:37:36
426	207	4	Pago de contado	0.00	37.05	2026-11-29 22:37:36	2026-11-29 22:37:36
427	208	4	Efectivo del corte	576.45	0.00	2026-11-29 22:37:36	2026-11-29 22:37:36
428	208	81	Ventas de mercadería	0.00	576.45	2026-11-29 22:37:36	2026-11-29 22:37:36
429	209	6	Depósito con boleta	600.00	0.00	2026-11-29 22:37:36	2026-11-29 22:37:36
430	209	4	Salida de efectivo	0.00	600.00	2026-11-29 22:37:36	2026-11-29 22:37:36
431	210	55	Coca-Cola, Fanta y Agua Cristal	239.18	0.00	2026-11-29 22:37:36	2026-11-29 22:37:36
432	210	4	Pago de contado	0.00	239.18	2026-11-29 22:37:36	2026-11-29 22:37:36
433	211	4	Efectivo del corte	633.45	0.00	2026-11-29 22:37:36	2026-11-29 22:37:36
434	211	81	Ventas de mercadería	0.00	633.45	2026-11-29 22:37:36	2026-11-29 22:37:36
435	212	4	Comisión	18.37	0.00	2026-11-29 22:37:36	2026-11-29 22:37:36
436	212	85	Comisión por recargas	0.00	18.37	2026-11-29 22:37:36	2026-11-29 22:37:36
437	213	76	Cargo del banco	2.50	0.00	2026-11-29 22:37:36	2026-11-29 22:37:36
438	213	6	Débito en cuenta	0.00	2.50	2026-11-29 22:37:36	2026-11-29 22:37:36
439	214	59	2 sueldos de $408.80	817.60	0.00	2026-11-29 22:37:36	2026-11-29 22:37:36
440	214	36	ISSS laboral 3 %	0.00	24.52	2026-11-29 22:37:36	2026-11-29 22:37:36
441	214	37	AFP laboral 7.25 %	0.00	59.28	2026-11-29 22:37:36	2026-11-29 22:37:36
442	214	41	Sueldos netos por pagar	0.00	733.80	2026-11-29 22:37:36	2026-11-29 22:37:36
443	215	65	Cuota patronal	132.86	0.00	2026-11-29 22:37:37	2026-11-29 22:37:37
444	215	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-29 22:37:37	2026-11-29 22:37:37
445	215	37	AFP patronal 8.75 %	0.00	71.54	2026-11-29 22:37:37	2026-11-29 22:37:37
446	216	41	Sueldos pagados	733.80	0.00	2026-11-29 22:37:37	2026-11-29 22:37:37
447	216	6	Pago por transferencia	0.00	733.80	2026-11-29 22:37:37	2026-11-29 22:37:37
448	217	55	harina de maíz	85.06	0.00	2026-11-29 22:37:37	2026-11-29 22:37:37
449	217	4	Pago de contado	0.00	85.06	2026-11-29 22:37:37	2026-11-29 22:37:37
450	218	55	Coca-Cola, Fanta y Agua Cristal	224.45	0.00	2026-11-29 22:37:37	2026-11-29 22:37:37
451	218	4	Pago de contado	0.00	224.45	2026-11-29 22:37:37	2026-11-29 22:37:37
452	219	55	tomate, cebolla, chile verde y plátano	54.55	0.00	2026-11-29 22:37:37	2026-11-29 22:37:37
453	219	4	Pago de contado	0.00	54.55	2026-11-29 22:37:37	2026-11-29 22:37:37
454	220	56	Flete en pick-up	6.00	0.00	2026-11-29 22:37:37	2026-11-29 22:37:37
455	220	4	Pago de contado	0.00	6.00	2026-11-29 22:37:37	2026-11-29 22:37:37
456	221	55	leche, queso, crema y yogur	198.69	0.00	2026-11-29 22:37:37	2026-11-29 22:37:37
457	221	4	Pago de contado	0.00	198.69	2026-11-29 22:37:37	2026-11-29 22:37:37
458	222	55	arroz, frijol, sal, azúcar y aceite	416.68	0.00	2026-11-29 22:37:37	2026-11-29 22:37:37
459	222	32	Compra al crédito	0.00	416.68	2026-11-29 22:37:37	2026-11-29 22:37:37
460	223	55	huevos (cajillas de 30)	120.23	0.00	2026-11-29 22:37:38	2026-11-29 22:37:38
461	223	4	Pago de contado	0.00	120.23	2026-11-29 22:37:38	2026-11-29 22:37:38
462	224	4	Efectivo del corte	829.04	0.00	2026-11-29 22:37:38	2026-11-29 22:37:38
463	224	81	Ventas de mercadería	0.00	829.04	2026-11-29 22:37:38	2026-11-29 22:37:38
464	225	55	pan de caja y pastelitos	81.70	0.00	2026-11-29 22:37:38	2026-11-29 22:37:38
465	225	4	Pago de contado	0.00	81.70	2026-11-29 22:37:38	2026-11-29 22:37:38
466	226	55	boquitas y galletas	133.63	0.00	2026-11-29 22:37:38	2026-11-29 22:37:38
467	226	4	Pago de contado	0.00	133.63	2026-11-29 22:37:38	2026-11-29 22:37:38
468	227	66	Consumo del mes anterior	54.51	0.00	2026-11-29 22:37:38	2026-11-29 22:37:38
469	227	4	Pago de contado	0.00	54.51	2026-11-29 22:37:38	2026-11-29 22:37:38
470	228	8	Libreta de fiados	37.38	0.00	2026-11-29 22:37:38	2026-11-29 22:37:38
471	228	81	Venta al crédito	0.00	37.38	2026-11-29 22:37:38	2026-11-29 22:37:38
472	229	55	Big Cola, Cifrut y Agua Cielo	73.93	0.00	2026-11-29 22:37:38	2026-11-29 22:37:38
473	229	4	Pago de contado	0.00	73.93	2026-11-29 22:37:38	2026-11-29 22:37:38
474	230	4	Efectivo del corte	635.94	0.00	2026-11-29 22:37:38	2026-11-29 22:37:38
475	230	81	Ventas de mercadería	0.00	635.94	2026-11-29 22:37:38	2026-11-29 22:37:38
476	231	6	Depósito con boleta	850.00	0.00	2026-11-29 22:37:38	2026-11-29 22:37:38
477	231	4	Salida de efectivo	0.00	850.00	2026-11-29 22:37:38	2026-11-29 22:37:38
478	232	55	boquitas	116.64	0.00	2026-11-29 22:37:39	2026-11-29 22:37:39
479	232	4	Pago de contado	0.00	116.64	2026-11-29 22:37:39	2026-11-29 22:37:39
480	233	67	Consumo del mes anterior	9.85	0.00	2026-11-29 22:37:39	2026-11-29 22:37:39
481	233	4	Pago de contado	0.00	9.85	2026-11-29 22:37:39	2026-11-29 22:37:39
482	234	55	Coca-Cola, Fanta y Agua Cristal	266.79	0.00	2026-11-29 22:37:39	2026-11-29 22:37:39
483	234	4	Pago de contado	0.00	266.79	2026-11-29 22:37:39	2026-11-29 22:37:39
484	235	55	detergente, lejía y jabón de lavar	142.85	0.00	2026-11-29 22:37:39	2026-11-29 22:37:39
485	235	32	Compra al crédito	0.00	142.85	2026-11-29 22:37:39	2026-11-29 22:37:39
486	236	70	Bolsas y limpieza	14.30	0.00	2026-11-29 22:37:39	2026-11-29 22:37:39
487	236	5	Pago con caja chica	0.00	14.30	2026-11-29 22:37:39	2026-11-29 22:37:39
488	237	55	leche, queso, crema y yogur	195.44	0.00	2026-11-29 22:37:39	2026-11-29 22:37:39
489	237	4	Pago de contado	0.00	195.44	2026-11-29 22:37:39	2026-11-29 22:37:39
490	238	68	Plan mensual	25.00	0.00	2026-11-29 22:37:39	2026-11-29 22:37:39
491	238	4	Pago de contado	0.00	25.00	2026-11-29 22:37:39	2026-11-29 22:37:39
492	239	36	ISSS laboral y patronal	85.84	0.00	2026-11-29 22:37:39	2026-11-29 22:37:39
493	239	37	AFP laboral y patronal	130.82	0.00	2026-11-29 22:37:39	2026-11-29 22:37:39
494	239	6	Pago en línea	0.00	216.66	2026-11-29 22:37:39	2026-11-29 22:37:39
495	240	32	Cancelación de saldo	416.68	0.00	2026-11-29 22:37:40	2026-11-29 22:37:40
496	240	6	Pago al proveedor	0.00	416.68	2026-11-29 22:37:40	2026-11-29 22:37:40
497	241	55	pan francés y pan dulce	75.76	0.00	2026-11-29 22:37:40	2026-11-29 22:37:40
498	241	4	Pago de contado	0.00	75.76	2026-11-29 22:37:40	2026-11-29 22:37:40
499	242	4	Efectivo del corte	860.85	0.00	2026-11-29 22:37:40	2026-11-29 22:37:40
500	242	81	Ventas de mercadería	0.00	860.85	2026-11-29 22:37:40	2026-11-29 22:37:40
501	243	55	pan de caja y pastelitos	90.34	0.00	2026-11-29 22:37:40	2026-11-29 22:37:40
502	243	4	Pago de contado	0.00	90.34	2026-11-29 22:37:40	2026-11-29 22:37:40
503	244	55	café instantáneo	61.54	0.00	2026-11-29 22:37:40	2026-11-29 22:37:40
504	244	4	Pago de contado	0.00	61.54	2026-11-29 22:37:40	2026-11-29 22:37:40
505	245	55	pan dulce y quesadillas	31.68	0.00	2026-11-29 22:37:40	2026-11-29 22:37:40
506	245	4	Pago de contado	0.00	31.68	2026-11-29 22:37:40	2026-11-29 22:37:40
507	246	4	Abono del cliente	37.38	0.00	2026-11-29 22:37:40	2026-11-29 22:37:40
508	246	8	Cancelación de fiado	0.00	37.38	2026-11-29 22:37:40	2026-11-29 22:37:40
509	247	55	dulces, galletas y confitería	35.91	0.00	2026-11-29 22:37:40	2026-11-29 22:37:40
510	247	4	Pago de contado	0.00	35.91	2026-11-29 22:37:40	2026-11-29 22:37:40
511	248	4	Efectivo del corte	612.32	0.00	2026-11-29 22:37:40	2026-11-29 22:37:40
512	248	81	Ventas de mercadería	0.00	612.32	2026-11-29 22:37:40	2026-11-29 22:37:40
513	249	6	Depósito con boleta	600.00	0.00	2026-11-29 22:37:41	2026-11-29 22:37:41
514	249	4	Salida de efectivo	0.00	600.00	2026-11-29 22:37:41	2026-11-29 22:37:41
515	250	55	harina de maíz	89.77	0.00	2026-11-29 22:37:41	2026-11-29 22:37:41
516	250	4	Pago de contado	0.00	89.77	2026-11-29 22:37:41	2026-11-29 22:37:41
517	251	32	Cancelación de saldo	142.85	0.00	2026-11-29 22:37:41	2026-11-29 22:37:41
518	251	6	Pago al proveedor	0.00	142.85	2026-11-29 22:37:41	2026-11-29 22:37:41
519	252	8	Libreta de fiados	47.84	0.00	2026-11-29 22:37:41	2026-11-29 22:37:41
520	252	81	Venta al crédito	0.00	47.84	2026-11-29 22:37:41	2026-11-29 22:37:41
521	253	55	Coca-Cola, Fanta y Agua Cristal	229.01	0.00	2026-11-29 22:37:41	2026-11-29 22:37:41
522	253	4	Pago de contado	0.00	229.01	2026-11-29 22:37:41	2026-11-29 22:37:41
523	254	55	tomate, cebolla, chile verde y plátano	52.35	0.00	2026-11-29 22:37:41	2026-11-29 22:37:41
524	254	4	Pago de contado	0.00	52.35	2026-11-29 22:37:41	2026-11-29 22:37:41
525	255	56	Flete en pick-up	6.00	0.00	2026-11-29 22:37:41	2026-11-29 22:37:41
526	255	4	Pago de contado	0.00	6.00	2026-11-29 22:37:41	2026-11-29 22:37:41
527	256	55	leche, queso, crema y yogur	206.78	0.00	2026-11-29 22:37:41	2026-11-29 22:37:41
528	256	4	Pago de contado	0.00	206.78	2026-11-29 22:37:41	2026-11-29 22:37:41
529	257	4	Reintegro	8.40	0.00	2026-11-29 22:37:42	2026-11-29 22:37:42
530	257	83	Pan vencido	0.00	8.40	2026-11-29 22:37:42	2026-11-29 22:37:42
531	258	55	huevos (cajillas de 30)	118.02	0.00	2026-11-29 22:37:42	2026-11-29 22:37:42
532	258	4	Pago de contado	0.00	118.02	2026-11-29 22:37:42	2026-11-29 22:37:42
533	259	55	frijol, sal, leche, popcorn y papel higiénico	36.75	0.00	2026-11-29 22:37:42	2026-11-29 22:37:42
534	259	4	Pago de contado	0.00	36.75	2026-11-29 22:37:42	2026-11-29 22:37:42
535	260	4	Efectivo del corte	776.19	0.00	2026-11-29 22:37:42	2026-11-29 22:37:42
536	260	81	Ventas de mercadería	0.00	776.19	2026-11-29 22:37:42	2026-11-29 22:37:42
537	261	55	pan de caja y pastelitos	80.65	0.00	2026-11-29 22:37:42	2026-11-29 22:37:42
538	261	4	Pago de contado	0.00	80.65	2026-11-29 22:37:42	2026-11-29 22:37:42
539	262	55	Big Cola 625 ml y 360 ml	15.30	0.00	2026-11-29 22:37:42	2026-11-29 22:37:42
540	262	4	Pago de contado	0.00	15.30	2026-11-29 22:37:42	2026-11-29 22:37:42
541	263	55	pan dulce y galletas (pre-pedido N.º 18297)	22.40	0.00	2026-11-29 22:37:42	2026-11-29 22:37:42
542	263	4	Pago de contado	0.00	22.40	2026-11-29 22:37:42	2026-11-29 22:37:42
543	264	4	Efectivo del corte	615.46	0.00	2026-11-29 22:37:42	2026-11-29 22:37:42
544	264	81	Ventas de mercadería	0.00	615.46	2026-11-29 22:37:42	2026-11-29 22:37:42
545	265	6	Depósito con boleta	550.00	0.00	2026-11-29 22:37:43	2026-11-29 22:37:43
546	265	4	Salida de efectivo	0.00	550.00	2026-11-29 22:37:43	2026-11-29 22:37:43
547	266	55	boquitas	123.91	0.00	2026-11-29 22:37:43	2026-11-29 22:37:43
548	266	4	Pago de contado	0.00	123.91	2026-11-29 22:37:43	2026-11-29 22:37:43
549	267	70	Papelería y bolsas	14.37	0.00	2026-11-29 22:37:43	2026-11-29 22:37:43
550	267	5	Pago con caja chica	0.00	14.37	2026-11-29 22:37:43	2026-11-29 22:37:43
551	268	55	Coca-Cola, Fanta y Agua Cristal	230.24	0.00	2026-11-29 22:37:43	2026-11-29 22:37:43
552	268	4	Pago de contado	0.00	230.24	2026-11-29 22:37:43	2026-11-29 22:37:43
553	269	55	boquitas	101.85	0.00	2026-11-29 22:37:43	2026-11-29 22:37:43
554	269	4	Pago de contado	0.00	101.85	2026-11-29 22:37:43	2026-11-29 22:37:43
555	270	55	dulces y galletas	20.50	0.00	2026-11-29 22:37:43	2026-11-29 22:37:43
556	270	4	Pago de contado	0.00	20.50	2026-11-29 22:37:43	2026-11-29 22:37:43
557	271	55	leche, queso, crema y yogur	196.07	0.00	2026-11-29 22:37:43	2026-11-29 22:37:43
558	271	4	Pago de contado	0.00	196.07	2026-11-29 22:37:43	2026-11-29 22:37:43
559	272	55	champú Pantene Keratina (pedido N.º 2746493)	18.03	0.00	2026-11-29 22:37:43	2026-11-29 22:37:43
560	272	4	Pago de contado	0.00	18.03	2026-11-29 22:37:43	2026-11-29 22:37:43
561	273	5	Reposición	28.67	0.00	2026-11-29 22:37:43	2026-11-29 22:37:43
562	273	4	Salida de caja general	0.00	28.67	2026-11-29 22:37:43	2026-11-29 22:37:43
563	274	8	Libreta de fiados	38.80	0.00	2026-11-29 22:37:44	2026-11-29 22:37:44
564	274	81	Venta al crédito	0.00	38.80	2026-11-29 22:37:44	2026-11-29 22:37:44
565	275	55	pan francés y pan dulce	82.65	0.00	2026-11-29 22:37:44	2026-11-29 22:37:44
566	275	4	Pago de contado	0.00	82.65	2026-11-29 22:37:44	2026-11-29 22:37:44
567	276	4	Efectivo del corte	822.09	0.00	2026-11-29 22:37:44	2026-11-29 22:37:44
568	276	81	Ventas de mercadería	0.00	822.09	2026-11-29 22:37:44	2026-11-29 22:37:44
569	277	55	pan de caja y pastelitos	87.19	0.00	2026-11-29 22:37:44	2026-11-29 22:37:44
570	277	4	Pago de contado	0.00	87.19	2026-11-29 22:37:44	2026-11-29 22:37:44
571	278	4	Abono del cliente	47.84	0.00	2026-11-29 22:37:44	2026-11-29 22:37:44
572	278	8	Cancelación de fiado	0.00	47.84	2026-11-29 22:37:44	2026-11-29 22:37:44
573	279	4	Efectivo del corte	600.30	0.00	2026-11-29 22:37:44	2026-11-29 22:37:44
574	279	81	Ventas de mercadería	0.00	600.30	2026-11-29 22:37:44	2026-11-29 22:37:44
575	280	6	Depósito con boleta	600.00	0.00	2026-11-29 22:37:44	2026-11-29 22:37:44
576	280	4	Salida de efectivo	0.00	600.00	2026-11-29 22:37:44	2026-11-29 22:37:44
577	281	55	Coca-Cola, Fanta y Agua Cristal	249.24	0.00	2026-11-29 22:37:44	2026-11-29 22:37:44
578	281	4	Pago de contado	0.00	249.24	2026-11-29 22:37:44	2026-11-29 22:37:44
579	282	4	Efectivo del corte	464.75	0.00	2026-11-29 22:37:45	2026-11-29 22:37:45
580	282	81	Ventas de mercadería	0.00	464.75	2026-11-29 22:37:45	2026-11-29 22:37:45
581	283	4	Comisión	19.09	0.00	2026-11-29 22:37:45	2026-11-29 22:37:45
582	283	85	Comisión por recargas	0.00	19.09	2026-11-29 22:37:45	2026-11-29 22:37:45
583	284	76	Cargo del banco	2.50	0.00	2026-11-29 22:37:45	2026-11-29 22:37:45
584	284	6	Débito en cuenta	0.00	2.50	2026-11-29 22:37:45	2026-11-29 22:37:45
585	285	59	2 sueldos de $408.80	817.60	0.00	2026-11-29 22:37:45	2026-11-29 22:37:45
586	285	36	ISSS laboral 3 %	0.00	24.52	2026-11-29 22:37:45	2026-11-29 22:37:45
587	285	37	AFP laboral 7.25 %	0.00	59.28	2026-11-29 22:37:45	2026-11-29 22:37:45
588	285	41	Sueldos netos por pagar	0.00	733.80	2026-11-29 22:37:45	2026-11-29 22:37:45
589	286	65	Cuota patronal	132.86	0.00	2026-11-29 22:37:45	2026-11-29 22:37:45
590	286	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-29 22:37:45	2026-11-29 22:37:45
591	286	37	AFP patronal 8.75 %	0.00	71.54	2026-11-29 22:37:45	2026-11-29 22:37:45
592	287	41	Sueldos pagados	733.80	0.00	2026-11-29 22:37:45	2026-11-29 22:37:45
593	287	6	Pago por transferencia	0.00	733.80	2026-11-29 22:37:45	2026-11-29 22:37:45
594	288	61	4 meses de $23.33	93.33	0.00	2026-11-29 22:37:45	2026-11-29 22:37:45
595	288	26	Depreciación del periodo	0.00	93.33	2026-11-29 22:37:45	2026-11-29 22:37:45
596	289	66	Consumo de noviembre	51.20	0.00	2026-11-29 22:37:45	2026-11-29 22:37:45
597	289	41	Por pagar	0.00	51.20	2026-11-29 22:37:45	2026-11-29 22:37:45
598	290	54	\N	3600.00	0.00	2026-11-29 22:37:45	2026-11-29 22:37:45
599	290	11	\N	0.00	3600.00	2026-11-29 22:37:45	2026-11-29 22:37:45
600	291	54	\N	19264.69	0.00	2026-11-29 22:37:46	2026-11-29 22:37:46
601	291	55	\N	0.00	19264.69	2026-11-29 22:37:46	2026-11-29 22:37:46
602	292	54	\N	48.00	0.00	2026-11-29 22:37:46	2026-11-29 22:37:46
603	292	56	\N	0.00	48.00	2026-11-29 22:37:46	2026-11-29 22:37:46
604	293	83	\N	21.00	0.00	2026-11-29 22:37:46	2026-11-29 22:37:46
605	293	54	\N	0.00	21.00	2026-11-29 22:37:46	2026-11-29 22:37:46
606	294	11	Conteo físico	3400.00	0.00	2026-11-29 22:37:46	2026-11-29 22:37:46
607	294	54	\N	0.00	3400.00	2026-11-29 22:37:46	2026-11-29 22:37:46
608	295	4	Efectivo en caja	800.00	0.00	2026-11-29 22:48:01	2026-11-29 22:48:01
609	295	6	Saldo en cuenta bancaria	1647.10	0.00	2026-11-29 22:48:01	2026-11-29 22:48:01
610	295	11	Mercadería según conteo inicial	3300.00	0.00	2026-11-29 22:48:01	2026-11-29 22:48:01
611	295	21	Estantes, vitrina, congelador y refrigeradora	2800.00	0.00	2026-11-29 22:48:01	2026-11-29 22:48:01
612	295	34	Saldo del préstamo bancario	0.00	1800.00	2026-11-29 22:48:01	2026-11-29 22:48:01
613	295	26	Depreciación acumulada a la fecha	0.00	396.67	2026-11-29 22:48:01	2026-11-29 22:48:01
614	295	46	Capital de la propietaria	0.00	6350.43	2026-11-29 22:48:01	2026-11-29 22:48:01
615	296	55	harina de maíz	94.35	0.00	2026-11-29 22:48:01	2026-11-29 22:48:01
616	296	4	Pago de contado	0.00	94.35	2026-11-29 22:48:01	2026-11-29 22:48:01
617	297	55	Coca-Cola, Fanta y Agua Cristal	244.06	0.00	2026-11-29 22:48:01	2026-11-29 22:48:01
618	297	4	Pago de contado	0.00	244.06	2026-11-29 22:48:01	2026-11-29 22:48:01
619	298	55	tomate, cebolla, chile verde y plátano	42.10	0.00	2026-11-29 22:48:02	2026-11-29 22:48:02
620	298	4	Pago de contado	0.00	42.10	2026-11-29 22:48:02	2026-11-29 22:48:02
621	299	56	Flete en pick-up	6.00	0.00	2026-11-29 22:48:02	2026-11-29 22:48:02
622	299	4	Pago de contado	0.00	6.00	2026-11-29 22:48:02	2026-11-29 22:48:02
623	300	55	leche, queso, crema y yogur	194.90	0.00	2026-11-29 22:48:02	2026-11-29 22:48:02
624	300	4	Pago de contado	0.00	194.90	2026-11-29 22:48:02	2026-11-29 22:48:02
625	301	55	arroz, frijol, sal, azúcar y aceite	387.73	0.00	2026-11-29 22:48:02	2026-11-29 22:48:02
626	301	32	Compra al crédito	0.00	387.73	2026-11-29 22:48:02	2026-11-29 22:48:02
627	302	55	huevos (cajillas de 30)	108.90	0.00	2026-11-29 22:48:02	2026-11-29 22:48:02
628	302	4	Pago de contado	0.00	108.90	2026-11-29 22:48:02	2026-11-29 22:48:02
629	303	4	Efectivo del corte	836.16	0.00	2026-11-29 22:48:03	2026-11-29 22:48:03
630	303	81	Ventas de mercadería	0.00	836.16	2026-11-29 22:48:03	2026-11-29 22:48:03
631	304	55	pan de caja y pastelitos	87.69	0.00	2026-11-29 22:48:03	2026-11-29 22:48:03
632	304	4	Pago de contado	0.00	87.69	2026-11-29 22:48:03	2026-11-29 22:48:03
633	305	55	boquitas y galletas	120.80	0.00	2026-11-29 22:48:03	2026-11-29 22:48:03
634	305	4	Pago de contado	0.00	120.80	2026-11-29 22:48:03	2026-11-29 22:48:03
635	306	66	Consumo del mes anterior	48.96	0.00	2026-11-29 22:48:03	2026-11-29 22:48:03
636	306	4	Pago de contado	0.00	48.96	2026-11-29 22:48:03	2026-11-29 22:48:03
637	307	8	Libreta de fiados	25.28	0.00	2026-11-29 22:48:03	2026-11-29 22:48:03
638	307	81	Venta al crédito	0.00	25.28	2026-11-29 22:48:03	2026-11-29 22:48:03
639	308	55	Big Cola, Cifrut y Agua Cielo	64.75	0.00	2026-11-29 22:48:03	2026-11-29 22:48:03
640	308	4	Pago de contado	0.00	64.75	2026-11-29 22:48:03	2026-11-29 22:48:03
641	309	4	Efectivo del corte	551.76	0.00	2026-11-29 22:48:03	2026-11-29 22:48:03
642	309	81	Ventas de mercadería	0.00	551.76	2026-11-29 22:48:03	2026-11-29 22:48:03
643	310	6	Depósito con boleta	650.00	0.00	2026-11-29 22:48:03	2026-11-29 22:48:03
644	310	4	Salida de efectivo	0.00	650.00	2026-11-29 22:48:03	2026-11-29 22:48:03
645	311	55	boquitas	128.10	0.00	2026-11-29 22:48:04	2026-11-29 22:48:04
646	311	4	Pago de contado	0.00	128.10	2026-11-29 22:48:04	2026-11-29 22:48:04
647	312	67	Consumo del mes anterior	10.71	0.00	2026-11-29 22:48:04	2026-11-29 22:48:04
648	312	4	Pago de contado	0.00	10.71	2026-11-29 22:48:04	2026-11-29 22:48:04
649	313	55	Coca-Cola, Fanta y Agua Cristal	224.74	0.00	2026-11-29 22:48:04	2026-11-29 22:48:04
650	313	4	Pago de contado	0.00	224.74	2026-11-29 22:48:04	2026-11-29 22:48:04
651	314	55	detergente, lejía y jabón de lavar	136.38	0.00	2026-11-29 22:48:04	2026-11-29 22:48:04
652	314	32	Compra al crédito	0.00	136.38	2026-11-29 22:48:04	2026-11-29 22:48:04
653	315	70	Bolsas y limpieza	11.11	0.00	2026-11-29 22:48:04	2026-11-29 22:48:04
654	315	4	Pago de contado	0.00	11.11	2026-11-29 22:48:04	2026-11-29 22:48:04
655	316	55	leche, queso, crema y yogur	181.44	0.00	2026-11-29 22:48:04	2026-11-29 22:48:04
656	316	4	Pago de contado	0.00	181.44	2026-11-29 22:48:04	2026-11-29 22:48:04
657	317	68	Plan mensual	25.00	0.00	2026-11-29 22:48:04	2026-11-29 22:48:04
658	317	4	Pago de contado	0.00	25.00	2026-11-29 22:48:04	2026-11-29 22:48:04
659	318	32	Cancelación de saldo	387.73	0.00	2026-11-29 22:48:04	2026-11-29 22:48:04
660	318	6	Pago al proveedor	0.00	387.73	2026-11-29 22:48:04	2026-11-29 22:48:04
661	319	55	pan francés y pan dulce	72.26	0.00	2026-11-29 22:48:04	2026-11-29 22:48:04
662	319	4	Pago de contado	0.00	72.26	2026-11-29 22:48:04	2026-11-29 22:48:04
663	320	4	Efectivo del corte	798.95	0.00	2026-11-29 22:48:05	2026-11-29 22:48:05
664	320	81	Ventas de mercadería	0.00	798.95	2026-11-29 22:48:05	2026-11-29 22:48:05
665	321	55	pan de caja y pastelitos	80.97	0.00	2026-11-29 22:48:05	2026-11-29 22:48:05
666	321	4	Pago de contado	0.00	80.97	2026-11-29 22:48:05	2026-11-29 22:48:05
667	322	55	café instantáneo	63.92	0.00	2026-11-29 22:48:05	2026-11-29 22:48:05
668	322	4	Pago de contado	0.00	63.92	2026-11-29 22:48:05	2026-11-29 22:48:05
669	323	55	pan dulce y quesadillas	26.08	0.00	2026-11-29 22:48:05	2026-11-29 22:48:05
670	323	4	Pago de contado	0.00	26.08	2026-11-29 22:48:05	2026-11-29 22:48:05
671	324	4	Abono del cliente	25.28	0.00	2026-11-29 22:48:05	2026-11-29 22:48:05
672	324	8	Cancelación de fiado	0.00	25.28	2026-11-29 22:48:05	2026-11-29 22:48:05
673	325	55	dulces, galletas y confitería	45.63	0.00	2026-11-29 22:48:05	2026-11-29 22:48:05
674	325	4	Pago de contado	0.00	45.63	2026-11-29 22:48:05	2026-11-29 22:48:05
675	326	4	Efectivo del corte	579.41	0.00	2026-11-29 22:48:05	2026-11-29 22:48:05
676	326	81	Ventas de mercadería	0.00	579.41	2026-11-29 22:48:05	2026-11-29 22:48:05
677	327	6	Depósito con boleta	550.00	0.00	2026-11-29 22:48:05	2026-11-29 22:48:05
678	327	4	Salida de efectivo	0.00	550.00	2026-11-29 22:48:05	2026-11-29 22:48:05
679	328	55	harina de maíz	92.20	0.00	2026-11-29 22:48:06	2026-11-29 22:48:06
680	328	4	Pago de contado	0.00	92.20	2026-11-29 22:48:06	2026-11-29 22:48:06
681	329	55	champú, jabón de baño y pasta dental	91.47	0.00	2026-11-29 22:48:06	2026-11-29 22:48:06
682	329	4	Pago de contado	0.00	91.47	2026-11-29 22:48:06	2026-11-29 22:48:06
683	330	32	Cancelación de saldo	136.38	0.00	2026-11-29 22:48:06	2026-11-29 22:48:06
684	330	6	Pago al proveedor	0.00	136.38	2026-11-29 22:48:06	2026-11-29 22:48:06
685	331	34	Abono a capital	257.14	0.00	2026-11-29 22:48:06	2026-11-29 22:48:06
686	331	75	Intereses del mes (1 %)	18.00	0.00	2026-11-29 22:48:06	2026-11-29 22:48:06
687	331	6	Débito en cuenta	0.00	275.14	2026-11-29 22:48:06	2026-11-29 22:48:06
688	332	8	Libreta de fiados	41.93	0.00	2026-11-29 22:48:06	2026-11-29 22:48:06
689	332	81	Venta al crédito	0.00	41.93	2026-11-29 22:48:06	2026-11-29 22:48:06
690	333	55	Coca-Cola, Fanta y Agua Cristal	263.26	0.00	2026-11-29 22:48:06	2026-11-29 22:48:06
691	333	4	Pago de contado	0.00	263.26	2026-11-29 22:48:06	2026-11-29 22:48:06
692	334	55	tomate, cebolla, chile verde y plátano	49.43	0.00	2026-11-29 22:48:06	2026-11-29 22:48:06
693	334	4	Pago de contado	0.00	49.43	2026-11-29 22:48:06	2026-11-29 22:48:06
694	335	56	Flete en pick-up	6.00	0.00	2026-11-29 22:48:06	2026-11-29 22:48:06
695	335	4	Pago de contado	0.00	6.00	2026-11-29 22:48:06	2026-11-29 22:48:06
696	336	55	leche, queso, crema y yogur	181.65	0.00	2026-11-29 22:48:06	2026-11-29 22:48:06
697	336	4	Pago de contado	0.00	181.65	2026-11-29 22:48:06	2026-11-29 22:48:06
698	337	55	arroz, frijol, sal, azúcar y aceite	376.08	0.00	2026-11-29 22:48:07	2026-11-29 22:48:07
699	337	32	Compra al crédito	0.00	376.08	2026-11-29 22:48:07	2026-11-29 22:48:07
700	338	55	huevos (cajillas de 30)	114.72	0.00	2026-11-29 22:48:07	2026-11-29 22:48:07
701	338	4	Pago de contado	0.00	114.72	2026-11-29 22:48:07	2026-11-29 22:48:07
702	339	4	Efectivo del corte	854.93	0.00	2026-11-29 22:48:07	2026-11-29 22:48:07
703	339	81	Ventas de mercadería	0.00	854.93	2026-11-29 22:48:07	2026-11-29 22:48:07
704	340	55	pan de caja y pastelitos	91.60	0.00	2026-11-29 22:48:07	2026-11-29 22:48:07
705	340	4	Pago de contado	0.00	91.60	2026-11-29 22:48:07	2026-11-29 22:48:07
706	341	55	boquitas y galletas	117.67	0.00	2026-11-29 22:48:07	2026-11-29 22:48:07
707	341	4	Pago de contado	0.00	117.67	2026-11-29 22:48:07	2026-11-29 22:48:07
708	342	55	Big Cola, Cifrut y Agua Cielo	60.08	0.00	2026-11-29 22:48:07	2026-11-29 22:48:07
709	342	4	Pago de contado	0.00	60.08	2026-11-29 22:48:07	2026-11-29 22:48:07
710	343	4	Efectivo del corte	599.75	0.00	2026-11-29 22:48:07	2026-11-29 22:48:07
711	343	81	Ventas de mercadería	0.00	599.75	2026-11-29 22:48:07	2026-11-29 22:48:07
712	344	6	Depósito con boleta	350.00	0.00	2026-11-29 22:48:07	2026-11-29 22:48:07
713	344	4	Salida de efectivo	0.00	350.00	2026-11-29 22:48:07	2026-11-29 22:48:07
714	345	55	boquitas	116.00	0.00	2026-11-29 22:48:08	2026-11-29 22:48:08
715	345	4	Pago de contado	0.00	116.00	2026-11-29 22:48:08	2026-11-29 22:48:08
716	346	70	Papelería y bolsas	13.52	0.00	2026-11-29 22:48:08	2026-11-29 22:48:08
717	346	4	Pago de contado	0.00	13.52	2026-11-29 22:48:08	2026-11-29 22:48:08
718	347	55	Coca-Cola, Fanta y Agua Cristal	261.20	0.00	2026-11-29 22:48:08	2026-11-29 22:48:08
719	347	4	Pago de contado	0.00	261.20	2026-11-29 22:48:08	2026-11-29 22:48:08
720	348	55	leche, queso, crema y yogur	183.66	0.00	2026-11-29 22:48:08	2026-11-29 22:48:08
721	348	4	Pago de contado	0.00	183.66	2026-11-29 22:48:08	2026-11-29 22:48:08
722	349	32	Cancelación de saldo	376.08	0.00	2026-11-29 22:48:08	2026-11-29 22:48:08
723	349	6	Pago al proveedor	0.00	376.08	2026-11-29 22:48:08	2026-11-29 22:48:08
724	350	8	Libreta de fiados	29.60	0.00	2026-11-29 22:48:08	2026-11-29 22:48:08
725	350	81	Venta al crédito	0.00	29.60	2026-11-29 22:48:08	2026-11-29 22:48:08
726	351	55	pan francés y pan dulce	69.55	0.00	2026-11-29 22:48:08	2026-11-29 22:48:08
727	351	4	Pago de contado	0.00	69.55	2026-11-29 22:48:08	2026-11-29 22:48:08
728	352	4	Efectivo del corte	789.64	0.00	2026-11-29 22:48:08	2026-11-29 22:48:08
729	352	81	Ventas de mercadería	0.00	789.64	2026-11-29 22:48:08	2026-11-29 22:48:08
730	353	55	pan de caja y pastelitos	78.98	0.00	2026-11-29 22:48:09	2026-11-29 22:48:09
731	353	4	Pago de contado	0.00	78.98	2026-11-29 22:48:09	2026-11-29 22:48:09
732	354	4	Abono del cliente	41.93	0.00	2026-11-29 22:48:09	2026-11-29 22:48:09
733	354	8	Cancelación de fiado	0.00	41.93	2026-11-29 22:48:09	2026-11-29 22:48:09
734	355	55	pan dulce y quesadillas	28.30	0.00	2026-11-29 22:48:09	2026-11-29 22:48:09
735	355	4	Pago de contado	0.00	28.30	2026-11-29 22:48:09	2026-11-29 22:48:09
736	356	55	dulces, galletas y confitería	49.77	0.00	2026-11-29 22:48:09	2026-11-29 22:48:09
737	356	4	Pago de contado	0.00	49.77	2026-11-29 22:48:09	2026-11-29 22:48:09
738	357	4	Efectivo del corte	566.32	0.00	2026-11-29 22:48:09	2026-11-29 22:48:09
739	357	81	Ventas de mercadería	0.00	566.32	2026-11-29 22:48:09	2026-11-29 22:48:09
740	358	6	Depósito con boleta	600.00	0.00	2026-11-29 22:48:09	2026-11-29 22:48:09
741	358	4	Salida de efectivo	0.00	600.00	2026-11-29 22:48:09	2026-11-29 22:48:09
742	359	55	Coca-Cola, Fanta y Agua Cristal	238.36	0.00	2026-11-29 22:48:09	2026-11-29 22:48:09
743	359	4	Pago de contado	0.00	238.36	2026-11-29 22:48:09	2026-11-29 22:48:09
744	360	4	Comisión	17.24	0.00	2026-11-29 22:48:09	2026-11-29 22:48:09
745	360	85	Comisión por recargas	0.00	17.24	2026-11-29 22:48:09	2026-11-29 22:48:09
746	361	4	Efectivo del corte	605.66	0.00	2026-11-29 22:48:10	2026-11-29 22:48:10
747	361	81	Ventas de mercadería	0.00	605.66	2026-11-29 22:48:10	2026-11-29 22:48:10
748	362	76	Cargo del banco	2.50	0.00	2026-11-29 22:48:10	2026-11-29 22:48:10
749	362	6	Débito en cuenta	0.00	2.50	2026-11-29 22:48:10	2026-11-29 22:48:10
750	363	59	2 sueldos de $408.80	817.60	0.00	2026-11-29 22:48:10	2026-11-29 22:48:10
751	363	36	ISSS laboral 3 %	0.00	24.52	2026-11-29 22:48:10	2026-11-29 22:48:10
752	363	37	AFP laboral 7.25 %	0.00	59.28	2026-11-29 22:48:10	2026-11-29 22:48:10
753	363	41	Sueldos netos por pagar	0.00	733.80	2026-11-29 22:48:10	2026-11-29 22:48:10
754	364	65	Cuota patronal	132.86	0.00	2026-11-29 22:48:10	2026-11-29 22:48:10
755	364	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-29 22:48:10	2026-11-29 22:48:10
756	364	37	AFP patronal 8.75 %	0.00	71.54	2026-11-29 22:48:10	2026-11-29 22:48:10
757	365	41	Sueldos pagados	733.80	0.00	2026-11-29 22:48:10	2026-11-29 22:48:10
758	365	6	Pago por transferencia	0.00	733.80	2026-11-29 22:48:10	2026-11-29 22:48:10
759	366	55	harina de maíz	94.14	0.00	2026-11-29 22:48:10	2026-11-29 22:48:10
760	366	4	Pago de contado	0.00	94.14	2026-11-29 22:48:10	2026-11-29 22:48:10
761	367	55	Coca-Cola, Fanta y Agua Cristal	224.04	0.00	2026-11-29 22:48:10	2026-11-29 22:48:10
762	367	4	Pago de contado	0.00	224.04	2026-11-29 22:48:10	2026-11-29 22:48:10
763	368	55	tomate, cebolla, chile verde y plátano	44.23	0.00	2026-11-29 22:48:10	2026-11-29 22:48:10
764	368	4	Pago de contado	0.00	44.23	2026-11-29 22:48:10	2026-11-29 22:48:10
765	369	56	Flete en pick-up	6.00	0.00	2026-11-29 22:48:10	2026-11-29 22:48:10
766	369	4	Pago de contado	0.00	6.00	2026-11-29 22:48:10	2026-11-29 22:48:10
767	370	55	leche, queso, crema y yogur	196.85	0.00	2026-11-29 22:48:11	2026-11-29 22:48:11
768	370	4	Pago de contado	0.00	196.85	2026-11-29 22:48:11	2026-11-29 22:48:11
769	371	55	arroz, frijol, sal, azúcar y aceite	352.56	0.00	2026-11-29 22:48:11	2026-11-29 22:48:11
770	371	32	Compra al crédito	0.00	352.56	2026-11-29 22:48:11	2026-11-29 22:48:11
771	372	55	huevos (cajillas de 30)	109.82	0.00	2026-11-29 22:48:11	2026-11-29 22:48:11
772	372	4	Pago de contado	0.00	109.82	2026-11-29 22:48:11	2026-11-29 22:48:11
773	373	4	Efectivo del corte	809.21	0.00	2026-11-29 22:48:11	2026-11-29 22:48:11
774	373	81	Ventas de mercadería	0.00	809.21	2026-11-29 22:48:11	2026-11-29 22:48:11
775	374	55	pan de caja y pastelitos	84.98	0.00	2026-11-29 22:48:11	2026-11-29 22:48:11
776	374	4	Pago de contado	0.00	84.98	2026-11-29 22:48:11	2026-11-29 22:48:11
777	375	55	boquitas y galletas	135.73	0.00	2026-11-29 22:48:11	2026-11-29 22:48:11
778	375	4	Pago de contado	0.00	135.73	2026-11-29 22:48:11	2026-11-29 22:48:11
779	376	66	Consumo del mes anterior	53.50	0.00	2026-11-29 22:48:11	2026-11-29 22:48:11
780	376	4	Pago de contado	0.00	53.50	2026-11-29 22:48:11	2026-11-29 22:48:11
781	377	8	Libreta de fiados	45.68	0.00	2026-11-29 22:48:11	2026-11-29 22:48:11
782	377	81	Venta al crédito	0.00	45.68	2026-11-29 22:48:11	2026-11-29 22:48:11
783	378	55	Big Cola, Cifrut y Agua Cielo	70.92	0.00	2026-11-29 22:48:11	2026-11-29 22:48:11
784	378	4	Pago de contado	0.00	70.92	2026-11-29 22:48:11	2026-11-29 22:48:11
785	379	4	Efectivo del corte	615.82	0.00	2026-11-29 22:48:12	2026-11-29 22:48:12
786	379	81	Ventas de mercadería	0.00	615.82	2026-11-29 22:48:12	2026-11-29 22:48:12
787	380	6	Depósito con boleta	800.00	0.00	2026-11-29 22:48:12	2026-11-29 22:48:12
788	380	4	Salida de efectivo	0.00	800.00	2026-11-29 22:48:12	2026-11-29 22:48:12
789	381	55	boquitas	105.18	0.00	2026-11-29 22:48:12	2026-11-29 22:48:12
790	381	4	Pago de contado	0.00	105.18	2026-11-29 22:48:12	2026-11-29 22:48:12
791	382	67	Consumo del mes anterior	10.68	0.00	2026-11-29 22:48:12	2026-11-29 22:48:12
792	382	4	Pago de contado	0.00	10.68	2026-11-29 22:48:12	2026-11-29 22:48:12
872	421	6	Pago al proveedor	0.00	377.66	2026-11-29 22:49:25	2026-11-29 22:49:25
793	383	55	Coca-Cola, Fanta y Agua Cristal	218.29	0.00	2026-11-29 22:48:12	2026-11-29 22:48:12
794	383	4	Pago de contado	0.00	218.29	2026-11-29 22:48:12	2026-11-29 22:48:12
795	384	55	detergente, lejía y jabón de lavar	147.15	0.00	2026-11-29 22:48:12	2026-11-29 22:48:12
796	384	32	Compra al crédito	0.00	147.15	2026-11-29 22:48:12	2026-11-29 22:48:12
797	385	70	Bolsas y limpieza	11.34	0.00	2026-11-29 22:48:12	2026-11-29 22:48:12
798	385	4	Pago de contado	0.00	11.34	2026-11-29 22:48:12	2026-11-29 22:48:12
799	386	55	leche, queso, crema y yogur	185.88	0.00	2026-11-29 22:48:12	2026-11-29 22:48:12
800	386	4	Pago de contado	0.00	185.88	2026-11-29 22:48:12	2026-11-29 22:48:12
801	387	68	Plan mensual	25.00	0.00	2026-11-29 22:48:12	2026-11-29 22:48:12
802	387	4	Pago de contado	0.00	25.00	2026-11-29 22:48:12	2026-11-29 22:48:12
803	388	36	ISSS laboral y patronal	85.84	0.00	2026-11-29 22:48:13	2026-11-29 22:48:13
804	388	37	AFP laboral y patronal	130.82	0.00	2026-11-29 22:48:13	2026-11-29 22:48:13
805	388	6	Pago en línea	0.00	216.66	2026-11-29 22:48:13	2026-11-29 22:48:13
806	389	32	Cancelación de saldo	352.56	0.00	2026-11-29 22:48:13	2026-11-29 22:48:13
807	389	6	Pago al proveedor	0.00	352.56	2026-11-29 22:48:13	2026-11-29 22:48:13
808	390	55	pan francés y pan dulce	77.88	0.00	2026-11-29 22:48:13	2026-11-29 22:48:13
809	390	4	Pago de contado	0.00	77.88	2026-11-29 22:48:13	2026-11-29 22:48:13
810	391	4	Efectivo del corte	768.54	0.00	2026-11-29 22:48:13	2026-11-29 22:48:13
811	391	81	Ventas de mercadería	0.00	768.54	2026-11-29 22:48:13	2026-11-29 22:48:13
812	392	55	pan de caja y pastelitos	90.26	0.00	2026-11-29 22:48:13	2026-11-29 22:48:13
813	392	4	Pago de contado	0.00	90.26	2026-11-29 22:48:13	2026-11-29 22:48:13
814	393	55	café instantáneo	70.49	0.00	2026-11-29 22:48:13	2026-11-29 22:48:13
815	393	4	Pago de contado	0.00	70.49	2026-11-29 22:48:13	2026-11-29 22:48:13
816	394	55	pan dulce y quesadillas	32.39	0.00	2026-11-29 22:48:13	2026-11-29 22:48:13
817	394	4	Pago de contado	0.00	32.39	2026-11-29 22:48:13	2026-11-29 22:48:13
818	395	4	Abono del cliente	45.68	0.00	2026-11-29 22:48:13	2026-11-29 22:48:13
819	395	8	Cancelación de fiado	0.00	45.68	2026-11-29 22:48:13	2026-11-29 22:48:13
820	396	55	dulces, galletas y confitería	35.67	0.00	2026-11-29 22:48:14	2026-11-29 22:48:14
821	396	4	Pago de contado	0.00	35.67	2026-11-29 22:48:14	2026-11-29 22:48:14
822	397	4	Efectivo del corte	592.46	0.00	2026-11-29 22:48:14	2026-11-29 22:48:14
823	397	81	Ventas de mercadería	0.00	592.46	2026-11-29 22:48:14	2026-11-29 22:48:14
824	398	6	Depósito con boleta	550.00	0.00	2026-11-29 22:48:14	2026-11-29 22:48:14
825	398	4	Salida de efectivo	0.00	550.00	2026-11-29 22:48:14	2026-11-29 22:48:14
826	399	55	harina de maíz	93.88	0.00	2026-11-29 22:48:14	2026-11-29 22:48:14
827	399	4	Pago de contado	0.00	93.88	2026-11-29 22:48:14	2026-11-29 22:48:14
828	400	55	champú, jabón de baño y pasta dental	101.02	0.00	2026-11-29 22:48:14	2026-11-29 22:48:14
829	400	4	Pago de contado	0.00	101.02	2026-11-29 22:48:14	2026-11-29 22:48:14
830	401	32	Cancelación de saldo	147.15	0.00	2026-11-29 22:48:14	2026-11-29 22:48:14
831	401	6	Pago al proveedor	0.00	147.15	2026-11-29 22:48:14	2026-11-29 22:48:14
832	402	34	Abono a capital	257.14	0.00	2026-11-29 22:48:14	2026-11-29 22:48:14
833	402	75	Intereses del mes (1 %)	15.43	0.00	2026-11-29 22:48:14	2026-11-29 22:48:14
834	402	6	Débito en cuenta	0.00	272.57	2026-11-29 22:48:14	2026-11-29 22:48:14
835	403	8	Libreta de fiados	35.51	0.00	2026-11-29 22:48:14	2026-11-29 22:48:14
836	403	81	Venta al crédito	0.00	35.51	2026-11-29 22:48:14	2026-11-29 22:48:14
837	404	55	Coca-Cola, Fanta y Agua Cristal	222.54	0.00	2026-11-29 22:48:14	2026-11-29 22:48:14
838	404	4	Pago de contado	0.00	222.54	2026-11-29 22:48:14	2026-11-29 22:48:14
839	405	55	tomate, cebolla, chile verde y plátano	57.31	0.00	2026-11-29 22:49:24	2026-11-29 22:49:24
840	405	4	Pago de contado	0.00	57.31	2026-11-29 22:49:24	2026-11-29 22:49:24
841	406	56	Flete en pick-up	6.00	0.00	2026-11-29 22:49:24	2026-11-29 22:49:24
842	406	4	Pago de contado	0.00	6.00	2026-11-29 22:49:24	2026-11-29 22:49:24
843	407	55	leche, queso, crema y yogur	194.57	0.00	2026-11-29 22:49:24	2026-11-29 22:49:24
844	407	4	Pago de contado	0.00	194.57	2026-11-29 22:49:24	2026-11-29 22:49:24
845	408	4	Reintegro	11.40	0.00	2026-11-29 22:49:24	2026-11-29 22:49:24
846	408	83	Yogur vencido	0.00	11.40	2026-11-29 22:49:24	2026-11-29 22:49:24
847	409	55	arroz, frijol, sal, azúcar y aceite	377.66	0.00	2026-11-29 22:49:24	2026-11-29 22:49:24
848	409	32	Compra al crédito	0.00	377.66	2026-11-29 22:49:24	2026-11-29 22:49:24
849	410	55	huevos (cajillas de 30)	119.57	0.00	2026-11-29 22:49:24	2026-11-29 22:49:24
850	410	4	Pago de contado	0.00	119.57	2026-11-29 22:49:24	2026-11-29 22:49:24
851	411	4	Efectivo del corte	734.74	0.00	2026-11-29 22:49:24	2026-11-29 22:49:24
852	411	81	Ventas de mercadería	0.00	734.74	2026-11-29 22:49:24	2026-11-29 22:49:24
853	412	55	pan de caja y pastelitos	82.36	0.00	2026-11-29 22:49:24	2026-11-29 22:49:24
854	412	4	Pago de contado	0.00	82.36	2026-11-29 22:49:24	2026-11-29 22:49:24
855	413	55	boquitas y galletas	135.50	0.00	2026-11-29 22:49:25	2026-11-29 22:49:25
856	413	4	Pago de contado	0.00	135.50	2026-11-29 22:49:25	2026-11-29 22:49:25
857	414	55	Big Cola, Cifrut y Agua Cielo	69.51	0.00	2026-11-29 22:49:25	2026-11-29 22:49:25
858	414	4	Pago de contado	0.00	69.51	2026-11-29 22:49:25	2026-11-29 22:49:25
859	415	4	Efectivo del corte	619.82	0.00	2026-11-29 22:49:25	2026-11-29 22:49:25
860	415	81	Ventas de mercadería	0.00	619.82	2026-11-29 22:49:25	2026-11-29 22:49:25
861	416	6	Depósito con boleta	300.00	0.00	2026-11-29 22:49:25	2026-11-29 22:49:25
862	416	4	Salida de efectivo	0.00	300.00	2026-11-29 22:49:25	2026-11-29 22:49:25
863	417	55	boquitas	107.52	0.00	2026-11-29 22:49:25	2026-11-29 22:49:25
864	417	4	Pago de contado	0.00	107.52	2026-11-29 22:49:25	2026-11-29 22:49:25
865	418	70	Papelería y bolsas	12.74	0.00	2026-11-29 22:49:25	2026-11-29 22:49:25
866	418	4	Pago de contado	0.00	12.74	2026-11-29 22:49:25	2026-11-29 22:49:25
867	419	55	Coca-Cola, Fanta y Agua Cristal	249.24	0.00	2026-11-29 22:49:25	2026-11-29 22:49:25
868	419	4	Pago de contado	0.00	249.24	2026-11-29 22:49:25	2026-11-29 22:49:25
869	420	55	leche, queso, crema y yogur	189.25	0.00	2026-11-29 22:49:25	2026-11-29 22:49:25
870	420	4	Pago de contado	0.00	189.25	2026-11-29 22:49:25	2026-11-29 22:49:25
871	421	32	Cancelación de saldo	377.66	0.00	2026-11-29 22:49:25	2026-11-29 22:49:25
873	422	8	Libreta de fiados	26.72	0.00	2026-11-29 22:49:26	2026-11-29 22:49:26
874	422	81	Venta al crédito	0.00	26.72	2026-11-29 22:49:26	2026-11-29 22:49:26
875	423	55	pan francés y pan dulce	78.84	0.00	2026-11-29 22:49:26	2026-11-29 22:49:26
876	423	4	Pago de contado	0.00	78.84	2026-11-29 22:49:26	2026-11-29 22:49:26
877	424	4	Efectivo del corte	775.07	0.00	2026-11-29 22:49:26	2026-11-29 22:49:26
878	424	81	Ventas de mercadería	0.00	775.07	2026-11-29 22:49:26	2026-11-29 22:49:26
879	425	55	pan de caja y pastelitos	90.18	0.00	2026-11-29 22:49:26	2026-11-29 22:49:26
880	425	4	Pago de contado	0.00	90.18	2026-11-29 22:49:26	2026-11-29 22:49:26
881	426	4	Abono del cliente	35.51	0.00	2026-11-29 22:49:26	2026-11-29 22:49:26
882	426	8	Cancelación de fiado	0.00	35.51	2026-11-29 22:49:26	2026-11-29 22:49:26
883	427	55	pan dulce y quesadillas	25.19	0.00	2026-11-29 22:49:26	2026-11-29 22:49:26
884	427	4	Pago de contado	0.00	25.19	2026-11-29 22:49:26	2026-11-29 22:49:26
885	428	55	dulces, galletas y confitería	36.40	0.00	2026-11-29 22:49:26	2026-11-29 22:49:26
886	428	4	Pago de contado	0.00	36.40	2026-11-29 22:49:26	2026-11-29 22:49:26
887	429	4	Comisión	18.95	0.00	2026-11-29 22:49:26	2026-11-29 22:49:26
888	429	85	Comisión por recargas	0.00	18.95	2026-11-29 22:49:26	2026-11-29 22:49:26
889	430	4	Efectivo del corte	628.10	0.00	2026-11-29 22:49:27	2026-11-29 22:49:27
890	430	81	Ventas de mercadería	0.00	628.10	2026-11-29 22:49:27	2026-11-29 22:49:27
891	431	6	Depósito con boleta	650.00	0.00	2026-11-29 22:49:27	2026-11-29 22:49:27
892	431	4	Salida de efectivo	0.00	650.00	2026-11-29 22:49:27	2026-11-29 22:49:27
893	432	76	Cargo del banco	2.50	0.00	2026-11-29 22:49:27	2026-11-29 22:49:27
894	432	6	Débito en cuenta	0.00	2.50	2026-11-29 22:49:27	2026-11-29 22:49:27
895	433	59	2 sueldos de $408.80	817.60	0.00	2026-11-29 22:49:27	2026-11-29 22:49:27
896	433	36	ISSS laboral 3 %	0.00	24.52	2026-11-29 22:49:27	2026-11-29 22:49:27
897	433	37	AFP laboral 7.25 %	0.00	59.28	2026-11-29 22:49:27	2026-11-29 22:49:27
898	433	41	Sueldos netos por pagar	0.00	733.80	2026-11-29 22:49:27	2026-11-29 22:49:27
899	434	65	Cuota patronal	132.86	0.00	2026-11-29 22:49:27	2026-11-29 22:49:27
900	434	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-29 22:49:27	2026-11-29 22:49:27
901	434	37	AFP patronal 8.75 %	0.00	71.54	2026-11-29 22:49:27	2026-11-29 22:49:27
902	435	41	Sueldos pagados	733.80	0.00	2026-11-29 22:49:27	2026-11-29 22:49:27
903	435	6	Pago por transferencia	0.00	733.80	2026-11-29 22:49:27	2026-11-29 22:49:27
904	436	55	harina de maíz	86.32	0.00	2026-11-29 22:49:27	2026-11-29 22:49:27
905	436	4	Pago de contado	0.00	86.32	2026-11-29 22:49:27	2026-11-29 22:49:27
906	437	55	Coca-Cola, Fanta y Agua Cristal	256.23	0.00	2026-11-29 22:49:27	2026-11-29 22:49:27
907	437	4	Pago de contado	0.00	256.23	2026-11-29 22:49:27	2026-11-29 22:49:27
908	438	55	tomate, cebolla, chile verde y plátano	47.48	0.00	2026-11-29 22:49:27	2026-11-29 22:49:27
909	438	4	Pago de contado	0.00	47.48	2026-11-29 22:49:27	2026-11-29 22:49:27
910	439	56	Flete en pick-up	6.00	0.00	2026-11-29 22:49:28	2026-11-29 22:49:28
911	439	4	Pago de contado	0.00	6.00	2026-11-29 22:49:28	2026-11-29 22:49:28
912	440	55	leche, queso, crema y yogur	178.37	0.00	2026-11-29 22:49:28	2026-11-29 22:49:28
913	440	4	Pago de contado	0.00	178.37	2026-11-29 22:49:28	2026-11-29 22:49:28
914	441	55	arroz, frijol, sal, azúcar y aceite	414.34	0.00	2026-11-29 22:49:28	2026-11-29 22:49:28
915	441	32	Compra al crédito	0.00	414.34	2026-11-29 22:49:28	2026-11-29 22:49:28
916	442	55	huevos (cajillas de 30)	103.26	0.00	2026-11-29 22:49:28	2026-11-29 22:49:28
917	442	4	Pago de contado	0.00	103.26	2026-11-29 22:49:28	2026-11-29 22:49:28
918	443	4	Efectivo del corte	799.04	0.00	2026-11-29 22:49:28	2026-11-29 22:49:28
919	443	81	Ventas de mercadería	0.00	799.04	2026-11-29 22:49:28	2026-11-29 22:49:28
920	444	55	pan de caja y pastelitos	79.34	0.00	2026-11-29 22:49:28	2026-11-29 22:49:28
921	444	4	Pago de contado	0.00	79.34	2026-11-29 22:49:28	2026-11-29 22:49:28
922	445	55	boquitas y galletas	133.99	0.00	2026-11-29 22:49:28	2026-11-29 22:49:28
923	445	4	Pago de contado	0.00	133.99	2026-11-29 22:49:28	2026-11-29 22:49:28
924	446	66	Consumo del mes anterior	47.82	0.00	2026-11-29 22:49:28	2026-11-29 22:49:28
925	446	4	Pago de contado	0.00	47.82	2026-11-29 22:49:28	2026-11-29 22:49:28
926	447	8	Libreta de fiados	35.93	0.00	2026-11-29 22:49:29	2026-11-29 22:49:29
927	447	81	Venta al crédito	0.00	35.93	2026-11-29 22:49:29	2026-11-29 22:49:29
928	448	55	Big Cola, Cifrut y Agua Cielo	57.46	0.00	2026-11-29 22:49:29	2026-11-29 22:49:29
929	448	4	Pago de contado	0.00	57.46	2026-11-29 22:49:29	2026-11-29 22:49:29
930	449	4	Efectivo del corte	628.67	0.00	2026-11-29 22:49:29	2026-11-29 22:49:29
931	449	81	Ventas de mercadería	0.00	628.67	2026-11-29 22:49:29	2026-11-29 22:49:29
932	450	6	Depósito con boleta	450.00	0.00	2026-11-29 22:49:29	2026-11-29 22:49:29
933	450	4	Salida de efectivo	0.00	450.00	2026-11-29 22:49:29	2026-11-29 22:49:29
934	451	55	boquitas	118.76	0.00	2026-11-29 22:49:29	2026-11-29 22:49:29
935	451	4	Pago de contado	0.00	118.76	2026-11-29 22:49:29	2026-11-29 22:49:29
936	452	67	Consumo del mes anterior	11.83	0.00	2026-11-29 22:49:29	2026-11-29 22:49:29
937	452	4	Pago de contado	0.00	11.83	2026-11-29 22:49:29	2026-11-29 22:49:29
938	453	55	Coca-Cola, Fanta y Agua Cristal	219.53	0.00	2026-11-29 22:49:29	2026-11-29 22:49:29
939	453	4	Pago de contado	0.00	219.53	2026-11-29 22:49:29	2026-11-29 22:49:29
940	454	55	detergente, lejía y jabón de lavar	131.61	0.00	2026-11-29 22:49:29	2026-11-29 22:49:29
941	454	32	Compra al crédito	0.00	131.61	2026-11-29 22:49:29	2026-11-29 22:49:29
942	455	70	Bolsas y limpieza	14.38	0.00	2026-11-29 22:49:29	2026-11-29 22:49:29
943	455	4	Pago de contado	0.00	14.38	2026-11-29 22:49:29	2026-11-29 22:49:29
944	456	55	leche, queso, crema y yogur	204.43	0.00	2026-11-29 22:49:30	2026-11-29 22:49:30
945	456	4	Pago de contado	0.00	204.43	2026-11-29 22:49:30	2026-11-29 22:49:30
946	457	68	Plan mensual	25.00	0.00	2026-11-29 22:49:30	2026-11-29 22:49:30
947	457	4	Pago de contado	0.00	25.00	2026-11-29 22:49:30	2026-11-29 22:49:30
948	458	36	ISSS laboral y patronal	85.84	0.00	2026-11-29 22:49:30	2026-11-29 22:49:30
949	458	37	AFP laboral y patronal	130.82	0.00	2026-11-29 22:49:30	2026-11-29 22:49:30
950	458	6	Pago en línea	0.00	216.66	2026-11-29 22:49:30	2026-11-29 22:49:30
951	459	32	Cancelación de saldo	414.34	0.00	2026-11-29 22:49:30	2026-11-29 22:49:30
952	459	6	Pago al proveedor	0.00	414.34	2026-11-29 22:49:30	2026-11-29 22:49:30
953	460	55	pan francés y pan dulce	72.68	0.00	2026-11-29 22:49:30	2026-11-29 22:49:30
954	460	4	Pago de contado	0.00	72.68	2026-11-29 22:49:30	2026-11-29 22:49:30
955	461	4	Efectivo del corte	762.03	0.00	2026-11-29 22:49:30	2026-11-29 22:49:30
956	461	81	Ventas de mercadería	0.00	762.03	2026-11-29 22:49:30	2026-11-29 22:49:30
957	462	55	pan de caja y pastelitos	87.15	0.00	2026-11-29 22:49:30	2026-11-29 22:49:30
958	462	4	Pago de contado	0.00	87.15	2026-11-29 22:49:30	2026-11-29 22:49:30
959	463	55	café instantáneo	58.93	0.00	2026-11-29 22:49:31	2026-11-29 22:49:31
960	463	4	Pago de contado	0.00	58.93	2026-11-29 22:49:31	2026-11-29 22:49:31
961	464	55	pan dulce y quesadillas	29.52	0.00	2026-11-29 22:49:31	2026-11-29 22:49:31
962	464	4	Pago de contado	0.00	29.52	2026-11-29 22:49:31	2026-11-29 22:49:31
963	465	4	Abono del cliente	35.93	0.00	2026-11-29 22:49:31	2026-11-29 22:49:31
964	465	8	Cancelación de fiado	0.00	35.93	2026-11-29 22:49:31	2026-11-29 22:49:31
965	466	55	dulces, galletas y confitería	49.99	0.00	2026-11-29 22:49:31	2026-11-29 22:49:31
966	466	4	Pago de contado	0.00	49.99	2026-11-29 22:49:31	2026-11-29 22:49:31
967	467	4	Efectivo del corte	596.27	0.00	2026-11-29 22:49:31	2026-11-29 22:49:31
968	467	81	Ventas de mercadería	0.00	596.27	2026-11-29 22:49:31	2026-11-29 22:49:31
969	468	6	Depósito con boleta	500.00	0.00	2026-11-29 22:49:31	2026-11-29 22:49:31
970	468	4	Salida de efectivo	0.00	500.00	2026-11-29 22:49:31	2026-11-29 22:49:31
971	469	55	harina de maíz	92.18	0.00	2026-11-29 22:49:31	2026-11-29 22:49:31
972	469	4	Pago de contado	0.00	92.18	2026-11-29 22:49:31	2026-11-29 22:49:31
973	470	55	champú, jabón de baño y pasta dental	83.30	0.00	2026-11-29 22:49:31	2026-11-29 22:49:31
974	470	4	Pago de contado	0.00	83.30	2026-11-29 22:49:31	2026-11-29 22:49:31
975	471	32	Cancelación de saldo	131.61	0.00	2026-11-29 22:49:31	2026-11-29 22:49:31
976	471	6	Pago al proveedor	0.00	131.61	2026-11-29 22:49:31	2026-11-29 22:49:31
977	472	34	Abono a capital	257.14	0.00	2026-11-29 22:49:32	2026-11-29 22:49:32
978	472	75	Intereses del mes (1 %)	12.86	0.00	2026-11-29 22:49:32	2026-11-29 22:49:32
979	472	6	Débito en cuenta	0.00	270.00	2026-11-29 22:49:32	2026-11-29 22:49:32
980	473	8	Libreta de fiados	44.89	0.00	2026-11-29 22:49:32	2026-11-29 22:49:32
981	473	81	Venta al crédito	0.00	44.89	2026-11-29 22:49:32	2026-11-29 22:49:32
982	474	55	Coca-Cola, Fanta y Agua Cristal	261.86	0.00	2026-11-29 22:49:32	2026-11-29 22:49:32
983	474	4	Pago de contado	0.00	261.86	2026-11-29 22:49:32	2026-11-29 22:49:32
984	475	55	tomate, cebolla, chile verde y plátano	47.92	0.00	2026-11-29 22:49:32	2026-11-29 22:49:32
985	475	4	Pago de contado	0.00	47.92	2026-11-29 22:49:32	2026-11-29 22:49:32
986	476	56	Flete en pick-up	6.00	0.00	2026-11-29 22:49:32	2026-11-29 22:49:32
987	476	4	Pago de contado	0.00	6.00	2026-11-29 22:49:32	2026-11-29 22:49:32
988	477	55	leche, queso, crema y yogur	202.03	0.00	2026-11-29 22:49:32	2026-11-29 22:49:32
989	477	4	Pago de contado	0.00	202.03	2026-11-29 22:49:32	2026-11-29 22:49:32
990	478	55	arroz, frijol, sal, azúcar y aceite	369.08	0.00	2026-11-29 22:49:32	2026-11-29 22:49:32
991	478	32	Compra al crédito	0.00	369.08	2026-11-29 22:49:32	2026-11-29 22:49:32
992	479	55	huevos (cajillas de 30)	102.65	0.00	2026-11-29 22:49:32	2026-11-29 22:49:32
993	479	4	Pago de contado	0.00	102.65	2026-11-29 22:49:32	2026-11-29 22:49:32
994	480	4	Efectivo del corte	830.55	0.00	2026-11-29 22:49:32	2026-11-29 22:49:32
995	480	81	Ventas de mercadería	0.00	830.55	2026-11-29 22:49:32	2026-11-29 22:49:32
996	481	55	pan de caja y pastelitos	90.43	0.00	2026-11-29 22:49:33	2026-11-29 22:49:33
997	481	4	Pago de contado	0.00	90.43	2026-11-29 22:49:33	2026-11-29 22:49:33
998	482	55	boquitas y galletas	140.70	0.00	2026-11-29 22:49:33	2026-11-29 22:49:33
999	482	4	Pago de contado	0.00	140.70	2026-11-29 22:49:33	2026-11-29 22:49:33
1000	483	55	Big Cola, Cifrut y Agua Cielo	65.21	0.00	2026-11-29 22:49:33	2026-11-29 22:49:33
1001	483	4	Pago de contado	0.00	65.21	2026-11-29 22:49:33	2026-11-29 22:49:33
1002	484	4	Efectivo del corte	559.12	0.00	2026-11-29 22:49:33	2026-11-29 22:49:33
1003	484	81	Ventas de mercadería	0.00	559.12	2026-11-29 22:49:33	2026-11-29 22:49:33
1004	485	6	Depósito con boleta	300.00	0.00	2026-11-29 22:49:33	2026-11-29 22:49:33
1005	485	4	Salida de efectivo	0.00	300.00	2026-11-29 22:49:33	2026-11-29 22:49:33
1006	486	55	boquitas	122.08	0.00	2026-11-29 22:49:33	2026-11-29 22:49:33
1007	486	4	Pago de contado	0.00	122.08	2026-11-29 22:49:33	2026-11-29 22:49:33
1008	487	70	Papelería y bolsas	13.44	0.00	2026-11-29 22:49:33	2026-11-29 22:49:33
1009	487	4	Pago de contado	0.00	13.44	2026-11-29 22:49:33	2026-11-29 22:49:33
1010	488	55	Coca-Cola, Fanta y Agua Cristal	227.50	0.00	2026-11-29 22:49:33	2026-11-29 22:49:33
1011	488	4	Pago de contado	0.00	227.50	2026-11-29 22:49:33	2026-11-29 22:49:33
1012	489	55	leche, queso, crema y yogur	184.57	0.00	2026-11-29 22:49:34	2026-11-29 22:49:34
1013	489	4	Pago de contado	0.00	184.57	2026-11-29 22:49:34	2026-11-29 22:49:34
1014	490	32	Cancelación de saldo	369.08	0.00	2026-11-29 22:49:34	2026-11-29 22:49:34
1015	490	6	Pago al proveedor	0.00	369.08	2026-11-29 22:49:34	2026-11-29 22:49:34
1016	491	8	Libreta de fiados	41.49	0.00	2026-11-29 22:49:34	2026-11-29 22:49:34
1017	491	81	Venta al crédito	0.00	41.49	2026-11-29 22:49:34	2026-11-29 22:49:34
1018	492	55	pan francés y pan dulce	81.12	0.00	2026-11-29 22:49:34	2026-11-29 22:49:34
1019	492	4	Pago de contado	0.00	81.12	2026-11-29 22:49:34	2026-11-29 22:49:34
1020	493	4	Efectivo del corte	790.82	0.00	2026-11-29 22:49:34	2026-11-29 22:49:34
1021	493	81	Ventas de mercadería	0.00	790.82	2026-11-29 22:49:34	2026-11-29 22:49:34
1022	494	55	pan de caja y pastelitos	78.17	0.00	2026-11-29 22:49:34	2026-11-29 22:49:34
1023	494	4	Pago de contado	0.00	78.17	2026-11-29 22:49:34	2026-11-29 22:49:34
1024	495	4	Abono del cliente	44.89	0.00	2026-11-29 22:49:34	2026-11-29 22:49:34
1025	495	8	Cancelación de fiado	0.00	44.89	2026-11-29 22:49:34	2026-11-29 22:49:34
1026	496	55	pan dulce y quesadillas	29.35	0.00	2026-11-29 22:49:34	2026-11-29 22:49:34
1027	496	4	Pago de contado	0.00	29.35	2026-11-29 22:49:34	2026-11-29 22:49:34
1028	497	55	dulces, galletas y confitería	40.62	0.00	2026-11-29 22:49:34	2026-11-29 22:49:34
1029	497	4	Pago de contado	0.00	40.62	2026-11-29 22:49:34	2026-11-29 22:49:34
1030	498	4	Efectivo del corte	607.00	0.00	2026-11-29 22:49:35	2026-11-29 22:49:35
1031	498	81	Ventas de mercadería	0.00	607.00	2026-11-29 22:49:35	2026-11-29 22:49:35
1032	499	6	Depósito con boleta	650.00	0.00	2026-11-29 22:49:35	2026-11-29 22:49:35
1033	499	4	Salida de efectivo	0.00	650.00	2026-11-29 22:49:35	2026-11-29 22:49:35
1034	500	55	Coca-Cola, Fanta y Agua Cristal	225.22	0.00	2026-11-29 22:49:35	2026-11-29 22:49:35
1035	500	4	Pago de contado	0.00	225.22	2026-11-29 22:49:35	2026-11-29 22:49:35
1036	501	4	Abonos de clientes	97.81	0.00	2026-11-29 22:49:35	2026-11-29 22:49:35
1037	501	8	Cancelación de fiados	0.00	97.81	2026-11-29 22:49:35	2026-11-29 22:49:35
1038	502	4	Comisión	17.89	0.00	2026-11-29 22:49:35	2026-11-29 22:49:35
1039	502	85	Comisión por recargas	0.00	17.89	2026-11-29 22:49:35	2026-11-29 22:49:35
1040	503	4	Efectivo del corte	409.09	0.00	2026-11-29 22:49:35	2026-11-29 22:49:35
1041	503	81	Ventas de mercadería	0.00	409.09	2026-11-29 22:49:35	2026-11-29 22:49:35
1042	504	76	Cargo del banco	2.50	0.00	2026-11-29 22:49:35	2026-11-29 22:49:35
1043	504	6	Débito en cuenta	0.00	2.50	2026-11-29 22:49:35	2026-11-29 22:49:35
1044	505	59	2 sueldos de $408.80	817.60	0.00	2026-11-29 22:49:35	2026-11-29 22:49:35
1045	505	36	ISSS laboral 3 %	0.00	24.52	2026-11-29 22:49:35	2026-11-29 22:49:35
1046	505	37	AFP laboral 7.25 %	0.00	59.28	2026-11-29 22:49:35	2026-11-29 22:49:35
1047	505	41	Sueldos netos por pagar	0.00	733.80	2026-11-29 22:49:35	2026-11-29 22:49:35
1048	506	65	Cuota patronal	132.86	0.00	2026-11-29 22:49:36	2026-11-29 22:49:36
1049	506	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-29 22:49:36	2026-11-29 22:49:36
1050	506	37	AFP patronal 8.75 %	0.00	71.54	2026-11-29 22:49:36	2026-11-29 22:49:36
1051	507	41	Sueldos pagados	733.80	0.00	2026-11-29 22:49:36	2026-11-29 22:49:36
1052	507	6	Pago por transferencia	0.00	733.80	2026-11-29 22:49:36	2026-11-29 22:49:36
1053	508	36	ISSS laboral y patronal	85.84	0.00	2026-11-29 22:49:36	2026-11-29 22:49:36
1054	508	37	AFP laboral y patronal	130.82	0.00	2026-11-29 22:49:36	2026-11-29 22:49:36
1055	508	6	Pago en línea	0.00	216.66	2026-11-29 22:49:36	2026-11-29 22:49:36
1056	509	61	3 meses de $23.33	70.00	0.00	2026-11-29 22:49:36	2026-11-29 22:49:36
1057	509	26	Depreciación del periodo	0.00	70.00	2026-11-29 22:49:36	2026-11-29 22:49:36
1058	510	54	\N	3300.00	0.00	2026-11-29 22:49:36	2026-11-29 22:49:36
1059	510	11	\N	0.00	3300.00	2026-11-29 22:49:36	2026-11-29 22:49:36
1060	511	54	\N	14049.16	0.00	2026-11-29 22:49:36	2026-11-29 22:49:36
1061	511	55	\N	0.00	14049.16	2026-11-29 22:49:36	2026-11-29 22:49:36
1062	512	54	\N	36.00	0.00	2026-11-29 22:49:36	2026-11-29 22:49:36
1063	512	56	\N	0.00	36.00	2026-11-29 22:49:36	2026-11-29 22:49:36
1064	513	83	\N	11.40	0.00	2026-11-29 22:49:36	2026-11-29 22:49:36
1065	513	54	\N	0.00	11.40	2026-11-29 22:49:36	2026-11-29 22:49:36
1066	514	11	Conteo físico	3450.00	0.00	2026-11-29 22:49:36	2026-11-29 22:49:36
1067	514	54	\N	0.00	3450.00	2026-11-29 22:49:36	2026-11-29 22:49:36
1068	515	4	Efectivo en caja	1423.84	0.00	2026-11-29 22:50:57	2026-11-29 22:50:57
1069	515	6	Saldo en cuenta bancaria	1027.92	0.00	2026-11-29 22:50:57	2026-11-29 22:50:57
1070	515	11	Mercadería según conteo inicial	3450.00	0.00	2026-11-29 22:50:57	2026-11-29 22:50:57
1071	515	21	Estantes, vitrina, congelador y refrigeradora	2800.00	0.00	2026-11-29 22:50:57	2026-11-29 22:50:57
1072	515	34	Saldo del préstamo bancario	0.00	1028.58	2026-11-29 22:50:57	2026-11-29 22:50:57
1073	515	26	Depreciación acumulada a la fecha	0.00	466.67	2026-11-29 22:50:57	2026-11-29 22:50:57
1074	515	46	Capital de la propietaria	0.00	7206.51	2026-11-29 22:50:57	2026-11-29 22:50:57
1075	516	55	harina de maíz	94.93	0.00	2026-11-29 22:50:57	2026-11-29 22:50:57
1076	516	4	Pago de contado	0.00	94.93	2026-11-29 22:50:57	2026-11-29 22:50:57
1077	517	55	Coca-Cola, Fanta y Agua Cristal	253.19	0.00	2026-11-29 22:50:58	2026-11-29 22:50:58
1078	517	4	Pago de contado	0.00	253.19	2026-11-29 22:50:58	2026-11-29 22:50:58
1079	518	55	tomate, cebolla, chile verde y plátano	56.64	0.00	2026-11-29 22:50:58	2026-11-29 22:50:58
1080	518	4	Pago de contado	0.00	56.64	2026-11-29 22:50:58	2026-11-29 22:50:58
1081	519	56	Flete en pick-up	6.00	0.00	2026-11-29 22:50:58	2026-11-29 22:50:58
1082	519	4	Pago de contado	0.00	6.00	2026-11-29 22:50:58	2026-11-29 22:50:58
1083	520	55	leche, queso, crema y yogur	204.08	0.00	2026-11-29 22:50:58	2026-11-29 22:50:58
1084	520	4	Pago de contado	0.00	204.08	2026-11-29 22:50:58	2026-11-29 22:50:58
1085	521	55	arroz, frijol, sal, azúcar y aceite	360.27	0.00	2026-11-29 22:50:58	2026-11-29 22:50:58
1086	521	32	Compra al crédito	0.00	360.27	2026-11-29 22:50:58	2026-11-29 22:50:58
1087	522	55	huevos (cajillas de 30)	105.74	0.00	2026-11-29 22:50:58	2026-11-29 22:50:58
1088	522	4	Pago de contado	0.00	105.74	2026-11-29 22:50:58	2026-11-29 22:50:58
1089	523	4	Efectivo del corte	772.47	0.00	2026-11-29 22:50:58	2026-11-29 22:50:58
1090	523	81	Ventas de mercadería	0.00	772.47	2026-11-29 22:50:58	2026-11-29 22:50:58
1091	524	55	pan de caja y pastelitos	85.39	0.00	2026-11-29 22:50:58	2026-11-29 22:50:58
1092	524	4	Pago de contado	0.00	85.39	2026-11-29 22:50:58	2026-11-29 22:50:58
1093	525	55	boquitas y galletas	140.68	0.00	2026-11-29 22:50:59	2026-11-29 22:50:59
1094	525	4	Pago de contado	0.00	140.68	2026-11-29 22:50:59	2026-11-29 22:50:59
1095	526	66	Consumo del mes anterior	43.66	0.00	2026-11-29 22:50:59	2026-11-29 22:50:59
1096	526	4	Pago de contado	0.00	43.66	2026-11-29 22:50:59	2026-11-29 22:50:59
1097	527	8	Libreta de fiados	54.50	0.00	2026-11-29 22:50:59	2026-11-29 22:50:59
1098	527	81	Venta al crédito	0.00	54.50	2026-11-29 22:50:59	2026-11-29 22:50:59
1099	528	55	Big Cola, Cifrut y Agua Cielo	66.30	0.00	2026-11-29 22:50:59	2026-11-29 22:50:59
1100	528	4	Pago de contado	0.00	66.30	2026-11-29 22:50:59	2026-11-29 22:50:59
1101	529	4	Efectivo del corte	584.91	0.00	2026-11-29 22:50:59	2026-11-29 22:50:59
1102	529	81	Ventas de mercadería	0.00	584.91	2026-11-29 22:50:59	2026-11-29 22:50:59
1103	530	6	Depósito con boleta	600.00	0.00	2026-11-29 22:50:59	2026-11-29 22:50:59
1104	530	4	Salida de efectivo	0.00	600.00	2026-11-29 22:50:59	2026-11-29 22:50:59
1105	531	55	boquitas	131.07	0.00	2026-11-29 22:50:59	2026-11-29 22:50:59
1106	531	4	Pago de contado	0.00	131.07	2026-11-29 22:50:59	2026-11-29 22:50:59
1107	532	67	Consumo del mes anterior	10.27	0.00	2026-11-29 22:50:59	2026-11-29 22:50:59
1108	532	4	Pago de contado	0.00	10.27	2026-11-29 22:50:59	2026-11-29 22:50:59
1109	533	55	Coca-Cola, Fanta y Agua Cristal	247.24	0.00	2026-11-29 22:50:59	2026-11-29 22:50:59
1110	533	4	Pago de contado	0.00	247.24	2026-11-29 22:50:59	2026-11-29 22:50:59
1269	610	4	Pago de contado	0.00	80.86	2026-11-29 22:51:08	2026-11-29 22:51:08
1111	534	55	detergente, lejía y jabón de lavar	148.12	0.00	2026-11-29 22:51:00	2026-11-29 22:51:00
1112	534	32	Compra al crédito	0.00	148.12	2026-11-29 22:51:00	2026-11-29 22:51:00
1113	535	70	Bolsas y limpieza	14.95	0.00	2026-11-29 22:51:00	2026-11-29 22:51:00
1114	535	4	Pago de contado	0.00	14.95	2026-11-29 22:51:00	2026-11-29 22:51:00
1115	536	55	leche, queso, crema y yogur	187.83	0.00	2026-11-29 22:51:00	2026-11-29 22:51:00
1116	536	4	Pago de contado	0.00	187.83	2026-11-29 22:51:00	2026-11-29 22:51:00
1117	537	68	Plan mensual	25.00	0.00	2026-11-29 22:51:00	2026-11-29 22:51:00
1118	537	4	Pago de contado	0.00	25.00	2026-11-29 22:51:00	2026-11-29 22:51:00
1119	538	32	Cancelación de saldo	360.27	0.00	2026-11-29 22:51:00	2026-11-29 22:51:00
1120	538	6	Pago al proveedor	0.00	360.27	2026-11-29 22:51:00	2026-11-29 22:51:00
1121	539	55	pan francés y pan dulce	71.56	0.00	2026-11-29 22:51:00	2026-11-29 22:51:00
1122	539	4	Pago de contado	0.00	71.56	2026-11-29 22:51:00	2026-11-29 22:51:00
1123	540	4	Efectivo del corte	785.73	0.00	2026-11-29 22:51:00	2026-11-29 22:51:00
1124	540	81	Ventas de mercadería	0.00	785.73	2026-11-29 22:51:00	2026-11-29 22:51:00
1125	541	55	pan de caja y pastelitos	80.82	0.00	2026-11-29 22:51:00	2026-11-29 22:51:00
1126	541	4	Pago de contado	0.00	80.82	2026-11-29 22:51:00	2026-11-29 22:51:00
1127	542	55	café instantáneo	58.54	0.00	2026-11-29 22:51:00	2026-11-29 22:51:00
1128	542	4	Pago de contado	0.00	58.54	2026-11-29 22:51:00	2026-11-29 22:51:00
1129	543	55	pan dulce y quesadillas	24.37	0.00	2026-11-29 22:51:01	2026-11-29 22:51:01
1130	543	4	Pago de contado	0.00	24.37	2026-11-29 22:51:01	2026-11-29 22:51:01
1131	544	4	Abono del cliente	54.50	0.00	2026-11-29 22:51:01	2026-11-29 22:51:01
1132	544	8	Cancelación de fiado	0.00	54.50	2026-11-29 22:51:01	2026-11-29 22:51:01
1133	545	55	dulces, galletas y confitería	33.87	0.00	2026-11-29 22:51:01	2026-11-29 22:51:01
1134	545	4	Pago de contado	0.00	33.87	2026-11-29 22:51:01	2026-11-29 22:51:01
1135	546	4	Efectivo del corte	598.33	0.00	2026-11-29 22:51:01	2026-11-29 22:51:01
1136	546	81	Ventas de mercadería	0.00	598.33	2026-11-29 22:51:01	2026-11-29 22:51:01
1137	547	6	Depósito con boleta	550.00	0.00	2026-11-29 22:51:01	2026-11-29 22:51:01
1138	547	4	Salida de efectivo	0.00	550.00	2026-11-29 22:51:01	2026-11-29 22:51:01
1139	548	55	harina de maíz	86.06	0.00	2026-11-29 22:51:01	2026-11-29 22:51:01
1140	548	4	Pago de contado	0.00	86.06	2026-11-29 22:51:01	2026-11-29 22:51:01
1141	549	55	champú, jabón de baño y pasta dental	102.86	0.00	2026-11-29 22:51:01	2026-11-29 22:51:01
1142	549	4	Pago de contado	0.00	102.86	2026-11-29 22:51:01	2026-11-29 22:51:01
1143	550	32	Cancelación de saldo	148.12	0.00	2026-11-29 22:51:01	2026-11-29 22:51:01
1144	550	6	Pago al proveedor	0.00	148.12	2026-11-29 22:51:01	2026-11-29 22:51:01
1145	551	34	Abono a capital	257.14	0.00	2026-11-29 22:51:02	2026-11-29 22:51:02
1146	551	75	Intereses del mes (1 %)	10.29	0.00	2026-11-29 22:51:02	2026-11-29 22:51:02
1147	551	6	Débito en cuenta	0.00	267.43	2026-11-29 22:51:02	2026-11-29 22:51:02
1148	552	8	Libreta de fiados	34.24	0.00	2026-11-29 22:51:02	2026-11-29 22:51:02
1149	552	81	Venta al crédito	0.00	34.24	2026-11-29 22:51:02	2026-11-29 22:51:02
1150	553	55	Coca-Cola, Fanta y Agua Cristal	235.47	0.00	2026-11-29 22:51:02	2026-11-29 22:51:02
1151	553	4	Pago de contado	0.00	235.47	2026-11-29 22:51:02	2026-11-29 22:51:02
1152	554	55	tomate, cebolla, chile verde y plátano	44.00	0.00	2026-11-29 22:51:02	2026-11-29 22:51:02
1153	554	4	Pago de contado	0.00	44.00	2026-11-29 22:51:02	2026-11-29 22:51:02
1154	555	56	Flete en pick-up	6.00	0.00	2026-11-29 22:51:02	2026-11-29 22:51:02
1155	555	4	Pago de contado	0.00	6.00	2026-11-29 22:51:02	2026-11-29 22:51:02
1156	556	55	leche, queso, crema y yogur	200.53	0.00	2026-11-29 22:51:02	2026-11-29 22:51:02
1157	556	4	Pago de contado	0.00	200.53	2026-11-29 22:51:02	2026-11-29 22:51:02
1158	557	55	arroz, frijol, sal, azúcar y aceite	387.20	0.00	2026-11-29 22:51:02	2026-11-29 22:51:02
1159	557	32	Compra al crédito	0.00	387.20	2026-11-29 22:51:02	2026-11-29 22:51:02
1160	558	55	huevos (cajillas de 30)	103.89	0.00	2026-11-29 22:51:02	2026-11-29 22:51:02
1161	558	4	Pago de contado	0.00	103.89	2026-11-29 22:51:02	2026-11-29 22:51:02
1162	559	4	Efectivo del corte	821.71	0.00	2026-11-29 22:51:02	2026-11-29 22:51:02
1163	559	81	Ventas de mercadería	0.00	821.71	2026-11-29 22:51:02	2026-11-29 22:51:02
1164	560	55	pan de caja y pastelitos	84.92	0.00	2026-11-29 22:51:03	2026-11-29 22:51:03
1165	560	4	Pago de contado	0.00	84.92	2026-11-29 22:51:03	2026-11-29 22:51:03
1166	561	55	boquitas y galletas	130.69	0.00	2026-11-29 22:51:03	2026-11-29 22:51:03
1167	561	4	Pago de contado	0.00	130.69	2026-11-29 22:51:03	2026-11-29 22:51:03
1168	562	55	Big Cola, Cifrut y Agua Cielo	66.16	0.00	2026-11-29 22:51:03	2026-11-29 22:51:03
1169	562	4	Pago de contado	0.00	66.16	2026-11-29 22:51:03	2026-11-29 22:51:03
1170	563	4	Efectivo del corte	627.04	0.00	2026-11-29 22:51:03	2026-11-29 22:51:03
1171	563	81	Ventas de mercadería	0.00	627.04	2026-11-29 22:51:03	2026-11-29 22:51:03
1172	564	6	Depósito con boleta	400.00	0.00	2026-11-29 22:51:03	2026-11-29 22:51:03
1173	564	4	Salida de efectivo	0.00	400.00	2026-11-29 22:51:03	2026-11-29 22:51:03
1174	565	55	boquitas	114.80	0.00	2026-11-29 22:51:03	2026-11-29 22:51:03
1175	565	4	Pago de contado	0.00	114.80	2026-11-29 22:51:03	2026-11-29 22:51:03
1176	566	70	Papelería y bolsas	10.99	0.00	2026-11-29 22:51:03	2026-11-29 22:51:03
1177	566	4	Pago de contado	0.00	10.99	2026-11-29 22:51:03	2026-11-29 22:51:03
1178	567	55	Coca-Cola, Fanta y Agua Cristal	224.90	0.00	2026-11-29 22:51:03	2026-11-29 22:51:03
1179	567	4	Pago de contado	0.00	224.90	2026-11-29 22:51:03	2026-11-29 22:51:03
1180	568	55	leche, queso, crema y yogur	176.08	0.00	2026-11-29 22:51:03	2026-11-29 22:51:03
1181	568	4	Pago de contado	0.00	176.08	2026-11-29 22:51:03	2026-11-29 22:51:03
1182	569	32	Cancelación de saldo	387.20	0.00	2026-11-29 22:51:04	2026-11-29 22:51:04
1183	569	6	Pago al proveedor	0.00	387.20	2026-11-29 22:51:04	2026-11-29 22:51:04
1184	570	8	Libreta de fiados	44.50	0.00	2026-11-29 22:51:04	2026-11-29 22:51:04
1185	570	81	Venta al crédito	0.00	44.50	2026-11-29 22:51:04	2026-11-29 22:51:04
1186	571	55	pan francés y pan dulce	74.60	0.00	2026-11-29 22:51:04	2026-11-29 22:51:04
1187	571	4	Pago de contado	0.00	74.60	2026-11-29 22:51:04	2026-11-29 22:51:04
1188	572	4	Efectivo del corte	826.62	0.00	2026-11-29 22:51:04	2026-11-29 22:51:04
1189	572	81	Ventas de mercadería	0.00	826.62	2026-11-29 22:51:04	2026-11-29 22:51:04
1270	611	4	Efectivo del corte	826.41	0.00	2026-11-29 22:51:09	2026-11-29 22:51:09
1190	573	55	pan de caja y pastelitos	86.56	0.00	2026-11-29 22:51:04	2026-11-29 22:51:04
1191	573	4	Pago de contado	0.00	86.56	2026-11-29 22:51:04	2026-11-29 22:51:04
1192	574	4	Abono del cliente	34.24	0.00	2026-11-29 22:51:04	2026-11-29 22:51:04
1193	574	8	Cancelación de fiado	0.00	34.24	2026-11-29 22:51:04	2026-11-29 22:51:04
1194	575	55	pan dulce y quesadillas	26.49	0.00	2026-11-29 22:51:04	2026-11-29 22:51:04
1195	575	4	Pago de contado	0.00	26.49	2026-11-29 22:51:04	2026-11-29 22:51:04
1196	576	55	dulces, galletas y confitería	50.06	0.00	2026-11-29 22:51:04	2026-11-29 22:51:04
1197	576	4	Pago de contado	0.00	50.06	2026-11-29 22:51:04	2026-11-29 22:51:04
1198	577	4	Efectivo del corte	635.85	0.00	2026-11-29 22:51:05	2026-11-29 22:51:05
1199	577	81	Ventas de mercadería	0.00	635.85	2026-11-29 22:51:05	2026-11-29 22:51:05
1200	578	6	Depósito con boleta	700.00	0.00	2026-11-29 22:51:05	2026-11-29 22:51:05
1201	578	4	Salida de efectivo	0.00	700.00	2026-11-29 22:51:05	2026-11-29 22:51:05
1202	579	55	Coca-Cola, Fanta y Agua Cristal	248.84	0.00	2026-11-29 22:51:05	2026-11-29 22:51:05
1203	579	4	Pago de contado	0.00	248.84	2026-11-29 22:51:05	2026-11-29 22:51:05
1204	580	4	Comisión	18.34	0.00	2026-11-29 22:51:05	2026-11-29 22:51:05
1205	580	85	Comisión por recargas	0.00	18.34	2026-11-29 22:51:05	2026-11-29 22:51:05
1206	581	4	Efectivo del corte	385.63	0.00	2026-11-29 22:51:05	2026-11-29 22:51:05
1207	581	81	Ventas de mercadería	0.00	385.63	2026-11-29 22:51:05	2026-11-29 22:51:05
1208	582	76	Cargo del banco	2.50	0.00	2026-11-29 22:51:05	2026-11-29 22:51:05
1209	582	6	Débito en cuenta	0.00	2.50	2026-11-29 22:51:05	2026-11-29 22:51:05
1210	583	59	2 sueldos de $408.80	817.60	0.00	2026-11-29 22:51:05	2026-11-29 22:51:05
1211	583	36	ISSS laboral 3 %	0.00	24.52	2026-11-29 22:51:05	2026-11-29 22:51:05
1212	583	37	AFP laboral 7.25 %	0.00	59.28	2026-11-29 22:51:05	2026-11-29 22:51:05
1213	583	41	Sueldos netos por pagar	0.00	733.80	2026-11-29 22:51:05	2026-11-29 22:51:05
1214	584	65	Cuota patronal	132.86	0.00	2026-11-29 22:51:05	2026-11-29 22:51:05
1215	584	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-29 22:51:05	2026-11-29 22:51:05
1216	584	37	AFP patronal 8.75 %	0.00	71.54	2026-11-29 22:51:05	2026-11-29 22:51:05
1217	585	41	Sueldos pagados	733.80	0.00	2026-11-29 22:51:05	2026-11-29 22:51:05
1218	585	6	Pago por transferencia	0.00	733.80	2026-11-29 22:51:05	2026-11-29 22:51:05
1219	586	55	harina de maíz	94.96	0.00	2026-11-29 22:51:06	2026-11-29 22:51:06
1220	586	4	Pago de contado	0.00	94.96	2026-11-29 22:51:06	2026-11-29 22:51:06
1221	587	55	Coca-Cola, Fanta y Agua Cristal	229.60	0.00	2026-11-29 22:51:06	2026-11-29 22:51:06
1222	587	4	Pago de contado	0.00	229.60	2026-11-29 22:51:06	2026-11-29 22:51:06
1223	588	55	tomate, cebolla, chile verde y plátano	44.14	0.00	2026-11-29 22:51:06	2026-11-29 22:51:06
1224	588	4	Pago de contado	0.00	44.14	2026-11-29 22:51:06	2026-11-29 22:51:06
1225	589	56	Flete en pick-up	6.00	0.00	2026-11-29 22:51:06	2026-11-29 22:51:06
1226	589	4	Pago de contado	0.00	6.00	2026-11-29 22:51:06	2026-11-29 22:51:06
1227	590	55	leche, queso, crema y yogur	176.72	0.00	2026-11-29 22:51:06	2026-11-29 22:51:06
1228	590	4	Pago de contado	0.00	176.72	2026-11-29 22:51:06	2026-11-29 22:51:06
1229	591	55	arroz, frijol, sal, azúcar y aceite	351.21	0.00	2026-11-29 22:51:06	2026-11-29 22:51:06
1230	591	32	Compra al crédito	0.00	351.21	2026-11-29 22:51:06	2026-11-29 22:51:06
1231	592	55	huevos (cajillas de 30)	104.07	0.00	2026-11-29 22:51:06	2026-11-29 22:51:06
1232	592	4	Pago de contado	0.00	104.07	2026-11-29 22:51:06	2026-11-29 22:51:06
1233	593	4	Efectivo del corte	865.86	0.00	2026-11-29 22:51:06	2026-11-29 22:51:06
1234	593	81	Ventas de mercadería	0.00	865.86	2026-11-29 22:51:06	2026-11-29 22:51:06
1235	594	55	pan de caja y pastelitos	86.02	0.00	2026-11-29 22:51:07	2026-11-29 22:51:07
1236	594	4	Pago de contado	0.00	86.02	2026-11-29 22:51:07	2026-11-29 22:51:07
1237	595	55	boquitas y galletas	125.47	0.00	2026-11-29 22:51:07	2026-11-29 22:51:07
1238	595	4	Pago de contado	0.00	125.47	2026-11-29 22:51:07	2026-11-29 22:51:07
1239	596	66	Consumo del mes anterior	42.20	0.00	2026-11-29 22:51:07	2026-11-29 22:51:07
1240	596	4	Pago de contado	0.00	42.20	2026-11-29 22:51:07	2026-11-29 22:51:07
1241	597	8	Libreta de fiados	43.12	0.00	2026-11-29 22:51:07	2026-11-29 22:51:07
1242	597	81	Venta al crédito	0.00	43.12	2026-11-29 22:51:07	2026-11-29 22:51:07
1243	598	55	Big Cola, Cifrut y Agua Cielo	71.39	0.00	2026-11-29 22:51:07	2026-11-29 22:51:07
1244	598	4	Pago de contado	0.00	71.39	2026-11-29 22:51:07	2026-11-29 22:51:07
1245	599	4	Efectivo del corte	560.25	0.00	2026-11-29 22:51:07	2026-11-29 22:51:07
1246	599	81	Ventas de mercadería	0.00	560.25	2026-11-29 22:51:07	2026-11-29 22:51:07
1247	600	6	Depósito con boleta	600.00	0.00	2026-11-29 22:51:07	2026-11-29 22:51:07
1248	600	4	Salida de efectivo	0.00	600.00	2026-11-29 22:51:07	2026-11-29 22:51:07
1249	601	55	boquitas	134.20	0.00	2026-11-29 22:51:07	2026-11-29 22:51:07
1250	601	4	Pago de contado	0.00	134.20	2026-11-29 22:51:07	2026-11-29 22:51:07
1251	602	67	Consumo del mes anterior	10.71	0.00	2026-11-29 22:51:07	2026-11-29 22:51:07
1252	602	4	Pago de contado	0.00	10.71	2026-11-29 22:51:07	2026-11-29 22:51:07
1253	603	55	Coca-Cola, Fanta y Agua Cristal	258.27	0.00	2026-11-29 22:51:08	2026-11-29 22:51:08
1254	603	4	Pago de contado	0.00	258.27	2026-11-29 22:51:08	2026-11-29 22:51:08
1255	604	55	detergente, lejía y jabón de lavar	153.22	0.00	2026-11-29 22:51:08	2026-11-29 22:51:08
1256	604	32	Compra al crédito	0.00	153.22	2026-11-29 22:51:08	2026-11-29 22:51:08
1257	605	70	Bolsas y limpieza	14.25	0.00	2026-11-29 22:51:08	2026-11-29 22:51:08
1258	605	4	Pago de contado	0.00	14.25	2026-11-29 22:51:08	2026-11-29 22:51:08
1259	606	55	leche, queso, crema y yogur	180.84	0.00	2026-11-29 22:51:08	2026-11-29 22:51:08
1260	606	4	Pago de contado	0.00	180.84	2026-11-29 22:51:08	2026-11-29 22:51:08
1261	607	68	Plan mensual	25.00	0.00	2026-11-29 22:51:08	2026-11-29 22:51:08
1262	607	4	Pago de contado	0.00	25.00	2026-11-29 22:51:08	2026-11-29 22:51:08
1263	608	36	ISSS laboral y patronal	85.84	0.00	2026-11-29 22:51:08	2026-11-29 22:51:08
1264	608	37	AFP laboral y patronal	130.82	0.00	2026-11-29 22:51:08	2026-11-29 22:51:08
1265	608	6	Pago en línea	0.00	216.66	2026-11-29 22:51:08	2026-11-29 22:51:08
1266	609	32	Cancelación de saldo	351.21	0.00	2026-11-29 22:51:08	2026-11-29 22:51:08
1267	609	6	Pago al proveedor	0.00	351.21	2026-11-29 22:51:08	2026-11-29 22:51:08
1268	610	55	pan francés y pan dulce	80.86	0.00	2026-11-29 22:51:08	2026-11-29 22:51:08
1271	611	81	Ventas de mercadería	0.00	826.41	2026-11-29 22:51:09	2026-11-29 22:51:09
1272	612	55	pan de caja y pastelitos	82.89	0.00	2026-11-29 22:51:09	2026-11-29 22:51:09
1273	612	4	Pago de contado	0.00	82.89	2026-11-29 22:51:09	2026-11-29 22:51:09
1274	613	55	café instantáneo	59.80	0.00	2026-11-29 22:51:09	2026-11-29 22:51:09
1275	613	4	Pago de contado	0.00	59.80	2026-11-29 22:51:09	2026-11-29 22:51:09
1276	614	55	pan dulce y quesadillas	33.80	0.00	2026-11-29 22:51:09	2026-11-29 22:51:09
1277	614	4	Pago de contado	0.00	33.80	2026-11-29 22:51:09	2026-11-29 22:51:09
1278	615	4	Abono del cliente	43.12	0.00	2026-11-29 22:51:09	2026-11-29 22:51:09
1279	615	8	Cancelación de fiado	0.00	43.12	2026-11-29 22:51:09	2026-11-29 22:51:09
1280	616	55	dulces, galletas y confitería	51.21	0.00	2026-11-29 22:51:09	2026-11-29 22:51:09
1281	616	4	Pago de contado	0.00	51.21	2026-11-29 22:51:09	2026-11-29 22:51:09
1282	617	4	Efectivo del corte	592.93	0.00	2026-11-29 22:51:09	2026-11-29 22:51:09
1283	617	81	Ventas de mercadería	0.00	592.93	2026-11-29 22:51:09	2026-11-29 22:51:09
1284	618	6	Depósito con boleta	550.00	0.00	2026-11-29 22:51:09	2026-11-29 22:51:09
1285	618	4	Salida de efectivo	0.00	550.00	2026-11-29 22:51:09	2026-11-29 22:51:09
1286	619	55	harina de maíz	92.16	0.00	2026-11-29 22:51:09	2026-11-29 22:51:09
1287	619	4	Pago de contado	0.00	92.16	2026-11-29 22:51:09	2026-11-29 22:51:09
1288	620	55	champú, jabón de baño y pasta dental	97.69	0.00	2026-11-29 22:51:10	2026-11-29 22:51:10
1289	620	4	Pago de contado	0.00	97.69	2026-11-29 22:51:10	2026-11-29 22:51:10
1290	621	32	Cancelación de saldo	153.22	0.00	2026-11-29 22:51:10	2026-11-29 22:51:10
1291	621	6	Pago al proveedor	0.00	153.22	2026-11-29 22:51:10	2026-11-29 22:51:10
1292	622	34	Abono a capital	257.14	0.00	2026-11-29 22:51:10	2026-11-29 22:51:10
1293	622	75	Intereses del mes (1 %)	7.71	0.00	2026-11-29 22:51:10	2026-11-29 22:51:10
1294	622	6	Débito en cuenta	0.00	264.85	2026-11-29 22:51:10	2026-11-29 22:51:10
1295	623	8	Libreta de fiados	25.79	0.00	2026-11-29 22:51:10	2026-11-29 22:51:10
1296	623	81	Venta al crédito	0.00	25.79	2026-11-29 22:51:10	2026-11-29 22:51:10
1297	624	55	Coca-Cola, Fanta y Agua Cristal	264.88	0.00	2026-11-29 22:51:10	2026-11-29 22:51:10
1298	624	4	Pago de contado	0.00	264.88	2026-11-29 22:51:10	2026-11-29 22:51:10
1299	625	55	tomate, cebolla, chile verde y plátano	42.87	0.00	2026-11-29 22:52:20	2026-11-29 22:52:20
1300	625	4	Pago de contado	0.00	42.87	2026-11-29 22:52:20	2026-11-29 22:52:20
1301	626	56	Flete en pick-up	6.00	0.00	2026-11-29 22:52:20	2026-11-29 22:52:20
1302	626	4	Pago de contado	0.00	6.00	2026-11-29 22:52:20	2026-11-29 22:52:20
1303	627	55	leche, queso, crema y yogur	186.52	0.00	2026-11-29 22:52:21	2026-11-29 22:52:21
1304	627	4	Pago de contado	0.00	186.52	2026-11-29 22:52:21	2026-11-29 22:52:21
1305	628	4	Reintegro	9.20	0.00	2026-11-29 22:52:21	2026-11-29 22:52:21
1306	628	83	Pan vencido	0.00	9.20	2026-11-29 22:52:21	2026-11-29 22:52:21
1307	629	55	arroz, frijol, sal, azúcar y aceite	426.57	0.00	2026-11-29 22:52:21	2026-11-29 22:52:21
1308	629	32	Compra al crédito	0.00	426.57	2026-11-29 22:52:21	2026-11-29 22:52:21
1309	630	55	huevos (cajillas de 30)	112.26	0.00	2026-11-29 22:52:21	2026-11-29 22:52:21
1310	630	4	Pago de contado	0.00	112.26	2026-11-29 22:52:21	2026-11-29 22:52:21
1311	631	4	Efectivo del corte	827.60	0.00	2026-11-29 22:52:21	2026-11-29 22:52:21
1312	631	81	Ventas de mercadería	0.00	827.60	2026-11-29 22:52:21	2026-11-29 22:52:21
1313	632	55	pan de caja y pastelitos	80.21	0.00	2026-11-29 22:52:21	2026-11-29 22:52:21
1314	632	4	Pago de contado	0.00	80.21	2026-11-29 22:52:21	2026-11-29 22:52:21
1315	633	55	boquitas y galletas	125.35	0.00	2026-11-29 22:52:21	2026-11-29 22:52:21
1316	633	4	Pago de contado	0.00	125.35	2026-11-29 22:52:21	2026-11-29 22:52:21
1317	634	55	Big Cola, Cifrut y Agua Cielo	59.80	0.00	2026-11-29 22:52:21	2026-11-29 22:52:21
1318	634	4	Pago de contado	0.00	59.80	2026-11-29 22:52:21	2026-11-29 22:52:21
1319	635	4	Efectivo del corte	613.04	0.00	2026-11-29 22:52:21	2026-11-29 22:52:21
1320	635	81	Ventas de mercadería	0.00	613.04	2026-11-29 22:52:21	2026-11-29 22:52:21
1321	636	6	Depósito con boleta	400.00	0.00	2026-11-29 22:52:22	2026-11-29 22:52:22
1322	636	4	Salida de efectivo	0.00	400.00	2026-11-29 22:52:22	2026-11-29 22:52:22
1323	637	55	boquitas	122.62	0.00	2026-11-29 22:52:22	2026-11-29 22:52:22
1324	637	4	Pago de contado	0.00	122.62	2026-11-29 22:52:22	2026-11-29 22:52:22
1325	638	70	Papelería y bolsas	12.33	0.00	2026-11-29 22:52:22	2026-11-29 22:52:22
1326	638	4	Pago de contado	0.00	12.33	2026-11-29 22:52:22	2026-11-29 22:52:22
1327	639	55	Coca-Cola, Fanta y Agua Cristal	227.12	0.00	2026-11-29 22:52:22	2026-11-29 22:52:22
1328	639	4	Pago de contado	0.00	227.12	2026-11-29 22:52:22	2026-11-29 22:52:22
1329	640	55	leche, queso, crema y yogur	190.63	0.00	2026-11-29 22:52:22	2026-11-29 22:52:22
1330	640	4	Pago de contado	0.00	190.63	2026-11-29 22:52:22	2026-11-29 22:52:22
1331	641	32	Cancelación de saldo	426.57	0.00	2026-11-29 22:52:22	2026-11-29 22:52:22
1332	641	6	Pago al proveedor	0.00	426.57	2026-11-29 22:52:22	2026-11-29 22:52:22
1333	642	8	Libreta de fiados	28.04	0.00	2026-11-29 22:52:22	2026-11-29 22:52:22
1334	642	81	Venta al crédito	0.00	28.04	2026-11-29 22:52:22	2026-11-29 22:52:22
1335	643	55	pan francés y pan dulce	70.36	0.00	2026-11-29 22:52:22	2026-11-29 22:52:22
1336	643	4	Pago de contado	0.00	70.36	2026-11-29 22:52:22	2026-11-29 22:52:22
1337	644	4	Efectivo del corte	837.66	0.00	2026-11-29 22:52:23	2026-11-29 22:52:23
1338	644	81	Ventas de mercadería	0.00	837.66	2026-11-29 22:52:23	2026-11-29 22:52:23
1339	645	55	pan de caja y pastelitos	85.78	0.00	2026-11-29 22:52:23	2026-11-29 22:52:23
1340	645	4	Pago de contado	0.00	85.78	2026-11-29 22:52:23	2026-11-29 22:52:23
1341	646	4	Abono del cliente	25.79	0.00	2026-11-29 22:52:23	2026-11-29 22:52:23
1342	646	8	Cancelación de fiado	0.00	25.79	2026-11-29 22:52:23	2026-11-29 22:52:23
1343	647	55	pan dulce y quesadillas	25.05	0.00	2026-11-29 22:52:23	2026-11-29 22:52:23
1344	647	4	Pago de contado	0.00	25.05	2026-11-29 22:52:23	2026-11-29 22:52:23
1345	648	55	dulces, galletas y confitería	38.74	0.00	2026-11-29 22:52:23	2026-11-29 22:52:23
1346	648	4	Pago de contado	0.00	38.74	2026-11-29 22:52:23	2026-11-29 22:52:23
1347	649	4	Efectivo del corte	549.27	0.00	2026-11-29 22:52:23	2026-11-29 22:52:23
1348	649	81	Ventas de mercadería	0.00	549.27	2026-11-29 22:52:23	2026-11-29 22:52:23
1349	650	6	Depósito con boleta	650.00	0.00	2026-11-29 22:52:23	2026-11-29 22:52:23
1350	650	4	Salida de efectivo	0.00	650.00	2026-11-29 22:52:23	2026-11-29 22:52:23
1351	651	55	Coca-Cola, Fanta y Agua Cristal	232.47	0.00	2026-11-29 22:52:23	2026-11-29 22:52:23
1352	651	4	Pago de contado	0.00	232.47	2026-11-29 22:52:23	2026-11-29 22:52:23
1353	652	4	Comisión	20.96	0.00	2026-11-29 22:52:23	2026-11-29 22:52:23
1354	652	85	Comisión por recargas	0.00	20.96	2026-11-29 22:52:23	2026-11-29 22:52:23
1355	653	4	Efectivo del corte	639.85	0.00	2026-11-29 22:52:24	2026-11-29 22:52:24
1356	653	81	Ventas de mercadería	0.00	639.85	2026-11-29 22:52:24	2026-11-29 22:52:24
1357	654	76	Cargo del banco	2.50	0.00	2026-11-29 22:52:24	2026-11-29 22:52:24
1358	654	6	Débito en cuenta	0.00	2.50	2026-11-29 22:52:24	2026-11-29 22:52:24
1359	655	59	2 sueldos de $408.80	817.60	0.00	2026-11-29 22:52:24	2026-11-29 22:52:24
1360	655	36	ISSS laboral 3 %	0.00	24.52	2026-11-29 22:52:24	2026-11-29 22:52:24
1361	655	37	AFP laboral 7.25 %	0.00	59.28	2026-11-29 22:52:24	2026-11-29 22:52:24
1362	655	41	Sueldos netos por pagar	0.00	733.80	2026-11-29 22:52:24	2026-11-29 22:52:24
1363	656	65	Cuota patronal	132.86	0.00	2026-11-29 22:52:24	2026-11-29 22:52:24
1364	656	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-29 22:52:24	2026-11-29 22:52:24
1365	656	37	AFP patronal 8.75 %	0.00	71.54	2026-11-29 22:52:24	2026-11-29 22:52:24
1366	657	41	Sueldos pagados	733.80	0.00	2026-11-29 22:52:24	2026-11-29 22:52:24
1367	657	6	Pago por transferencia	0.00	733.80	2026-11-29 22:52:24	2026-11-29 22:52:24
1368	658	55	harina de maíz	90.31	0.00	2026-11-29 22:52:24	2026-11-29 22:52:24
1369	658	4	Pago de contado	0.00	90.31	2026-11-29 22:52:24	2026-11-29 22:52:24
1370	659	55	Coca-Cola, Fanta y Agua Cristal	222.84	0.00	2026-11-29 22:52:24	2026-11-29 22:52:24
1371	659	4	Pago de contado	0.00	222.84	2026-11-29 22:52:24	2026-11-29 22:52:24
1372	660	55	tomate, cebolla, chile verde y plátano	48.00	0.00	2026-11-29 22:52:24	2026-11-29 22:52:24
1373	660	4	Pago de contado	0.00	48.00	2026-11-29 22:52:24	2026-11-29 22:52:24
1374	661	56	Flete en pick-up	6.00	0.00	2026-11-29 22:52:25	2026-11-29 22:52:25
1375	661	4	Pago de contado	0.00	6.00	2026-11-29 22:52:25	2026-11-29 22:52:25
1376	662	55	leche, queso, crema y yogur	189.89	0.00	2026-11-29 22:52:25	2026-11-29 22:52:25
1377	662	4	Pago de contado	0.00	189.89	2026-11-29 22:52:25	2026-11-29 22:52:25
1378	663	55	arroz, frijol, sal, azúcar y aceite	368.74	0.00	2026-11-29 22:52:25	2026-11-29 22:52:25
1379	663	32	Compra al crédito	0.00	368.74	2026-11-29 22:52:25	2026-11-29 22:52:25
1380	664	55	huevos (cajillas de 30)	115.26	0.00	2026-11-29 22:52:25	2026-11-29 22:52:25
1381	664	4	Pago de contado	0.00	115.26	2026-11-29 22:52:25	2026-11-29 22:52:25
1382	665	4	Efectivo del corte	772.87	0.00	2026-11-29 22:52:25	2026-11-29 22:52:25
1383	665	81	Ventas de mercadería	0.00	772.87	2026-11-29 22:52:25	2026-11-29 22:52:25
1384	666	55	pan de caja y pastelitos	89.10	0.00	2026-11-29 22:52:25	2026-11-29 22:52:25
1385	666	4	Pago de contado	0.00	89.10	2026-11-29 22:52:25	2026-11-29 22:52:25
1386	667	55	boquitas y galletas	131.21	0.00	2026-11-29 22:52:25	2026-11-29 22:52:25
1387	667	4	Pago de contado	0.00	131.21	2026-11-29 22:52:25	2026-11-29 22:52:25
1388	668	66	Consumo del mes anterior	49.34	0.00	2026-11-29 22:52:25	2026-11-29 22:52:25
1389	668	4	Pago de contado	0.00	49.34	2026-11-29 22:52:25	2026-11-29 22:52:25
1390	669	8	Libreta de fiados	30.71	0.00	2026-11-29 22:52:25	2026-11-29 22:52:25
1391	669	81	Venta al crédito	0.00	30.71	2026-11-29 22:52:25	2026-11-29 22:52:25
1392	670	55	Big Cola, Cifrut y Agua Cielo	61.41	0.00	2026-11-29 22:52:26	2026-11-29 22:52:26
1393	670	4	Pago de contado	0.00	61.41	2026-11-29 22:52:26	2026-11-29 22:52:26
1394	671	4	Efectivo del corte	658.17	0.00	2026-11-29 22:52:26	2026-11-29 22:52:26
1395	671	81	Ventas de mercadería	0.00	658.17	2026-11-29 22:52:26	2026-11-29 22:52:26
1396	672	6	Depósito con boleta	850.00	0.00	2026-11-29 22:52:26	2026-11-29 22:52:26
1397	672	4	Salida de efectivo	0.00	850.00	2026-11-29 22:52:26	2026-11-29 22:52:26
1398	673	55	boquitas	119.99	0.00	2026-11-29 22:52:26	2026-11-29 22:52:26
1399	673	4	Pago de contado	0.00	119.99	2026-11-29 22:52:26	2026-11-29 22:52:26
1400	674	67	Consumo del mes anterior	11.21	0.00	2026-11-29 22:52:26	2026-11-29 22:52:26
1401	674	4	Pago de contado	0.00	11.21	2026-11-29 22:52:26	2026-11-29 22:52:26
1402	675	55	Coca-Cola, Fanta y Agua Cristal	215.64	0.00	2026-11-29 22:52:26	2026-11-29 22:52:26
1403	675	4	Pago de contado	0.00	215.64	2026-11-29 22:52:26	2026-11-29 22:52:26
1404	676	55	detergente, lejía y jabón de lavar	140.18	0.00	2026-11-29 22:52:26	2026-11-29 22:52:26
1405	676	32	Compra al crédito	0.00	140.18	2026-11-29 22:52:26	2026-11-29 22:52:26
1406	677	70	Bolsas y limpieza	12.86	0.00	2026-11-29 22:52:26	2026-11-29 22:52:26
1407	677	4	Pago de contado	0.00	12.86	2026-11-29 22:52:26	2026-11-29 22:52:26
1408	678	55	leche, queso, crema y yogur	175.19	0.00	2026-11-29 22:52:26	2026-11-29 22:52:26
1409	678	4	Pago de contado	0.00	175.19	2026-11-29 22:52:26	2026-11-29 22:52:26
1410	679	68	Plan mensual	25.00	0.00	2026-11-29 22:52:27	2026-11-29 22:52:27
1411	679	4	Pago de contado	0.00	25.00	2026-11-29 22:52:27	2026-11-29 22:52:27
1412	680	36	ISSS laboral y patronal	85.84	0.00	2026-11-29 22:52:27	2026-11-29 22:52:27
1413	680	37	AFP laboral y patronal	130.82	0.00	2026-11-29 22:52:27	2026-11-29 22:52:27
1414	680	6	Pago en línea	0.00	216.66	2026-11-29 22:52:27	2026-11-29 22:52:27
1415	681	32	Cancelación de saldo	368.74	0.00	2026-11-29 22:52:27	2026-11-29 22:52:27
1416	681	6	Pago al proveedor	0.00	368.74	2026-11-29 22:52:27	2026-11-29 22:52:27
1417	682	55	pan francés y pan dulce	76.68	0.00	2026-11-29 22:52:27	2026-11-29 22:52:27
1418	682	4	Pago de contado	0.00	76.68	2026-11-29 22:52:27	2026-11-29 22:52:27
1419	683	4	Efectivo del corte	726.06	0.00	2026-11-29 22:52:27	2026-11-29 22:52:27
1420	683	81	Ventas de mercadería	0.00	726.06	2026-11-29 22:52:27	2026-11-29 22:52:27
1421	684	55	pan de caja y pastelitos	80.88	0.00	2026-11-29 22:52:27	2026-11-29 22:52:27
1422	684	4	Pago de contado	0.00	80.88	2026-11-29 22:52:27	2026-11-29 22:52:27
1423	685	55	café instantáneo	70.20	0.00	2026-11-29 22:52:27	2026-11-29 22:52:27
1424	685	4	Pago de contado	0.00	70.20	2026-11-29 22:52:27	2026-11-29 22:52:27
1425	686	55	pan dulce y quesadillas	24.73	0.00	2026-11-29 22:52:27	2026-11-29 22:52:27
1426	686	4	Pago de contado	0.00	24.73	2026-11-29 22:52:27	2026-11-29 22:52:27
1427	687	4	Abono del cliente	30.71	0.00	2026-11-29 22:52:28	2026-11-29 22:52:28
1428	687	8	Cancelación de fiado	0.00	30.71	2026-11-29 22:52:28	2026-11-29 22:52:28
1508	726	37	AFP laboral 7.25 %	0.00	59.28	2026-11-29 22:52:32	2026-11-29 22:52:32
1429	688	55	dulces, galletas y confitería	40.94	0.00	2026-11-29 22:52:28	2026-11-29 22:52:28
1430	688	4	Pago de contado	0.00	40.94	2026-11-29 22:52:28	2026-11-29 22:52:28
1431	689	4	Efectivo del corte	666.07	0.00	2026-11-29 22:52:28	2026-11-29 22:52:28
1432	689	81	Ventas de mercadería	0.00	666.07	2026-11-29 22:52:28	2026-11-29 22:52:28
1433	690	6	Depósito con boleta	550.00	0.00	2026-11-29 22:52:28	2026-11-29 22:52:28
1434	690	4	Salida de efectivo	0.00	550.00	2026-11-29 22:52:28	2026-11-29 22:52:28
1435	691	55	harina de maíz	82.30	0.00	2026-11-29 22:52:28	2026-11-29 22:52:28
1436	691	4	Pago de contado	0.00	82.30	2026-11-29 22:52:28	2026-11-29 22:52:28
1437	692	55	champú, jabón de baño y pasta dental	97.53	0.00	2026-11-29 22:52:28	2026-11-29 22:52:28
1438	692	4	Pago de contado	0.00	97.53	2026-11-29 22:52:28	2026-11-29 22:52:28
1439	693	32	Cancelación de saldo	140.18	0.00	2026-11-29 22:52:28	2026-11-29 22:52:28
1440	693	6	Pago al proveedor	0.00	140.18	2026-11-29 22:52:28	2026-11-29 22:52:28
1441	694	34	Abono a capital	257.14	0.00	2026-11-29 22:52:28	2026-11-29 22:52:28
1442	694	75	Intereses del mes (1 %)	5.14	0.00	2026-11-29 22:52:28	2026-11-29 22:52:28
1443	694	6	Débito en cuenta	0.00	262.28	2026-11-29 22:52:28	2026-11-29 22:52:28
1444	695	8	Libreta de fiados	43.08	0.00	2026-11-29 22:52:28	2026-11-29 22:52:28
1445	695	81	Venta al crédito	0.00	43.08	2026-11-29 22:52:28	2026-11-29 22:52:28
1446	696	55	Coca-Cola, Fanta y Agua Cristal	218.08	0.00	2026-11-29 22:52:29	2026-11-29 22:52:29
1447	696	4	Pago de contado	0.00	218.08	2026-11-29 22:52:29	2026-11-29 22:52:29
1448	697	55	tomate, cebolla, chile verde y plátano	55.98	0.00	2026-11-29 22:52:29	2026-11-29 22:52:29
1449	697	4	Pago de contado	0.00	55.98	2026-11-29 22:52:29	2026-11-29 22:52:29
1450	698	56	Flete en pick-up	6.00	0.00	2026-11-29 22:52:29	2026-11-29 22:52:29
1451	698	4	Pago de contado	0.00	6.00	2026-11-29 22:52:29	2026-11-29 22:52:29
1452	699	55	leche, queso, crema y yogur	180.84	0.00	2026-11-29 22:52:29	2026-11-29 22:52:29
1453	699	4	Pago de contado	0.00	180.84	2026-11-29 22:52:29	2026-11-29 22:52:29
1454	700	55	arroz, frijol, sal, azúcar y aceite	403.28	0.00	2026-11-29 22:52:29	2026-11-29 22:52:29
1455	700	32	Compra al crédito	0.00	403.28	2026-11-29 22:52:29	2026-11-29 22:52:29
1456	701	55	huevos (cajillas de 30)	111.20	0.00	2026-11-29 22:52:29	2026-11-29 22:52:29
1457	701	4	Pago de contado	0.00	111.20	2026-11-29 22:52:29	2026-11-29 22:52:29
1458	702	4	Efectivo del corte	740.06	0.00	2026-11-29 22:52:29	2026-11-29 22:52:29
1459	702	81	Ventas de mercadería	0.00	740.06	2026-11-29 22:52:29	2026-11-29 22:52:29
1460	703	55	pan de caja y pastelitos	84.54	0.00	2026-11-29 22:52:29	2026-11-29 22:52:29
1461	703	4	Pago de contado	0.00	84.54	2026-11-29 22:52:29	2026-11-29 22:52:29
1462	704	55	boquitas y galletas	137.68	0.00	2026-11-29 22:52:29	2026-11-29 22:52:29
1463	704	4	Pago de contado	0.00	137.68	2026-11-29 22:52:29	2026-11-29 22:52:29
1464	705	55	Big Cola, Cifrut y Agua Cielo	64.07	0.00	2026-11-29 22:52:30	2026-11-29 22:52:30
1465	705	4	Pago de contado	0.00	64.07	2026-11-29 22:52:30	2026-11-29 22:52:30
1466	706	4	Efectivo del corte	644.56	0.00	2026-11-29 22:52:30	2026-11-29 22:52:30
1467	706	81	Ventas de mercadería	0.00	644.56	2026-11-29 22:52:30	2026-11-29 22:52:30
1468	707	6	Depósito con boleta	350.00	0.00	2026-11-29 22:52:30	2026-11-29 22:52:30
1469	707	4	Salida de efectivo	0.00	350.00	2026-11-29 22:52:30	2026-11-29 22:52:30
1470	708	55	boquitas	128.56	0.00	2026-11-29 22:52:30	2026-11-29 22:52:30
1471	708	4	Pago de contado	0.00	128.56	2026-11-29 22:52:30	2026-11-29 22:52:30
1472	709	70	Papelería y bolsas	10.76	0.00	2026-11-29 22:52:30	2026-11-29 22:52:30
1473	709	4	Pago de contado	0.00	10.76	2026-11-29 22:52:30	2026-11-29 22:52:30
1474	710	55	Coca-Cola, Fanta y Agua Cristal	247.59	0.00	2026-11-29 22:52:30	2026-11-29 22:52:30
1475	710	4	Pago de contado	0.00	247.59	2026-11-29 22:52:30	2026-11-29 22:52:30
1476	711	55	leche, queso, crema y yogur	195.44	0.00	2026-11-29 22:52:30	2026-11-29 22:52:30
1477	711	4	Pago de contado	0.00	195.44	2026-11-29 22:52:30	2026-11-29 22:52:30
1478	712	32	Cancelación de saldo	403.28	0.00	2026-11-29 22:52:30	2026-11-29 22:52:30
1479	712	6	Pago al proveedor	0.00	403.28	2026-11-29 22:52:30	2026-11-29 22:52:30
1480	713	8	Libreta de fiados	41.12	0.00	2026-11-29 22:52:30	2026-11-29 22:52:30
1481	713	81	Venta al crédito	0.00	41.12	2026-11-29 22:52:31	2026-11-29 22:52:31
1482	714	55	pan francés y pan dulce	71.28	0.00	2026-11-29 22:52:31	2026-11-29 22:52:31
1483	714	4	Pago de contado	0.00	71.28	2026-11-29 22:52:31	2026-11-29 22:52:31
1484	715	4	Efectivo del corte	743.68	0.00	2026-11-29 22:52:31	2026-11-29 22:52:31
1485	715	81	Ventas de mercadería	0.00	743.68	2026-11-29 22:52:31	2026-11-29 22:52:31
1486	716	55	pan de caja y pastelitos	78.51	0.00	2026-11-29 22:52:31	2026-11-29 22:52:31
1487	716	4	Pago de contado	0.00	78.51	2026-11-29 22:52:31	2026-11-29 22:52:31
1488	717	4	Abono del cliente	43.08	0.00	2026-11-29 22:52:31	2026-11-29 22:52:31
1489	717	8	Cancelación de fiado	0.00	43.08	2026-11-29 22:52:31	2026-11-29 22:52:31
1490	718	55	pan dulce y quesadillas	28.54	0.00	2026-11-29 22:52:31	2026-11-29 22:52:31
1491	718	4	Pago de contado	0.00	28.54	2026-11-29 22:52:31	2026-11-29 22:52:31
1492	719	55	dulces, galletas y confitería	50.88	0.00	2026-11-29 22:52:31	2026-11-29 22:52:31
1493	719	4	Pago de contado	0.00	50.88	2026-11-29 22:52:31	2026-11-29 22:52:31
1494	720	4	Efectivo del corte	649.62	0.00	2026-11-29 22:52:31	2026-11-29 22:52:31
1495	720	81	Ventas de mercadería	0.00	649.62	2026-11-29 22:52:31	2026-11-29 22:52:31
1496	721	6	Depósito con boleta	600.00	0.00	2026-11-29 22:52:31	2026-11-29 22:52:31
1497	721	4	Salida de efectivo	0.00	600.00	2026-11-29 22:52:31	2026-11-29 22:52:31
1498	722	55	Coca-Cola, Fanta y Agua Cristal	263.00	0.00	2026-11-29 22:52:32	2026-11-29 22:52:32
1499	722	4	Pago de contado	0.00	263.00	2026-11-29 22:52:32	2026-11-29 22:52:32
1500	723	4	Comisión	22.42	0.00	2026-11-29 22:52:32	2026-11-29 22:52:32
1501	723	85	Comisión por recargas	0.00	22.42	2026-11-29 22:52:32	2026-11-29 22:52:32
1502	724	4	Efectivo del corte	410.75	0.00	2026-11-29 22:52:32	2026-11-29 22:52:32
1503	724	81	Ventas de mercadería	0.00	410.75	2026-11-29 22:52:32	2026-11-29 22:52:32
1504	725	76	Cargo del banco	2.50	0.00	2026-11-29 22:52:32	2026-11-29 22:52:32
1505	725	6	Débito en cuenta	0.00	2.50	2026-11-29 22:52:32	2026-11-29 22:52:32
1506	726	59	2 sueldos de $408.80	817.60	0.00	2026-11-29 22:52:32	2026-11-29 22:52:32
1507	726	36	ISSS laboral 3 %	0.00	24.52	2026-11-29 22:52:32	2026-11-29 22:52:32
1509	726	41	Sueldos netos por pagar	0.00	733.80	2026-11-29 22:52:32	2026-11-29 22:52:32
1510	727	65	Cuota patronal	132.86	0.00	2026-11-29 22:52:32	2026-11-29 22:52:32
1511	727	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-29 22:52:32	2026-11-29 22:52:32
1512	727	37	AFP patronal 8.75 %	0.00	71.54	2026-11-29 22:52:32	2026-11-29 22:52:32
1513	728	41	Sueldos pagados	733.80	0.00	2026-11-29 22:52:32	2026-11-29 22:52:32
1514	728	6	Pago por transferencia	0.00	733.80	2026-11-29 22:52:32	2026-11-29 22:52:32
1515	729	55	harina de maíz	96.01	0.00	2026-11-29 22:52:32	2026-11-29 22:52:32
1516	729	4	Pago de contado	0.00	96.01	2026-11-29 22:52:32	2026-11-29 22:52:32
1517	730	55	Coca-Cola, Fanta y Agua Cristal	237.46	0.00	2026-11-29 22:52:32	2026-11-29 22:52:32
1518	730	4	Pago de contado	0.00	237.46	2026-11-29 22:52:32	2026-11-29 22:52:32
1519	731	55	tomate, cebolla, chile verde y plátano	53.07	0.00	2026-11-29 22:52:33	2026-11-29 22:52:33
1520	731	4	Pago de contado	0.00	53.07	2026-11-29 22:52:33	2026-11-29 22:52:33
1521	732	56	Flete en pick-up	6.00	0.00	2026-11-29 22:52:33	2026-11-29 22:52:33
1522	732	4	Pago de contado	0.00	6.00	2026-11-29 22:52:33	2026-11-29 22:52:33
1523	733	55	leche, queso, crema y yogur	194.06	0.00	2026-11-29 22:52:33	2026-11-29 22:52:33
1524	733	4	Pago de contado	0.00	194.06	2026-11-29 22:52:33	2026-11-29 22:52:33
1525	734	55	arroz, frijol, sal, azúcar y aceite	397.32	0.00	2026-11-29 22:52:33	2026-11-29 22:52:33
1526	734	32	Compra al crédito	0.00	397.32	2026-11-29 22:52:33	2026-11-29 22:52:33
1527	735	55	huevos (cajillas de 30)	109.74	0.00	2026-11-29 22:53:21	2026-11-29 22:53:21
1528	735	4	Pago de contado	0.00	109.74	2026-11-29 22:53:21	2026-11-29 22:53:21
1529	736	4	Efectivo del corte	803.08	0.00	2026-11-29 22:53:21	2026-11-29 22:53:21
1530	736	81	Ventas de mercadería	0.00	803.08	2026-11-29 22:53:21	2026-11-29 22:53:21
1531	737	55	pan de caja y pastelitos	91.31	0.00	2026-11-29 22:53:22	2026-11-29 22:53:22
1532	737	4	Pago de contado	0.00	91.31	2026-11-29 22:53:22	2026-11-29 22:53:22
1533	738	55	boquitas y galletas	126.02	0.00	2026-11-29 22:53:22	2026-11-29 22:53:22
1534	738	4	Pago de contado	0.00	126.02	2026-11-29 22:53:22	2026-11-29 22:53:22
1535	739	66	Consumo del mes anterior	45.76	0.00	2026-11-29 22:53:22	2026-11-29 22:53:22
1536	739	4	Pago de contado	0.00	45.76	2026-11-29 22:53:22	2026-11-29 22:53:22
1537	740	8	Libreta de fiados	54.99	0.00	2026-11-29 22:53:22	2026-11-29 22:53:22
1538	740	81	Venta al crédito	0.00	54.99	2026-11-29 22:53:22	2026-11-29 22:53:22
1539	741	55	Big Cola, Cifrut y Agua Cielo	67.74	0.00	2026-11-29 22:53:22	2026-11-29 22:53:22
1540	741	4	Pago de contado	0.00	67.74	2026-11-29 22:53:22	2026-11-29 22:53:22
1541	742	4	Efectivo del corte	586.53	0.00	2026-11-29 22:53:22	2026-11-29 22:53:22
1542	742	81	Ventas de mercadería	0.00	586.53	2026-11-29 22:53:22	2026-11-29 22:53:22
1543	743	6	Depósito con boleta	550.00	0.00	2026-11-29 22:53:22	2026-11-29 22:53:22
1544	743	4	Salida de efectivo	0.00	550.00	2026-11-29 22:53:22	2026-11-29 22:53:22
1545	744	55	boquitas	118.95	0.00	2026-11-29 22:53:22	2026-11-29 22:53:22
1546	744	4	Pago de contado	0.00	118.95	2026-11-29 22:53:22	2026-11-29 22:53:22
1547	745	67	Consumo del mes anterior	10.21	0.00	2026-11-29 22:53:22	2026-11-29 22:53:22
1548	745	4	Pago de contado	0.00	10.21	2026-11-29 22:53:22	2026-11-29 22:53:22
1549	746	55	Coca-Cola, Fanta y Agua Cristal	234.23	0.00	2026-11-29 22:53:23	2026-11-29 22:53:23
1550	746	4	Pago de contado	0.00	234.23	2026-11-29 22:53:23	2026-11-29 22:53:23
1551	747	55	detergente, lejía y jabón de lavar	130.89	0.00	2026-11-29 22:53:23	2026-11-29 22:53:23
1552	747	32	Compra al crédito	0.00	130.89	2026-11-29 22:53:23	2026-11-29 22:53:23
1553	748	70	Bolsas y limpieza	15.81	0.00	2026-11-29 22:53:23	2026-11-29 22:53:23
1554	748	4	Pago de contado	0.00	15.81	2026-11-29 22:53:23	2026-11-29 22:53:23
1555	749	55	leche, queso, crema y yogur	184.02	0.00	2026-11-29 22:53:23	2026-11-29 22:53:23
1556	749	4	Pago de contado	0.00	184.02	2026-11-29 22:53:23	2026-11-29 22:53:23
1557	750	68	Plan mensual	25.00	0.00	2026-11-29 22:53:23	2026-11-29 22:53:23
1558	750	4	Pago de contado	0.00	25.00	2026-11-29 22:53:23	2026-11-29 22:53:23
1559	751	36	ISSS laboral y patronal	85.84	0.00	2026-11-29 22:53:23	2026-11-29 22:53:23
1560	751	37	AFP laboral y patronal	130.82	0.00	2026-11-29 22:53:23	2026-11-29 22:53:23
1561	751	6	Pago en línea	0.00	216.66	2026-11-29 22:53:23	2026-11-29 22:53:23
1562	752	32	Cancelación de saldo	397.32	0.00	2026-11-29 22:53:23	2026-11-29 22:53:23
1563	752	6	Pago al proveedor	0.00	397.32	2026-11-29 22:53:23	2026-11-29 22:53:23
1564	753	55	pan francés y pan dulce	76.10	0.00	2026-11-29 22:53:23	2026-11-29 22:53:23
1565	753	4	Pago de contado	0.00	76.10	2026-11-29 22:53:23	2026-11-29 22:53:23
1566	754	4	Efectivo del corte	800.15	0.00	2026-11-29 22:53:23	2026-11-29 22:53:23
1567	754	81	Ventas de mercadería	0.00	800.15	2026-11-29 22:53:23	2026-11-29 22:53:23
1568	755	55	pan de caja y pastelitos	87.80	0.00	2026-11-29 22:53:24	2026-11-29 22:53:24
1569	755	4	Pago de contado	0.00	87.80	2026-11-29 22:53:24	2026-11-29 22:53:24
1570	756	55	café instantáneo	70.86	0.00	2026-11-29 22:53:24	2026-11-29 22:53:24
1571	756	4	Pago de contado	0.00	70.86	2026-11-29 22:53:24	2026-11-29 22:53:24
1572	757	55	pan dulce y quesadillas	33.77	0.00	2026-11-29 22:53:24	2026-11-29 22:53:24
1573	757	4	Pago de contado	0.00	33.77	2026-11-29 22:53:24	2026-11-29 22:53:24
1574	758	4	Abono del cliente	54.99	0.00	2026-11-29 22:53:24	2026-11-29 22:53:24
1575	758	8	Cancelación de fiado	0.00	54.99	2026-11-29 22:53:24	2026-11-29 22:53:24
1576	759	55	dulces, galletas y confitería	45.04	0.00	2026-11-29 22:53:24	2026-11-29 22:53:24
1577	759	4	Pago de contado	0.00	45.04	2026-11-29 22:53:24	2026-11-29 22:53:24
1578	760	4	Efectivo del corte	571.21	0.00	2026-11-29 22:53:24	2026-11-29 22:53:24
1579	760	81	Ventas de mercadería	0.00	571.21	2026-11-29 22:53:24	2026-11-29 22:53:24
1580	761	6	Depósito con boleta	550.00	0.00	2026-11-29 22:53:24	2026-11-29 22:53:24
1581	761	4	Salida de efectivo	0.00	550.00	2026-11-29 22:53:24	2026-11-29 22:53:24
1582	762	55	harina de maíz	92.25	0.00	2026-11-29 22:53:24	2026-11-29 22:53:24
1583	762	4	Pago de contado	0.00	92.25	2026-11-29 22:53:24	2026-11-29 22:53:24
1584	763	55	champú, jabón de baño y pasta dental	86.76	0.00	2026-11-29 22:53:24	2026-11-29 22:53:24
1585	763	4	Pago de contado	0.00	86.76	2026-11-29 22:53:24	2026-11-29 22:53:24
1586	764	32	Cancelación de saldo	130.89	0.00	2026-11-29 22:53:25	2026-11-29 22:53:25
1587	764	6	Pago al proveedor	0.00	130.89	2026-11-29 22:53:25	2026-11-29 22:53:25
1588	765	34	Abono a capital	257.16	0.00	2026-11-29 22:53:25	2026-11-29 22:53:25
1589	765	75	Intereses del mes (1 %)	2.57	0.00	2026-11-29 22:53:25	2026-11-29 22:53:25
1590	765	6	Débito en cuenta	0.00	259.73	2026-11-29 22:53:25	2026-11-29 22:53:25
1591	766	8	Libreta de fiados	36.88	0.00	2026-11-29 22:53:25	2026-11-29 22:53:25
1592	766	81	Venta al crédito	0.00	36.88	2026-11-29 22:53:25	2026-11-29 22:53:25
1593	767	55	Coca-Cola, Fanta y Agua Cristal	242.77	0.00	2026-11-29 22:53:25	2026-11-29 22:53:25
1594	767	4	Pago de contado	0.00	242.77	2026-11-29 22:53:25	2026-11-29 22:53:25
1595	768	55	tomate, cebolla, chile verde y plátano	55.00	0.00	2026-11-29 22:53:25	2026-11-29 22:53:25
1596	768	4	Pago de contado	0.00	55.00	2026-11-29 22:53:25	2026-11-29 22:53:25
1597	769	56	Flete en pick-up	6.00	0.00	2026-11-29 22:53:25	2026-11-29 22:53:25
1598	769	4	Pago de contado	0.00	6.00	2026-11-29 22:53:25	2026-11-29 22:53:25
1599	770	55	leche, queso, crema y yogur	189.75	0.00	2026-11-29 22:53:25	2026-11-29 22:53:25
1600	770	4	Pago de contado	0.00	189.75	2026-11-29 22:53:25	2026-11-29 22:53:25
1601	771	4	Reintegro	10.80	0.00	2026-11-29 22:53:25	2026-11-29 22:53:25
1602	771	83	Leche vencida	0.00	10.80	2026-11-29 22:53:25	2026-11-29 22:53:25
1603	772	55	arroz, frijol, sal, azúcar y aceite	394.18	0.00	2026-11-29 22:53:26	2026-11-29 22:53:26
1604	772	32	Compra al crédito	0.00	394.18	2026-11-29 22:53:26	2026-11-29 22:53:26
1605	773	55	huevos (cajillas de 30)	115.43	0.00	2026-11-29 22:53:26	2026-11-29 22:53:26
1606	773	4	Pago de contado	0.00	115.43	2026-11-29 22:53:26	2026-11-29 22:53:26
1607	774	4	Efectivo del corte	821.98	0.00	2026-11-29 22:53:26	2026-11-29 22:53:26
1608	774	81	Ventas de mercadería	0.00	821.98	2026-11-29 22:53:26	2026-11-29 22:53:26
1609	775	55	pan de caja y pastelitos	90.28	0.00	2026-11-29 22:53:26	2026-11-29 22:53:26
1610	775	4	Pago de contado	0.00	90.28	2026-11-29 22:53:26	2026-11-29 22:53:26
1611	776	55	boquitas y galletas	127.53	0.00	2026-11-29 22:53:26	2026-11-29 22:53:26
1612	776	4	Pago de contado	0.00	127.53	2026-11-29 22:53:26	2026-11-29 22:53:26
1613	777	55	Big Cola, Cifrut y Agua Cielo	58.80	0.00	2026-11-29 22:53:26	2026-11-29 22:53:26
1614	777	4	Pago de contado	0.00	58.80	2026-11-29 22:53:26	2026-11-29 22:53:26
1615	778	4	Efectivo del corte	614.18	0.00	2026-11-29 22:53:26	2026-11-29 22:53:26
1616	778	81	Ventas de mercadería	0.00	614.18	2026-11-29 22:53:26	2026-11-29 22:53:26
1617	779	6	Depósito con boleta	350.00	0.00	2026-11-29 22:53:26	2026-11-29 22:53:26
1618	779	4	Salida de efectivo	0.00	350.00	2026-11-29 22:53:26	2026-11-29 22:53:26
1619	780	55	boquitas	106.56	0.00	2026-11-29 22:53:26	2026-11-29 22:53:26
1620	780	4	Pago de contado	0.00	106.56	2026-11-29 22:53:26	2026-11-29 22:53:26
1621	781	70	Papelería y bolsas	10.70	0.00	2026-11-29 22:53:27	2026-11-29 22:53:27
1622	781	4	Pago de contado	0.00	10.70	2026-11-29 22:53:27	2026-11-29 22:53:27
1623	782	55	Coca-Cola, Fanta y Agua Cristal	227.56	0.00	2026-11-29 22:53:27	2026-11-29 22:53:27
1624	782	4	Pago de contado	0.00	227.56	2026-11-29 22:53:27	2026-11-29 22:53:27
1625	783	55	leche, queso, crema y yogur	200.22	0.00	2026-11-29 22:53:27	2026-11-29 22:53:27
1626	783	4	Pago de contado	0.00	200.22	2026-11-29 22:53:27	2026-11-29 22:53:27
1627	784	32	Cancelación de saldo	394.18	0.00	2026-11-29 22:53:27	2026-11-29 22:53:27
1628	784	6	Pago al proveedor	0.00	394.18	2026-11-29 22:53:27	2026-11-29 22:53:27
1629	785	8	Libreta de fiados	25.64	0.00	2026-11-29 22:53:27	2026-11-29 22:53:27
1630	785	81	Venta al crédito	0.00	25.64	2026-11-29 22:53:27	2026-11-29 22:53:27
1631	786	55	pan francés y pan dulce	71.19	0.00	2026-11-29 22:53:27	2026-11-29 22:53:27
1632	786	4	Pago de contado	0.00	71.19	2026-11-29 22:53:27	2026-11-29 22:53:27
1633	787	4	Efectivo del corte	822.56	0.00	2026-11-29 22:53:27	2026-11-29 22:53:27
1634	787	81	Ventas de mercadería	0.00	822.56	2026-11-29 22:53:27	2026-11-29 22:53:27
1635	788	55	pan de caja y pastelitos	89.29	0.00	2026-11-29 22:53:27	2026-11-29 22:53:27
1636	788	4	Pago de contado	0.00	89.29	2026-11-29 22:53:27	2026-11-29 22:53:27
1637	789	4	Abono del cliente	36.88	0.00	2026-11-29 22:53:28	2026-11-29 22:53:28
1638	789	8	Cancelación de fiado	0.00	36.88	2026-11-29 22:53:28	2026-11-29 22:53:28
1639	790	55	pan dulce y quesadillas	31.39	0.00	2026-11-29 22:53:28	2026-11-29 22:53:28
1640	790	4	Pago de contado	0.00	31.39	2026-11-29 22:53:28	2026-11-29 22:53:28
1641	791	55	dulces, galletas y confitería	36.68	0.00	2026-11-29 22:53:28	2026-11-29 22:53:28
1642	791	4	Pago de contado	0.00	36.68	2026-11-29 22:53:28	2026-11-29 22:53:28
1643	792	4	Efectivo del corte	617.40	0.00	2026-11-29 22:53:28	2026-11-29 22:53:28
1644	792	81	Ventas de mercadería	0.00	617.40	2026-11-29 22:53:28	2026-11-29 22:53:28
1645	793	6	Depósito con boleta	700.00	0.00	2026-11-29 22:53:28	2026-11-29 22:53:28
1646	793	4	Salida de efectivo	0.00	700.00	2026-11-29 22:53:28	2026-11-29 22:53:28
1647	794	55	Coca-Cola, Fanta y Agua Cristal	263.08	0.00	2026-11-29 22:53:28	2026-11-29 22:53:28
1648	794	4	Pago de contado	0.00	263.08	2026-11-29 22:53:28	2026-11-29 22:53:28
1649	795	4	Abonos de clientes	139.30	0.00	2026-11-29 22:53:28	2026-11-29 22:53:28
1650	795	8	Cancelación de fiados	0.00	139.30	2026-11-29 22:53:28	2026-11-29 22:53:28
1651	796	4	Comisión	19.11	0.00	2026-11-29 22:53:28	2026-11-29 22:53:28
1652	796	85	Comisión por recargas	0.00	19.11	2026-11-29 22:53:28	2026-11-29 22:53:28
1653	797	4	Efectivo del corte	362.95	0.00	2026-11-29 22:53:28	2026-11-29 22:53:28
1654	797	81	Ventas de mercadería	0.00	362.95	2026-11-29 22:53:28	2026-11-29 22:53:28
1655	798	76	Cargo del banco	2.50	0.00	2026-11-29 22:53:29	2026-11-29 22:53:29
1656	798	6	Débito en cuenta	0.00	2.50	2026-11-29 22:53:29	2026-11-29 22:53:29
1657	799	59	2 sueldos de $408.80	817.60	0.00	2026-11-29 22:53:29	2026-11-29 22:53:29
1658	799	36	ISSS laboral 3 %	0.00	24.52	2026-11-29 22:53:29	2026-11-29 22:53:29
1659	799	37	AFP laboral 7.25 %	0.00	59.28	2026-11-29 22:53:29	2026-11-29 22:53:29
1660	799	41	Sueldos netos por pagar	0.00	733.80	2026-11-29 22:53:29	2026-11-29 22:53:29
1661	800	65	Cuota patronal	132.86	0.00	2026-11-29 22:53:29	2026-11-29 22:53:29
1662	800	36	ISSS patronal 7.5 %	0.00	61.32	2026-11-29 22:53:29	2026-11-29 22:53:29
1663	800	37	AFP patronal 8.75 %	0.00	71.54	2026-11-29 22:53:29	2026-11-29 22:53:29
1664	801	41	Sueldos pagados	733.80	0.00	2026-11-29 22:53:29	2026-11-29 22:53:29
1665	801	6	Pago por transferencia	0.00	733.80	2026-11-29 22:53:29	2026-11-29 22:53:29
1666	802	36	ISSS laboral y patronal	85.84	0.00	2026-11-29 22:53:29	2026-11-29 22:53:29
1667	802	37	AFP laboral y patronal	130.82	0.00	2026-11-29 22:53:29	2026-11-29 22:53:29
1668	802	6	Pago en línea	0.00	216.66	2026-11-29 22:53:29	2026-11-29 22:53:29
1669	803	6	Depósito con boleta	399.39	0.00	2026-11-29 22:53:29	2026-11-29 22:53:29
1670	803	4	Salida de efectivo	0.00	399.39	2026-11-29 22:53:29	2026-11-29 22:53:29
1671	804	61	4 meses de $23.33	93.33	0.00	2026-11-29 22:53:29	2026-11-29 22:53:29
1672	804	26	Depreciación del periodo	0.00	93.33	2026-11-29 22:53:29	2026-11-29 22:53:29
1673	805	54	\N	3450.00	0.00	2026-11-29 22:53:29	2026-11-29 22:53:29
1674	805	11	\N	0.00	3450.00	2026-11-29 22:53:29	2026-11-29 22:53:29
1675	806	54	\N	19188.10	0.00	2026-11-29 22:53:30	2026-11-29 22:53:30
1676	806	55	\N	0.00	19188.10	2026-11-29 22:53:30	2026-11-29 22:53:30
1677	807	54	\N	48.00	0.00	2026-11-29 22:53:30	2026-11-29 22:53:30
1678	807	56	\N	0.00	48.00	2026-11-29 22:53:30	2026-11-29 22:53:30
1679	808	83	\N	20.00	0.00	2026-11-29 22:53:30	2026-11-29 22:53:30
1680	808	54	\N	0.00	20.00	2026-11-29 22:53:30	2026-11-29 22:53:30
1681	809	11	Conteo físico	3600.00	0.00	2026-11-29 22:53:30	2026-11-29 22:53:30
1682	809	54	\N	0.00	3600.00	2026-11-29 22:53:30	2026-11-29 22:53:30
\.


--
-- Data for Name: empresas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.empresas (id, nombre, nombre_comercial, nit, nrc, giro, clasificacion, tamano, direccion, telefono, tasa_iva, created_at, updated_at) FROM stdin;
1	Articulos de primera necesidad en el hogar	Tienda Lilian	01704281906755174512	245891-3	venta al por menor de productos necesarios del hogar	comercial	micro	4ta Etapa, Pol. D68, Senda Buganvilias, Casa 50, Ciudad Pacífica, San Miguel, El Salvador	7944-6660	13.00	2026-11-29 21:32:11	2026-11-29 21:32:11
\.


--
-- Data for Name: evidenciables; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.evidenciables (id, evidencia_id, evidenciable_type, evidenciable_id, campo, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: evidencias; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.evidencias (id, tipo, titulo, descripcion, fecha, fuente, cargo, archivo_ruta, archivo_nombre, archivo_mime, archivo_tamano, user_id, created_at, updated_at) FROM stdin;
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
1	1	1	2026-01-01	diario	Compra de Bebida	1	2026-11-29 22:23:34	2026-11-29 22:23:34
2	3	1	2026-08-01	apertura	Partida de apertura del periodo agosto - noviembre 2026	1	2026-11-29 22:34:52	2026-11-29 22:34:52
3	3	2	2026-08-01	diario	Creación del fondo de caja chica	1	2026-11-29 22:35:00	2026-11-29 22:35:00
4	3	3	2026-08-01	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:35:00	2026-11-29 22:35:00
5	3	4	2026-08-02	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:35:00	2026-11-29 22:35:00
6	3	5	2026-08-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:35:00	2026-11-29 22:35:00
7	3	6	2026-08-02	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:35:00	2026-11-29 22:35:00
8	3	7	2026-08-03	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:35:00	2026-11-29 22:35:00
9	3	8	2026-08-04	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:35:00	2026-11-29 22:35:00
10	3	9	2026-08-04	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:35:01	2026-11-29 22:35:01
11	3	10	2026-08-04	diario	Ventas al contado según corte de caja del 04/08/2026	1	2026-11-29 22:35:01	2026-11-29 22:35:01
12	3	11	2026-08-05	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:35:01	2026-11-29 22:35:01
13	3	12	2026-08-06	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:35:01	2026-11-29 22:35:01
14	3	13	2026-08-06	diario	Pago del recibo de energía eléctrica	1	2026-11-29 22:35:01	2026-11-29 22:35:01
15	3	14	2026-08-06	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:35:01	2026-11-29 22:35:01
16	3	15	2026-08-07	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:35:01	2026-11-29 22:35:01
17	3	16	2026-08-07	diario	Ventas al contado según corte de caja del 07/08/2026	1	2026-11-29 22:35:01	2026-11-29 22:35:01
18	3	17	2026-08-07	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:35:01	2026-11-29 22:35:01
19	3	18	2026-08-08	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:35:02	2026-11-29 22:35:02
20	3	19	2026-08-08	diario	Pago del recibo de agua (ANDA)	1	2026-11-29 22:35:02	2026-11-29 22:35:02
21	3	20	2026-08-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:35:02	2026-11-29 22:35:02
22	3	21	2026-08-09	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-29 22:35:02	2026-11-29 22:35:02
23	3	22	2026-08-09	diario	Compra de bolsas plásticas y artículos de limpieza con caja chica	1	2026-11-29 22:35:02	2026-11-29 22:35:02
24	3	23	2026-08-10	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:35:02	2026-11-29 22:35:02
25	3	24	2026-08-10	diario	Pago de servicio de teléfono e internet	1	2026-11-29 22:35:02	2026-11-29 22:35:02
26	3	25	2026-08-10	diario	Pago a DISALI de la compra al crédito del 04/08/2026	1	2026-11-29 22:35:02	2026-11-29 22:35:02
27	3	26	2026-08-11	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:35:03	2026-11-29 22:35:03
28	3	27	2026-08-11	diario	Ventas al contado según corte de caja del 11/08/2026	1	2026-11-29 22:35:03	2026-11-29 22:35:03
29	3	28	2026-08-12	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:35:03	2026-11-29 22:35:03
30	3	29	2026-08-12	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-29 22:35:03	2026-11-29 22:35:03
31	3	30	2026-08-13	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:35:03	2026-11-29 22:35:03
32	3	31	2026-08-13	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:35:03	2026-11-29 22:35:03
33	3	32	2026-08-14	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:35:03	2026-11-29 22:35:03
34	3	33	2026-08-14	diario	Ventas al contado según corte de caja del 14/08/2026	1	2026-11-29 22:35:03	2026-11-29 22:35:03
35	3	34	2026-08-14	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:35:03	2026-11-29 22:35:03
36	3	35	2026-08-15	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:35:04	2026-11-29 22:35:04
37	3	36	2026-08-15	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-29 22:35:04	2026-11-29 22:35:04
38	3	37	2026-08-15	diario	Pago a distribuidora de productos de limpieza de la compra al crédito del 09/08/2026	1	2026-11-29 22:35:04	2026-11-29 22:35:04
39	3	38	2026-08-15	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:35:04	2026-11-29 22:35:04
40	3	39	2026-08-16	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:35:04	2026-11-29 22:35:04
41	3	40	2026-08-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:35:04	2026-11-29 22:35:04
42	3	41	2026-08-16	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:35:04	2026-11-29 22:35:04
43	3	42	2026-08-17	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:35:04	2026-11-29 22:35:04
44	3	43	2026-08-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:35:05	2026-11-29 22:35:05
45	3	44	2026-08-18	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:35:05	2026-11-29 22:35:05
46	3	45	2026-08-18	diario	Ventas al contado según corte de caja del 18/08/2026	1	2026-11-29 22:35:05	2026-11-29 22:35:05
47	3	46	2026-08-19	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:35:05	2026-11-29 22:35:05
48	3	47	2026-08-20	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:35:05	2026-11-29 22:35:05
49	3	48	2026-08-21	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:35:05	2026-11-29 22:35:05
50	3	49	2026-08-21	diario	Ventas al contado según corte de caja del 21/08/2026	1	2026-11-29 22:35:05	2026-11-29 22:35:05
51	3	50	2026-08-21	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:35:05	2026-11-29 22:35:05
52	3	51	2026-08-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:35:05	2026-11-29 22:35:05
53	3	52	2026-08-22	diario	Compra de papel, lapiceros y bolsas con caja chica	1	2026-11-29 22:35:09	2026-11-29 22:35:09
54	3	53	2026-08-23	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:35:09	2026-11-29 22:35:09
55	3	54	2026-08-24	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:35:09	2026-11-29 22:35:09
56	3	55	2026-08-24	diario	Reposición del fondo de caja chica	1	2026-11-29 22:35:09	2026-11-29 22:35:09
57	3	56	2026-08-24	diario	Pago a DISALI de la compra al crédito del 18/08/2026	1	2026-11-29 22:35:09	2026-11-29 22:35:09
58	3	57	2026-08-24	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:35:09	2026-11-29 22:35:09
59	3	58	2026-08-25	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:35:09	2026-11-29 22:35:09
60	3	59	2026-08-25	diario	Ventas al contado según corte de caja del 25/08/2026	1	2026-11-29 22:35:09	2026-11-29 22:35:09
61	3	60	2026-08-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:35:10	2026-11-29 22:35:10
62	3	61	2026-08-26	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:35:10	2026-11-29 22:35:10
63	3	62	2026-08-27	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:35:10	2026-11-29 22:35:10
64	3	63	2026-08-28	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:35:10	2026-11-29 22:35:10
65	3	64	2026-08-28	diario	Ventas al contado según corte de caja del 28/08/2026	1	2026-11-29 22:35:10	2026-11-29 22:35:10
66	3	65	2026-08-28	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:35:10	2026-11-29 22:35:10
67	3	66	2026-08-30	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:35:10	2026-11-29 22:35:10
68	3	67	2026-08-31	diario	Ventas al contado según corte de caja del 31/08/2026	1	2026-11-29 22:35:10	2026-11-29 22:35:10
69	3	68	2026-08-31	diario	Comisión por venta de recargas telefónicas del mes	1	2026-11-29 22:35:10	2026-11-29 22:35:10
70	3	69	2026-08-31	diario	Comisión bancaria por manejo de cuenta	1	2026-11-29 22:35:11	2026-11-29 22:35:11
71	3	70	2026-08-31	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-29 22:35:11	2026-11-29 22:35:11
72	3	71	2026-08-31	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-29 22:35:11	2026-11-29 22:35:11
73	3	72	2026-08-31	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-29 22:35:11	2026-11-29 22:35:11
74	3	73	2026-09-01	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:35:11	2026-11-29 22:35:11
75	3	74	2026-09-02	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:35:11	2026-11-29 22:35:11
76	3	75	2026-09-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:35:11	2026-11-29 22:35:11
77	3	76	2026-09-02	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:35:11	2026-11-29 22:35:11
78	3	77	2026-09-03	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:35:12	2026-11-29 22:35:12
79	3	78	2026-09-04	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:35:12	2026-11-29 22:35:12
80	3	79	2026-09-04	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:35:12	2026-11-29 22:35:12
81	3	80	2026-09-04	diario	Ventas al contado según corte de caja del 04/09/2026	1	2026-11-29 22:35:12	2026-11-29 22:35:12
82	3	81	2026-09-05	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:35:12	2026-11-29 22:35:12
83	3	82	2026-09-06	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:35:12	2026-11-29 22:35:12
84	3	83	2026-09-06	diario	Pago del recibo de energía eléctrica	1	2026-11-29 22:35:12	2026-11-29 22:35:12
85	3	84	2026-09-06	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:35:12	2026-11-29 22:35:12
86	3	85	2026-09-07	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:35:12	2026-11-29 22:35:12
87	3	86	2026-09-07	diario	Ventas al contado según corte de caja del 07/09/2026	1	2026-11-29 22:35:13	2026-11-29 22:35:13
88	3	87	2026-09-07	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:35:13	2026-11-29 22:35:13
89	3	88	2026-09-08	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:35:13	2026-11-29 22:35:13
90	3	89	2026-09-08	diario	Pago del recibo de agua (ANDA)	1	2026-11-29 22:35:13	2026-11-29 22:35:13
91	3	90	2026-09-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:35:13	2026-11-29 22:35:13
92	3	91	2026-09-09	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-29 22:35:13	2026-11-29 22:35:13
93	3	92	2026-09-09	diario	Compra de bolsas plásticas y artículos de limpieza con caja chica	1	2026-11-29 22:35:13	2026-11-29 22:35:13
94	3	93	2026-09-10	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:35:13	2026-11-29 22:35:13
95	3	94	2026-09-10	diario	Pago de servicio de teléfono e internet	1	2026-11-29 22:35:14	2026-11-29 22:35:14
96	3	95	2026-09-10	diario	Pago de planilla única de ISSS y AFP del mes anterior	1	2026-11-29 22:35:14	2026-11-29 22:35:14
97	3	96	2026-09-10	diario	Pago a DISALI de la compra al crédito del 04/09/2026	1	2026-11-29 22:35:14	2026-11-29 22:35:14
98	3	97	2026-09-11	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:35:14	2026-11-29 22:35:14
99	3	98	2026-09-11	diario	Ventas al contado según corte de caja del 11/09/2026	1	2026-11-29 22:35:14	2026-11-29 22:35:14
100	3	99	2026-09-12	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:35:14	2026-11-29 22:35:14
101	3	100	2026-09-12	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-29 22:35:14	2026-11-29 22:35:14
102	3	101	2026-09-13	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:36:21	2026-11-29 22:36:21
103	3	102	2026-09-13	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:36:21	2026-11-29 22:36:21
104	3	103	2026-09-14	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:36:21	2026-11-29 22:36:21
105	3	104	2026-09-14	diario	Ventas al contado según corte de caja del 14/09/2026	1	2026-11-29 22:36:22	2026-11-29 22:36:22
106	3	105	2026-09-14	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:36:22	2026-11-29 22:36:22
107	3	106	2026-09-15	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:36:22	2026-11-29 22:36:22
108	3	107	2026-09-15	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-29 22:36:22	2026-11-29 22:36:22
109	3	108	2026-09-15	diario	Pago a distribuidora de productos de limpieza de la compra al crédito del 09/09/2026	1	2026-11-29 22:36:22	2026-11-29 22:36:22
110	3	109	2026-09-15	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:36:22	2026-11-29 22:36:22
331	1	38	2026-01-15	diario	Pago de cuota mensual del préstamo bancario	1	2026-11-29 22:48:06	2026-11-29 22:48:06
111	3	110	2026-09-16	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:36:22	2026-11-29 22:36:22
112	3	111	2026-09-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:36:22	2026-11-29 22:36:22
113	3	112	2026-09-16	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:36:22	2026-11-29 22:36:22
114	3	113	2026-09-17	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:36:23	2026-11-29 22:36:23
115	3	114	2026-09-17	diario	Devolución a Dos Pinos de producto vencido (reintegro en efectivo)	1	2026-11-29 22:36:23	2026-11-29 22:36:23
116	3	115	2026-09-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:36:23	2026-11-29 22:36:23
117	3	116	2026-09-18	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:36:23	2026-11-29 22:36:23
118	3	117	2026-09-18	diario	Ventas al contado según corte de caja del 18/09/2026	1	2026-11-29 22:36:23	2026-11-29 22:36:23
119	3	118	2026-09-19	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:36:23	2026-11-29 22:36:23
120	3	119	2026-09-20	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:36:23	2026-11-29 22:36:23
121	3	120	2026-09-21	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:36:23	2026-11-29 22:36:23
122	3	121	2026-09-21	diario	Ventas al contado según corte de caja del 21/09/2026	1	2026-11-29 22:36:24	2026-11-29 22:36:24
123	3	122	2026-09-21	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:36:24	2026-11-29 22:36:24
124	3	123	2026-09-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:36:24	2026-11-29 22:36:24
125	3	124	2026-09-22	diario	Compra de papel, lapiceros y bolsas con caja chica	1	2026-11-29 22:36:24	2026-11-29 22:36:24
126	3	125	2026-09-23	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:36:24	2026-11-29 22:36:24
127	3	126	2026-09-24	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:36:24	2026-11-29 22:36:24
128	3	127	2026-09-24	diario	Reposición del fondo de caja chica	1	2026-11-29 22:36:24	2026-11-29 22:36:24
129	3	128	2026-09-24	diario	Pago a DISALI de la compra al crédito del 18/09/2026	1	2026-11-29 22:36:24	2026-11-29 22:36:24
130	3	129	2026-09-24	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:36:25	2026-11-29 22:36:25
131	3	130	2026-09-25	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:36:25	2026-11-29 22:36:25
132	3	131	2026-09-25	diario	Ventas al contado según corte de caja del 25/09/2026	1	2026-11-29 22:36:25	2026-11-29 22:36:25
133	3	132	2026-09-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:36:25	2026-11-29 22:36:25
134	3	133	2026-09-26	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:36:25	2026-11-29 22:36:25
135	3	134	2026-09-27	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:36:25	2026-11-29 22:36:25
136	3	135	2026-09-28	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:36:25	2026-11-29 22:36:25
137	3	136	2026-09-28	diario	Ventas al contado según corte de caja del 28/09/2026	1	2026-11-29 22:36:25	2026-11-29 22:36:25
138	3	137	2026-09-28	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:36:26	2026-11-29 22:36:26
139	3	138	2026-09-30	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:36:26	2026-11-29 22:36:26
140	3	139	2026-09-30	diario	Ventas al contado según corte de caja del 30/09/2026	1	2026-11-29 22:36:26	2026-11-29 22:36:26
141	3	140	2026-09-30	diario	Comisión por venta de recargas telefónicas del mes	1	2026-11-29 22:36:26	2026-11-29 22:36:26
142	3	141	2026-09-30	diario	Comisión bancaria por manejo de cuenta	1	2026-11-29 22:36:26	2026-11-29 22:36:26
143	3	142	2026-09-30	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-29 22:36:26	2026-11-29 22:36:26
144	3	143	2026-09-30	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-29 22:36:26	2026-11-29 22:36:26
145	3	144	2026-09-30	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-29 22:36:26	2026-11-29 22:36:26
146	3	145	2026-10-01	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:36:26	2026-11-29 22:36:26
147	3	146	2026-10-02	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:36:27	2026-11-29 22:36:27
148	3	147	2026-10-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:36:27	2026-11-29 22:36:27
149	3	148	2026-10-02	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:36:27	2026-11-29 22:36:27
150	3	149	2026-10-03	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:36:27	2026-11-29 22:36:27
151	3	150	2026-10-04	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:36:27	2026-11-29 22:36:27
152	3	151	2026-10-04	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:36:27	2026-11-29 22:36:27
153	3	152	2026-10-04	diario	Ventas al contado según corte de caja del 04/10/2026	1	2026-11-29 22:36:27	2026-11-29 22:36:27
154	3	153	2026-10-05	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:36:27	2026-11-29 22:36:27
155	3	154	2026-10-06	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:36:28	2026-11-29 22:36:28
156	3	155	2026-10-06	diario	Pago del recibo de energía eléctrica	1	2026-11-29 22:36:28	2026-11-29 22:36:28
157	3	156	2026-10-06	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:36:28	2026-11-29 22:36:28
158	3	157	2026-10-07	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:36:28	2026-11-29 22:36:28
159	3	158	2026-10-07	diario	Ventas al contado según corte de caja del 07/10/2026	1	2026-11-29 22:36:28	2026-11-29 22:36:28
160	3	159	2026-10-07	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:36:28	2026-11-29 22:36:28
161	3	160	2026-10-08	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:36:28	2026-11-29 22:36:28
162	3	161	2026-10-08	diario	Pago del recibo de agua (ANDA)	1	2026-11-29 22:36:28	2026-11-29 22:36:28
163	3	162	2026-10-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:36:28	2026-11-29 22:36:28
164	3	163	2026-10-09	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-29 22:36:29	2026-11-29 22:36:29
165	3	164	2026-10-09	diario	Compra de bolsas plásticas y artículos de limpieza con caja chica	1	2026-11-29 22:36:29	2026-11-29 22:36:29
166	3	165	2026-10-10	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:36:29	2026-11-29 22:36:29
167	3	166	2026-10-10	diario	Pago de servicio de teléfono e internet	1	2026-11-29 22:36:29	2026-11-29 22:36:29
168	3	167	2026-10-10	diario	Pago de planilla única de ISSS y AFP del mes anterior	1	2026-11-29 22:36:29	2026-11-29 22:36:29
169	3	168	2026-10-10	diario	Pago a DISALI de la compra al crédito del 04/10/2026	1	2026-11-29 22:36:29	2026-11-29 22:36:29
170	3	169	2026-10-11	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:36:29	2026-11-29 22:36:29
171	3	170	2026-10-11	diario	Ventas al contado según corte de caja del 11/10/2026	1	2026-11-29 22:36:29	2026-11-29 22:36:29
172	3	171	2026-10-12	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:36:30	2026-11-29 22:36:30
173	3	172	2026-10-12	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-29 22:36:30	2026-11-29 22:36:30
174	3	173	2026-10-13	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:36:30	2026-11-29 22:36:30
175	3	174	2026-10-13	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:36:30	2026-11-29 22:36:30
176	3	175	2026-10-14	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:36:30	2026-11-29 22:36:30
177	3	176	2026-10-14	diario	Ventas al contado según corte de caja del 14/10/2026	1	2026-11-29 22:36:30	2026-11-29 22:36:30
178	3	177	2026-10-14	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:36:30	2026-11-29 22:36:30
179	3	178	2026-10-15	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:36:30	2026-11-29 22:36:30
180	3	179	2026-10-15	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-29 22:36:30	2026-11-29 22:36:30
181	3	180	2026-10-15	diario	Pago a distribuidora de productos de limpieza de la compra al crédito del 09/10/2026	1	2026-11-29 22:36:31	2026-11-29 22:36:31
182	3	181	2026-10-15	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:36:31	2026-11-29 22:36:31
183	3	182	2026-10-16	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:36:31	2026-11-29 22:36:31
184	3	183	2026-10-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:36:31	2026-11-29 22:36:31
185	3	184	2026-10-16	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:36:31	2026-11-29 22:36:31
186	3	185	2026-10-17	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:36:31	2026-11-29 22:36:31
187	3	186	2026-10-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:36:31	2026-11-29 22:36:31
188	3	187	2026-10-18	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:36:31	2026-11-29 22:36:31
189	3	188	2026-10-18	diario	Ventas al contado según corte de caja del 18/10/2026	1	2026-11-29 22:36:31	2026-11-29 22:36:31
190	3	189	2026-10-19	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:36:32	2026-11-29 22:36:32
191	3	190	2026-10-20	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:36:32	2026-11-29 22:36:32
192	3	191	2026-10-21	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:36:32	2026-11-29 22:36:32
193	3	192	2026-10-21	diario	Ventas al contado según corte de caja del 21/10/2026	1	2026-11-29 22:36:32	2026-11-29 22:36:32
194	3	193	2026-10-21	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:36:32	2026-11-29 22:36:32
195	3	194	2026-10-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:36:32	2026-11-29 22:36:32
196	3	195	2026-10-22	diario	Compra de papel, lapiceros y bolsas con caja chica	1	2026-11-29 22:36:32	2026-11-29 22:36:32
197	3	196	2026-10-23	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:36:32	2026-11-29 22:36:32
198	3	197	2026-10-24	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:36:33	2026-11-29 22:36:33
199	3	198	2026-10-24	diario	Reposición del fondo de caja chica	1	2026-11-29 22:36:33	2026-11-29 22:36:33
200	3	199	2026-10-24	diario	Pago a DISALI de la compra al crédito del 18/10/2026	1	2026-11-29 22:36:33	2026-11-29 22:36:33
201	3	200	2026-10-24	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:36:33	2026-11-29 22:36:33
202	3	201	2026-10-25	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:37:35	2026-11-29 22:37:35
203	3	202	2026-10-25	diario	Ventas al contado según corte de caja del 25/10/2026	1	2026-11-29 22:37:35	2026-11-29 22:37:35
204	3	203	2026-10-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:37:35	2026-11-29 22:37:35
205	3	204	2026-10-26	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:37:35	2026-11-29 22:37:35
206	3	205	2026-10-27	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:37:36	2026-11-29 22:37:36
207	3	206	2026-10-28	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:37:36	2026-11-29 22:37:36
208	3	207	2026-10-28	diario	Ventas al contado según corte de caja del 28/10/2026	1	2026-11-29 22:37:36	2026-11-29 22:37:36
209	3	208	2026-10-28	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:37:36	2026-11-29 22:37:36
210	3	209	2026-10-30	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:37:36	2026-11-29 22:37:36
211	3	210	2026-10-31	diario	Ventas al contado según corte de caja del 31/10/2026	1	2026-11-29 22:37:36	2026-11-29 22:37:36
212	3	211	2026-10-31	diario	Comisión por venta de recargas telefónicas del mes	1	2026-11-29 22:37:36	2026-11-29 22:37:36
213	3	212	2026-10-31	diario	Comisión bancaria por manejo de cuenta	1	2026-11-29 22:37:36	2026-11-29 22:37:36
214	3	213	2026-10-31	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-29 22:37:36	2026-11-29 22:37:36
215	3	214	2026-10-31	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-29 22:37:37	2026-11-29 22:37:37
216	3	215	2026-10-31	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-29 22:37:37	2026-11-29 22:37:37
217	3	216	2026-11-01	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:37:37	2026-11-29 22:37:37
218	3	217	2026-11-02	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:37:37	2026-11-29 22:37:37
219	3	218	2026-11-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:37:37	2026-11-29 22:37:37
220	3	219	2026-11-02	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:37:37	2026-11-29 22:37:37
221	3	220	2026-11-03	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:37:37	2026-11-29 22:37:37
222	3	221	2026-11-04	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:37:37	2026-11-29 22:37:37
223	3	222	2026-11-04	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:37:38	2026-11-29 22:37:38
224	3	223	2026-11-04	diario	Ventas al contado según corte de caja del 04/11/2026	1	2026-11-29 22:37:38	2026-11-29 22:37:38
225	3	224	2026-11-05	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:37:38	2026-11-29 22:37:38
226	3	225	2026-11-06	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:37:38	2026-11-29 22:37:38
227	3	226	2026-11-06	diario	Pago del recibo de energía eléctrica	1	2026-11-29 22:37:38	2026-11-29 22:37:38
228	3	227	2026-11-06	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:37:38	2026-11-29 22:37:38
229	3	228	2026-11-07	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:37:38	2026-11-29 22:37:38
230	3	229	2026-11-07	diario	Ventas al contado según corte de caja del 07/11/2026	1	2026-11-29 22:37:38	2026-11-29 22:37:38
231	3	230	2026-11-07	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:37:38	2026-11-29 22:37:38
232	3	231	2026-11-08	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:37:39	2026-11-29 22:37:39
233	3	232	2026-11-08	diario	Pago del recibo de agua (ANDA)	1	2026-11-29 22:37:39	2026-11-29 22:37:39
234	3	233	2026-11-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:37:39	2026-11-29 22:37:39
235	3	234	2026-11-09	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-29 22:37:39	2026-11-29 22:37:39
236	3	235	2026-11-09	diario	Compra de bolsas plásticas y artículos de limpieza con caja chica	1	2026-11-29 22:37:39	2026-11-29 22:37:39
237	3	236	2026-11-10	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:37:39	2026-11-29 22:37:39
238	3	237	2026-11-10	diario	Pago de servicio de teléfono e internet	1	2026-11-29 22:37:39	2026-11-29 22:37:39
239	3	238	2026-11-10	diario	Pago de planilla única de ISSS y AFP del mes anterior	1	2026-11-29 22:37:39	2026-11-29 22:37:39
240	3	239	2026-11-10	diario	Pago a DISALI de la compra al crédito del 04/11/2026	1	2026-11-29 22:37:40	2026-11-29 22:37:40
241	3	240	2026-11-11	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:37:40	2026-11-29 22:37:40
242	3	241	2026-11-11	diario	Ventas al contado según corte de caja del 11/11/2026	1	2026-11-29 22:37:40	2026-11-29 22:37:40
243	3	242	2026-11-12	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:37:40	2026-11-29 22:37:40
244	3	243	2026-11-12	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-29 22:37:40	2026-11-29 22:37:40
245	3	244	2026-11-13	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:37:40	2026-11-29 22:37:40
246	3	245	2026-11-13	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:37:40	2026-11-29 22:37:40
247	3	246	2026-11-14	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:37:40	2026-11-29 22:37:40
248	3	247	2026-11-14	diario	Ventas al contado según corte de caja del 14/11/2026	1	2026-11-29 22:37:40	2026-11-29 22:37:40
249	3	248	2026-11-14	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:37:41	2026-11-29 22:37:41
250	3	249	2026-11-15	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:37:41	2026-11-29 22:37:41
251	3	250	2026-11-15	diario	Pago a distribuidora de productos de limpieza de la compra al crédito del 09/11/2026	1	2026-11-29 22:37:41	2026-11-29 22:37:41
252	3	251	2026-11-15	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:37:41	2026-11-29 22:37:41
253	3	252	2026-11-16	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:37:41	2026-11-29 22:37:41
254	3	253	2026-11-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:37:41	2026-11-29 22:37:41
255	3	254	2026-11-16	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:37:41	2026-11-29 22:37:41
256	3	255	2026-11-17	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:37:41	2026-11-29 22:37:41
257	3	256	2026-11-17	diario	Devolución a Pan Bimbo de pan vencido (reintegro en efectivo)	1	2026-11-29 22:37:42	2026-11-29 22:37:42
258	3	257	2026-11-18	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:37:42	2026-11-29 22:37:42
259	3	258	2026-11-18	diario	Compra de mercadería a DISALI: frijol, sal, leche, popcorn y papel higiénico	1	2026-11-29 22:37:42	2026-11-29 22:37:42
260	3	259	2026-11-18	diario	Ventas al contado según corte de caja del 18/11/2026	1	2026-11-29 22:37:42	2026-11-29 22:37:42
261	3	260	2026-11-19	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:37:42	2026-11-29 22:37:42
262	3	261	2026-11-19	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola 625 ml y 360 ml	1	2026-11-29 22:37:42	2026-11-29 22:37:42
263	3	262	2026-11-20	diario	Compra de mercadería a Pan Sinaí: pan dulce y galletas (pre-pedido N.º 18297)	1	2026-11-29 22:37:42	2026-11-29 22:37:42
264	3	263	2026-11-21	diario	Ventas al contado según corte de caja del 21/11/2026	1	2026-11-29 22:37:42	2026-11-29 22:37:42
265	3	264	2026-11-21	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:37:43	2026-11-29 22:37:43
266	3	265	2026-11-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:37:43	2026-11-29 22:37:43
267	3	266	2026-11-22	diario	Compra de papel, lapiceros y bolsas con caja chica	1	2026-11-29 22:37:43	2026-11-29 22:37:43
268	3	267	2026-11-23	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:37:43	2026-11-29 22:37:43
269	3	268	2026-11-23	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas	1	2026-11-29 22:37:43	2026-11-29 22:37:43
270	3	269	2026-11-23	diario	Compra de mercadería a PDC Comercial El Salvador: dulces y galletas	1	2026-11-29 22:37:43	2026-11-29 22:37:43
271	3	270	2026-11-24	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:37:43	2026-11-29 22:37:43
272	3	271	2026-11-24	diario	Compra de mercadería a C. Imberton: champú Pantene Keratina (pedido N.º 2746493)	1	2026-11-29 22:37:43	2026-11-29 22:37:43
273	3	272	2026-11-24	diario	Reposición del fondo de caja chica	1	2026-11-29 22:37:43	2026-11-29 22:37:43
274	3	273	2026-11-24	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:37:44	2026-11-29 22:37:44
387	1	94	2026-02-10	diario	Pago de servicio de teléfono e internet	1	2026-11-29 22:48:12	2026-11-29 22:48:12
275	3	274	2026-11-25	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:37:44	2026-11-29 22:37:44
276	3	275	2026-11-25	diario	Ventas al contado según corte de caja del 25/11/2026	1	2026-11-29 22:37:44	2026-11-29 22:37:44
277	3	276	2026-11-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:37:44	2026-11-29 22:37:44
278	3	277	2026-11-26	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:37:44	2026-11-29 22:37:44
279	3	278	2026-11-28	diario	Ventas al contado según corte de caja del 28/11/2026	1	2026-11-29 22:37:44	2026-11-29 22:37:44
280	3	279	2026-11-28	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:37:44	2026-11-29 22:37:44
281	3	280	2026-11-30	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:37:44	2026-11-29 22:37:44
282	3	281	2026-11-30	diario	Ventas al contado según corte de caja del 30/11/2026	1	2026-11-29 22:37:45	2026-11-29 22:37:45
283	3	282	2026-11-30	diario	Comisión por venta de recargas telefónicas del mes	1	2026-11-29 22:37:45	2026-11-29 22:37:45
284	3	283	2026-11-30	diario	Comisión bancaria por manejo de cuenta	1	2026-11-29 22:37:45	2026-11-29 22:37:45
285	3	284	2026-11-30	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-29 22:37:45	2026-11-29 22:37:45
286	3	285	2026-11-30	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-29 22:37:45	2026-11-29 22:37:45
287	3	286	2026-11-30	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-29 22:37:45	2026-11-29 22:37:45
288	3	287	2026-11-30	ajuste	Depreciación de mobiliario y equipo de agosto a noviembre (línea recta, 10 años)	1	2026-11-29 22:37:45	2026-11-29 22:37:45
289	3	288	2026-11-30	ajuste	Energía eléctrica de noviembre pendiente de pago	1	2026-11-29 22:37:45	2026-11-29 22:37:45
290	3	289	2026-11-30	ajuste	Costo de venta: traslado del inventario inicial	1	2026-11-29 22:37:45	2026-11-29 22:37:45
291	3	290	2026-11-30	ajuste	Costo de venta: traslado de las compras del periodo	1	2026-11-29 22:37:46	2026-11-29 22:37:46
292	3	291	2026-11-30	ajuste	Costo de venta: traslado de los gastos sobre compras	1	2026-11-29 22:37:46	2026-11-29 22:37:46
293	3	292	2026-11-30	ajuste	Costo de venta: traslado de las rebajas y devoluciones sobre compras	1	2026-11-29 22:37:46	2026-11-29 22:37:46
294	3	293	2026-11-30	ajuste	Inventario final de mercadería según conteo del 30/11/2026	1	2026-11-29 22:37:46	2026-11-29 22:37:46
295	1	2	2026-01-01	apertura	Partida de apertura del periodo enero - marzo 2026	1	2026-11-29 22:48:01	2026-11-29 22:48:01
296	1	3	2026-01-01	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:48:01	2026-11-29 22:48:01
297	1	4	2026-01-02	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:48:01	2026-11-29 22:48:01
298	1	5	2026-01-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:48:02	2026-11-29 22:48:02
299	1	6	2026-01-02	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:48:02	2026-11-29 22:48:02
300	1	7	2026-01-03	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:48:02	2026-11-29 22:48:02
301	1	8	2026-01-04	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:48:02	2026-11-29 22:48:02
302	1	9	2026-01-04	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:48:02	2026-11-29 22:48:02
303	1	10	2026-01-04	diario	Ventas al contado según corte de caja del 04/01/2026	1	2026-11-29 22:48:03	2026-11-29 22:48:03
304	1	11	2026-01-05	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:48:03	2026-11-29 22:48:03
305	1	12	2026-01-06	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:48:03	2026-11-29 22:48:03
306	1	13	2026-01-06	diario	Pago del recibo de energía eléctrica	1	2026-11-29 22:48:03	2026-11-29 22:48:03
307	1	14	2026-01-06	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:48:03	2026-11-29 22:48:03
308	1	15	2026-01-07	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:48:03	2026-11-29 22:48:03
309	1	16	2026-01-07	diario	Ventas al contado según corte de caja del 07/01/2026	1	2026-11-29 22:48:03	2026-11-29 22:48:03
310	1	17	2026-01-07	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:48:03	2026-11-29 22:48:03
311	1	18	2026-01-08	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:48:04	2026-11-29 22:48:04
312	1	19	2026-01-08	diario	Pago del recibo de agua (ANDA)	1	2026-11-29 22:48:04	2026-11-29 22:48:04
313	1	20	2026-01-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:48:04	2026-11-29 22:48:04
314	1	21	2026-01-09	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-29 22:48:04	2026-11-29 22:48:04
315	1	22	2026-01-09	diario	Compra de bolsas plásticas y artículos de limpieza	1	2026-11-29 22:48:04	2026-11-29 22:48:04
316	1	23	2026-01-10	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:48:04	2026-11-29 22:48:04
317	1	24	2026-01-10	diario	Pago de servicio de teléfono e internet	1	2026-11-29 22:48:04	2026-11-29 22:48:04
318	1	25	2026-01-10	diario	Pago a DISALI de la compra al crédito del 04/01/2026	1	2026-11-29 22:48:04	2026-11-29 22:48:04
319	1	26	2026-01-11	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:48:04	2026-11-29 22:48:04
320	1	27	2026-01-11	diario	Ventas al contado según corte de caja del 11/01/2026	1	2026-11-29 22:48:05	2026-11-29 22:48:05
321	1	28	2026-01-12	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:48:05	2026-11-29 22:48:05
322	1	29	2026-01-12	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-29 22:48:05	2026-11-29 22:48:05
323	1	30	2026-01-13	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:48:05	2026-11-29 22:48:05
324	1	31	2026-01-13	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:48:05	2026-11-29 22:48:05
325	1	32	2026-01-14	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:48:05	2026-11-29 22:48:05
326	1	33	2026-01-14	diario	Ventas al contado según corte de caja del 14/01/2026	1	2026-11-29 22:48:05	2026-11-29 22:48:05
327	1	34	2026-01-14	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:48:05	2026-11-29 22:48:05
328	1	35	2026-01-15	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:48:06	2026-11-29 22:48:06
329	1	36	2026-01-15	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-29 22:48:06	2026-11-29 22:48:06
330	1	37	2026-01-15	diario	Pago a distribuidora de productos de limpieza de la compra al crédito del 09/01/2026	1	2026-11-29 22:48:06	2026-11-29 22:48:06
332	1	39	2026-01-15	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:48:06	2026-11-29 22:48:06
333	1	40	2026-01-16	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:48:06	2026-11-29 22:48:06
334	1	41	2026-01-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:48:06	2026-11-29 22:48:06
335	1	42	2026-01-16	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:48:06	2026-11-29 22:48:06
336	1	43	2026-01-17	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:48:06	2026-11-29 22:48:06
337	1	44	2026-01-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:48:07	2026-11-29 22:48:07
338	1	45	2026-01-18	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:48:07	2026-11-29 22:48:07
339	1	46	2026-01-18	diario	Ventas al contado según corte de caja del 18/01/2026	1	2026-11-29 22:48:07	2026-11-29 22:48:07
340	1	47	2026-01-19	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:48:07	2026-11-29 22:48:07
341	1	48	2026-01-20	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:48:07	2026-11-29 22:48:07
342	1	49	2026-01-21	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:48:07	2026-11-29 22:48:07
343	1	50	2026-01-21	diario	Ventas al contado según corte de caja del 21/01/2026	1	2026-11-29 22:48:07	2026-11-29 22:48:07
344	1	51	2026-01-21	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:48:07	2026-11-29 22:48:07
345	1	52	2026-01-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:48:08	2026-11-29 22:48:08
346	1	53	2026-01-22	diario	Compra de papel, lapiceros y bolsas	1	2026-11-29 22:48:08	2026-11-29 22:48:08
347	1	54	2026-01-23	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:48:08	2026-11-29 22:48:08
348	1	55	2026-01-24	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:48:08	2026-11-29 22:48:08
349	1	56	2026-01-24	diario	Pago a DISALI de la compra al crédito del 18/01/2026	1	2026-11-29 22:48:08	2026-11-29 22:48:08
350	1	57	2026-01-24	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:48:08	2026-11-29 22:48:08
351	1	58	2026-01-25	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:48:08	2026-11-29 22:48:08
352	1	59	2026-01-25	diario	Ventas al contado según corte de caja del 25/01/2026	1	2026-11-29 22:48:08	2026-11-29 22:48:08
353	1	60	2026-01-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:48:09	2026-11-29 22:48:09
354	1	61	2026-01-26	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:48:09	2026-11-29 22:48:09
355	1	62	2026-01-27	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:48:09	2026-11-29 22:48:09
356	1	63	2026-01-28	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:48:09	2026-11-29 22:48:09
357	1	64	2026-01-28	diario	Ventas al contado según corte de caja del 28/01/2026	1	2026-11-29 22:48:09	2026-11-29 22:48:09
358	1	65	2026-01-28	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:48:09	2026-11-29 22:48:09
359	1	66	2026-01-30	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:48:09	2026-11-29 22:48:09
360	1	67	2026-01-31	diario	Comisión por venta de recargas telefónicas del mes	1	2026-11-29 22:48:09	2026-11-29 22:48:09
361	1	68	2026-01-31	diario	Ventas al contado según corte de caja del 31/01/2026	1	2026-11-29 22:48:10	2026-11-29 22:48:10
362	1	69	2026-01-31	diario	Comisión bancaria por manejo de cuenta	1	2026-11-29 22:48:10	2026-11-29 22:48:10
363	1	70	2026-01-31	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-29 22:48:10	2026-11-29 22:48:10
364	1	71	2026-01-31	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-29 22:48:10	2026-11-29 22:48:10
365	1	72	2026-01-31	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-29 22:48:10	2026-11-29 22:48:10
366	1	73	2026-02-01	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:48:10	2026-11-29 22:48:10
367	1	74	2026-02-02	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:48:10	2026-11-29 22:48:10
368	1	75	2026-02-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:48:10	2026-11-29 22:48:10
369	1	76	2026-02-02	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:48:10	2026-11-29 22:48:10
370	1	77	2026-02-03	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:48:11	2026-11-29 22:48:11
371	1	78	2026-02-04	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:48:11	2026-11-29 22:48:11
372	1	79	2026-02-04	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:48:11	2026-11-29 22:48:11
373	1	80	2026-02-04	diario	Ventas al contado según corte de caja del 04/02/2026	1	2026-11-29 22:48:11	2026-11-29 22:48:11
374	1	81	2026-02-05	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:48:11	2026-11-29 22:48:11
375	1	82	2026-02-06	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:48:11	2026-11-29 22:48:11
376	1	83	2026-02-06	diario	Pago del recibo de energía eléctrica	1	2026-11-29 22:48:11	2026-11-29 22:48:11
377	1	84	2026-02-06	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:48:11	2026-11-29 22:48:11
378	1	85	2026-02-07	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:48:11	2026-11-29 22:48:11
379	1	86	2026-02-07	diario	Ventas al contado según corte de caja del 07/02/2026	1	2026-11-29 22:48:12	2026-11-29 22:48:12
380	1	87	2026-02-07	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:48:12	2026-11-29 22:48:12
381	1	88	2026-02-08	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:48:12	2026-11-29 22:48:12
382	1	89	2026-02-08	diario	Pago del recibo de agua (ANDA)	1	2026-11-29 22:48:12	2026-11-29 22:48:12
383	1	90	2026-02-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:48:12	2026-11-29 22:48:12
384	1	91	2026-02-09	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-29 22:48:12	2026-11-29 22:48:12
385	1	92	2026-02-09	diario	Compra de bolsas plásticas y artículos de limpieza	1	2026-11-29 22:48:12	2026-11-29 22:48:12
386	1	93	2026-02-10	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:48:12	2026-11-29 22:48:12
388	1	95	2026-02-10	diario	Pago de planilla única de ISSS y AFP del mes anterior	1	2026-11-29 22:48:13	2026-11-29 22:48:13
389	1	96	2026-02-10	diario	Pago a DISALI de la compra al crédito del 04/02/2026	1	2026-11-29 22:48:13	2026-11-29 22:48:13
390	1	97	2026-02-11	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:48:13	2026-11-29 22:48:13
391	1	98	2026-02-11	diario	Ventas al contado según corte de caja del 11/02/2026	1	2026-11-29 22:48:13	2026-11-29 22:48:13
392	1	99	2026-02-12	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:48:13	2026-11-29 22:48:13
393	1	100	2026-02-12	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-29 22:48:13	2026-11-29 22:48:13
394	1	101	2026-02-13	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:48:13	2026-11-29 22:48:13
395	1	102	2026-02-13	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:48:13	2026-11-29 22:48:13
396	1	103	2026-02-14	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:48:14	2026-11-29 22:48:14
397	1	104	2026-02-14	diario	Ventas al contado según corte de caja del 14/02/2026	1	2026-11-29 22:48:14	2026-11-29 22:48:14
398	1	105	2026-02-14	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:48:14	2026-11-29 22:48:14
399	1	106	2026-02-15	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:48:14	2026-11-29 22:48:14
400	1	107	2026-02-15	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-29 22:48:14	2026-11-29 22:48:14
401	1	108	2026-02-15	diario	Pago a distribuidora de productos de limpieza de la compra al crédito del 09/02/2026	1	2026-11-29 22:48:14	2026-11-29 22:48:14
402	1	109	2026-02-15	diario	Pago de cuota mensual del préstamo bancario	1	2026-11-29 22:48:14	2026-11-29 22:48:14
403	1	110	2026-02-15	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:48:14	2026-11-29 22:48:14
404	1	111	2026-02-16	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:48:14	2026-11-29 22:48:14
405	1	112	2026-02-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:49:24	2026-11-29 22:49:24
406	1	113	2026-02-16	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:49:24	2026-11-29 22:49:24
407	1	114	2026-02-17	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:49:24	2026-11-29 22:49:24
408	1	115	2026-02-17	diario	Devolución a Dos Pinos de producto vencido (reintegro en efectivo)	1	2026-11-29 22:49:24	2026-11-29 22:49:24
409	1	116	2026-02-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:49:24	2026-11-29 22:49:24
410	1	117	2026-02-18	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:49:24	2026-11-29 22:49:24
411	1	118	2026-02-18	diario	Ventas al contado según corte de caja del 18/02/2026	1	2026-11-29 22:49:24	2026-11-29 22:49:24
412	1	119	2026-02-19	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:49:24	2026-11-29 22:49:24
413	1	120	2026-02-20	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:49:25	2026-11-29 22:49:25
414	1	121	2026-02-21	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:49:25	2026-11-29 22:49:25
415	1	122	2026-02-21	diario	Ventas al contado según corte de caja del 21/02/2026	1	2026-11-29 22:49:25	2026-11-29 22:49:25
416	1	123	2026-02-21	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:49:25	2026-11-29 22:49:25
417	1	124	2026-02-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:49:25	2026-11-29 22:49:25
418	1	125	2026-02-22	diario	Compra de papel, lapiceros y bolsas	1	2026-11-29 22:49:25	2026-11-29 22:49:25
419	1	126	2026-02-23	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:49:25	2026-11-29 22:49:25
420	1	127	2026-02-24	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:49:25	2026-11-29 22:49:25
421	1	128	2026-02-24	diario	Pago a DISALI de la compra al crédito del 18/02/2026	1	2026-11-29 22:49:25	2026-11-29 22:49:25
422	1	129	2026-02-24	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:49:26	2026-11-29 22:49:26
423	1	130	2026-02-25	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:49:26	2026-11-29 22:49:26
424	1	131	2026-02-25	diario	Ventas al contado según corte de caja del 25/02/2026	1	2026-11-29 22:49:26	2026-11-29 22:49:26
425	1	132	2026-02-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:49:26	2026-11-29 22:49:26
426	1	133	2026-02-26	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:49:26	2026-11-29 22:49:26
427	1	134	2026-02-27	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:49:26	2026-11-29 22:49:26
428	1	135	2026-02-28	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:49:26	2026-11-29 22:49:26
429	1	136	2026-02-28	diario	Comisión por venta de recargas telefónicas del mes	1	2026-11-29 22:49:26	2026-11-29 22:49:26
430	1	137	2026-02-28	diario	Ventas al contado según corte de caja del 28/02/2026	1	2026-11-29 22:49:27	2026-11-29 22:49:27
431	1	138	2026-02-28	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:49:27	2026-11-29 22:49:27
432	1	139	2026-02-28	diario	Comisión bancaria por manejo de cuenta	1	2026-11-29 22:49:27	2026-11-29 22:49:27
433	1	140	2026-02-28	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-29 22:49:27	2026-11-29 22:49:27
434	1	141	2026-02-28	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-29 22:49:27	2026-11-29 22:49:27
435	1	142	2026-02-28	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-29 22:49:27	2026-11-29 22:49:27
436	1	143	2026-03-01	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:49:27	2026-11-29 22:49:27
437	1	144	2026-03-02	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:49:27	2026-11-29 22:49:27
438	1	145	2026-03-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:49:27	2026-11-29 22:49:27
439	1	146	2026-03-02	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:49:28	2026-11-29 22:49:28
440	1	147	2026-03-03	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:49:28	2026-11-29 22:49:28
441	1	148	2026-03-04	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:49:28	2026-11-29 22:49:28
442	1	149	2026-03-04	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:49:28	2026-11-29 22:49:28
443	1	150	2026-03-04	diario	Ventas al contado según corte de caja del 04/03/2026	1	2026-11-29 22:49:28	2026-11-29 22:49:28
444	1	151	2026-03-05	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:49:28	2026-11-29 22:49:28
445	1	152	2026-03-06	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:49:28	2026-11-29 22:49:28
446	1	153	2026-03-06	diario	Pago del recibo de energía eléctrica	1	2026-11-29 22:49:28	2026-11-29 22:49:28
447	1	154	2026-03-06	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:49:29	2026-11-29 22:49:29
448	1	155	2026-03-07	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:49:29	2026-11-29 22:49:29
449	1	156	2026-03-07	diario	Ventas al contado según corte de caja del 07/03/2026	1	2026-11-29 22:49:29	2026-11-29 22:49:29
450	1	157	2026-03-07	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:49:29	2026-11-29 22:49:29
451	1	158	2026-03-08	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:49:29	2026-11-29 22:49:29
452	1	159	2026-03-08	diario	Pago del recibo de agua (ANDA)	1	2026-11-29 22:49:29	2026-11-29 22:49:29
453	1	160	2026-03-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:49:29	2026-11-29 22:49:29
454	1	161	2026-03-09	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-29 22:49:29	2026-11-29 22:49:29
455	1	162	2026-03-09	diario	Compra de bolsas plásticas y artículos de limpieza	1	2026-11-29 22:49:29	2026-11-29 22:49:29
456	1	163	2026-03-10	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:49:30	2026-11-29 22:49:30
457	1	164	2026-03-10	diario	Pago de servicio de teléfono e internet	1	2026-11-29 22:49:30	2026-11-29 22:49:30
458	1	165	2026-03-10	diario	Pago de planilla única de ISSS y AFP del mes anterior	1	2026-11-29 22:49:30	2026-11-29 22:49:30
459	1	166	2026-03-10	diario	Pago a DISALI de la compra al crédito del 04/03/2026	1	2026-11-29 22:49:30	2026-11-29 22:49:30
460	1	167	2026-03-11	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:49:30	2026-11-29 22:49:30
461	1	168	2026-03-11	diario	Ventas al contado según corte de caja del 11/03/2026	1	2026-11-29 22:49:30	2026-11-29 22:49:30
462	1	169	2026-03-12	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:49:30	2026-11-29 22:49:30
463	1	170	2026-03-12	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-29 22:49:31	2026-11-29 22:49:31
464	1	171	2026-03-13	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:49:31	2026-11-29 22:49:31
465	1	172	2026-03-13	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:49:31	2026-11-29 22:49:31
466	1	173	2026-03-14	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:49:31	2026-11-29 22:49:31
467	1	174	2026-03-14	diario	Ventas al contado según corte de caja del 14/03/2026	1	2026-11-29 22:49:31	2026-11-29 22:49:31
468	1	175	2026-03-14	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:49:31	2026-11-29 22:49:31
469	1	176	2026-03-15	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:49:31	2026-11-29 22:49:31
470	1	177	2026-03-15	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-29 22:49:31	2026-11-29 22:49:31
471	1	178	2026-03-15	diario	Pago a distribuidora de productos de limpieza de la compra al crédito del 09/03/2026	1	2026-11-29 22:49:31	2026-11-29 22:49:31
472	1	179	2026-03-15	diario	Pago de cuota mensual del préstamo bancario	1	2026-11-29 22:49:32	2026-11-29 22:49:32
473	1	180	2026-03-15	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:49:32	2026-11-29 22:49:32
474	1	181	2026-03-16	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:49:32	2026-11-29 22:49:32
475	1	182	2026-03-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:49:32	2026-11-29 22:49:32
476	1	183	2026-03-16	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:49:32	2026-11-29 22:49:32
477	1	184	2026-03-17	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:49:32	2026-11-29 22:49:32
478	1	185	2026-03-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:49:32	2026-11-29 22:49:32
479	1	186	2026-03-18	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:49:32	2026-11-29 22:49:32
480	1	187	2026-03-18	diario	Ventas al contado según corte de caja del 18/03/2026	1	2026-11-29 22:49:32	2026-11-29 22:49:32
481	1	188	2026-03-19	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:49:33	2026-11-29 22:49:33
482	1	189	2026-03-20	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:49:33	2026-11-29 22:49:33
483	1	190	2026-03-21	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:49:33	2026-11-29 22:49:33
484	1	191	2026-03-21	diario	Ventas al contado según corte de caja del 21/03/2026	1	2026-11-29 22:49:33	2026-11-29 22:49:33
485	1	192	2026-03-21	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:49:33	2026-11-29 22:49:33
486	1	193	2026-03-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:49:33	2026-11-29 22:49:33
487	1	194	2026-03-22	diario	Compra de papel, lapiceros y bolsas	1	2026-11-29 22:49:33	2026-11-29 22:49:33
488	1	195	2026-03-23	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:49:33	2026-11-29 22:49:33
489	1	196	2026-03-24	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:49:34	2026-11-29 22:49:34
490	1	197	2026-03-24	diario	Pago a DISALI de la compra al crédito del 18/03/2026	1	2026-11-29 22:49:34	2026-11-29 22:49:34
491	1	198	2026-03-24	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:49:34	2026-11-29 22:49:34
492	1	199	2026-03-25	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:49:34	2026-11-29 22:49:34
493	1	200	2026-03-25	diario	Ventas al contado según corte de caja del 25/03/2026	1	2026-11-29 22:49:34	2026-11-29 22:49:34
494	1	201	2026-03-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:49:34	2026-11-29 22:49:34
495	1	202	2026-03-26	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:49:34	2026-11-29 22:49:34
496	1	203	2026-03-27	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:49:34	2026-11-29 22:49:34
497	1	204	2026-03-28	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:49:34	2026-11-29 22:49:34
498	1	205	2026-03-28	diario	Ventas al contado según corte de caja del 28/03/2026	1	2026-11-29 22:49:35	2026-11-29 22:49:35
499	1	206	2026-03-28	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:49:35	2026-11-29 22:49:35
500	1	207	2026-03-30	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:49:35	2026-11-29 22:49:35
501	1	208	2026-03-30	diario	Cobro de los fiados pendientes del periodo	1	2026-11-29 22:49:35	2026-11-29 22:49:35
502	1	209	2026-03-30	diario	Comisión por venta de recargas telefónicas del mes	1	2026-11-29 22:49:35	2026-11-29 22:49:35
503	1	210	2026-03-30	diario	Ventas al contado según corte de caja del 30/03/2026	1	2026-11-29 22:49:35	2026-11-29 22:49:35
504	1	211	2026-03-30	diario	Comisión bancaria por manejo de cuenta	1	2026-11-29 22:49:35	2026-11-29 22:49:35
505	1	212	2026-03-30	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-29 22:49:35	2026-11-29 22:49:35
506	1	213	2026-03-30	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-29 22:49:36	2026-11-29 22:49:36
507	1	214	2026-03-30	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-29 22:49:36	2026-11-29 22:49:36
508	1	215	2026-03-30	diario	Pago de planilla única de ISSS y AFP del mes	1	2026-11-29 22:49:36	2026-11-29 22:49:36
509	1	216	2026-03-30	ajuste	Depreciación de mobiliario y equipo del periodo (línea recta, 10 años, 3 meses)	1	2026-11-29 22:49:36	2026-11-29 22:49:36
510	1	217	2026-03-30	ajuste	Costo de venta: traslado del inventario inicial	1	2026-11-29 22:49:36	2026-11-29 22:49:36
511	1	218	2026-03-30	ajuste	Costo de venta: traslado de las compras del periodo	1	2026-11-29 22:49:36	2026-11-29 22:49:36
512	1	219	2026-03-30	ajuste	Costo de venta: traslado de los gastos sobre compras	1	2026-11-29 22:49:36	2026-11-29 22:49:36
513	1	220	2026-03-30	ajuste	Costo de venta: traslado de las rebajas y devoluciones sobre compras	1	2026-11-29 22:49:36	2026-11-29 22:49:36
514	1	221	2026-03-30	ajuste	Inventario final de mercadería según conteo del 30/03/2026	1	2026-11-29 22:49:36	2026-11-29 22:49:36
515	2	1	2026-04-01	apertura	Partida de apertura del periodo abril - julio 2026	1	2026-11-29 22:50:57	2026-11-29 22:50:57
516	2	2	2026-04-01	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:50:57	2026-11-29 22:50:57
517	2	3	2026-04-02	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:50:58	2026-11-29 22:50:58
518	2	4	2026-04-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:50:58	2026-11-29 22:50:58
519	2	5	2026-04-02	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:50:58	2026-11-29 22:50:58
520	2	6	2026-04-03	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:50:58	2026-11-29 22:50:58
521	2	7	2026-04-04	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:50:58	2026-11-29 22:50:58
522	2	8	2026-04-04	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:50:58	2026-11-29 22:50:58
523	2	9	2026-04-04	diario	Ventas al contado según corte de caja del 04/04/2026	1	2026-11-29 22:50:58	2026-11-29 22:50:58
524	2	10	2026-04-05	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:50:58	2026-11-29 22:50:58
525	2	11	2026-04-06	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:50:59	2026-11-29 22:50:59
526	2	12	2026-04-06	diario	Pago del recibo de energía eléctrica	1	2026-11-29 22:50:59	2026-11-29 22:50:59
527	2	13	2026-04-06	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:50:59	2026-11-29 22:50:59
528	2	14	2026-04-07	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:50:59	2026-11-29 22:50:59
529	2	15	2026-04-07	diario	Ventas al contado según corte de caja del 07/04/2026	1	2026-11-29 22:50:59	2026-11-29 22:50:59
530	2	16	2026-04-07	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:50:59	2026-11-29 22:50:59
531	2	17	2026-04-08	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:50:59	2026-11-29 22:50:59
532	2	18	2026-04-08	diario	Pago del recibo de agua (ANDA)	1	2026-11-29 22:50:59	2026-11-29 22:50:59
533	2	19	2026-04-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:50:59	2026-11-29 22:50:59
534	2	20	2026-04-09	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-29 22:51:00	2026-11-29 22:51:00
535	2	21	2026-04-09	diario	Compra de bolsas plásticas y artículos de limpieza	1	2026-11-29 22:51:00	2026-11-29 22:51:00
536	2	22	2026-04-10	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:51:00	2026-11-29 22:51:00
537	2	23	2026-04-10	diario	Pago de servicio de teléfono e internet	1	2026-11-29 22:51:00	2026-11-29 22:51:00
538	2	24	2026-04-10	diario	Pago a DISALI de la compra al crédito del 04/04/2026	1	2026-11-29 22:51:00	2026-11-29 22:51:00
539	2	25	2026-04-11	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:51:00	2026-11-29 22:51:00
540	2	26	2026-04-11	diario	Ventas al contado según corte de caja del 11/04/2026	1	2026-11-29 22:51:00	2026-11-29 22:51:00
541	2	27	2026-04-12	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:51:00	2026-11-29 22:51:00
542	2	28	2026-04-12	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-29 22:51:00	2026-11-29 22:51:00
543	2	29	2026-04-13	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:51:01	2026-11-29 22:51:01
544	2	30	2026-04-13	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:51:01	2026-11-29 22:51:01
545	2	31	2026-04-14	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:51:01	2026-11-29 22:51:01
546	2	32	2026-04-14	diario	Ventas al contado según corte de caja del 14/04/2026	1	2026-11-29 22:51:01	2026-11-29 22:51:01
547	2	33	2026-04-14	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:51:01	2026-11-29 22:51:01
548	2	34	2026-04-15	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:51:01	2026-11-29 22:51:01
549	2	35	2026-04-15	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-29 22:51:01	2026-11-29 22:51:01
550	2	36	2026-04-15	diario	Pago a distribuidora de productos de limpieza de la compra al crédito del 09/04/2026	1	2026-11-29 22:51:01	2026-11-29 22:51:01
551	2	37	2026-04-15	diario	Pago de cuota mensual del préstamo bancario	1	2026-11-29 22:51:02	2026-11-29 22:51:02
552	2	38	2026-04-15	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:51:02	2026-11-29 22:51:02
553	2	39	2026-04-16	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:51:02	2026-11-29 22:51:02
554	2	40	2026-04-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:51:02	2026-11-29 22:51:02
555	2	41	2026-04-16	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:51:02	2026-11-29 22:51:02
556	2	42	2026-04-17	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:51:02	2026-11-29 22:51:02
557	2	43	2026-04-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:51:02	2026-11-29 22:51:02
558	2	44	2026-04-18	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:51:02	2026-11-29 22:51:02
559	2	45	2026-04-18	diario	Ventas al contado según corte de caja del 18/04/2026	1	2026-11-29 22:51:02	2026-11-29 22:51:02
560	2	46	2026-04-19	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:51:03	2026-11-29 22:51:03
561	2	47	2026-04-20	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:51:03	2026-11-29 22:51:03
562	2	48	2026-04-21	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:51:03	2026-11-29 22:51:03
563	2	49	2026-04-21	diario	Ventas al contado según corte de caja del 21/04/2026	1	2026-11-29 22:51:03	2026-11-29 22:51:03
564	2	50	2026-04-21	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:51:03	2026-11-29 22:51:03
565	2	51	2026-04-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:51:03	2026-11-29 22:51:03
566	2	52	2026-04-22	diario	Compra de papel, lapiceros y bolsas	1	2026-11-29 22:51:03	2026-11-29 22:51:03
567	2	53	2026-04-23	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:51:03	2026-11-29 22:51:03
568	2	54	2026-04-24	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:51:03	2026-11-29 22:51:03
569	2	55	2026-04-24	diario	Pago a DISALI de la compra al crédito del 18/04/2026	1	2026-11-29 22:51:04	2026-11-29 22:51:04
570	2	56	2026-04-24	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:51:04	2026-11-29 22:51:04
571	2	57	2026-04-25	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:51:04	2026-11-29 22:51:04
572	2	58	2026-04-25	diario	Ventas al contado según corte de caja del 25/04/2026	1	2026-11-29 22:51:04	2026-11-29 22:51:04
573	2	59	2026-04-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:51:04	2026-11-29 22:51:04
574	2	60	2026-04-26	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:51:04	2026-11-29 22:51:04
575	2	61	2026-04-27	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:51:04	2026-11-29 22:51:04
576	2	62	2026-04-28	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:51:04	2026-11-29 22:51:04
577	2	63	2026-04-28	diario	Ventas al contado según corte de caja del 28/04/2026	1	2026-11-29 22:51:05	2026-11-29 22:51:05
578	2	64	2026-04-28	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:51:05	2026-11-29 22:51:05
579	2	65	2026-04-30	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:51:05	2026-11-29 22:51:05
580	2	66	2026-04-30	diario	Comisión por venta de recargas telefónicas del mes	1	2026-11-29 22:51:05	2026-11-29 22:51:05
581	2	67	2026-04-30	diario	Ventas al contado según corte de caja del 30/04/2026	1	2026-11-29 22:51:05	2026-11-29 22:51:05
582	2	68	2026-04-30	diario	Comisión bancaria por manejo de cuenta	1	2026-11-29 22:51:05	2026-11-29 22:51:05
583	2	69	2026-04-30	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-29 22:51:05	2026-11-29 22:51:05
584	2	70	2026-04-30	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-29 22:51:05	2026-11-29 22:51:05
585	2	71	2026-04-30	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-29 22:51:05	2026-11-29 22:51:05
586	2	72	2026-05-01	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:51:06	2026-11-29 22:51:06
587	2	73	2026-05-02	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:51:06	2026-11-29 22:51:06
588	2	74	2026-05-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:51:06	2026-11-29 22:51:06
589	2	75	2026-05-02	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:51:06	2026-11-29 22:51:06
590	2	76	2026-05-03	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:51:06	2026-11-29 22:51:06
591	2	77	2026-05-04	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:51:06	2026-11-29 22:51:06
592	2	78	2026-05-04	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:51:06	2026-11-29 22:51:06
593	2	79	2026-05-04	diario	Ventas al contado según corte de caja del 04/05/2026	1	2026-11-29 22:51:06	2026-11-29 22:51:06
594	2	80	2026-05-05	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:51:07	2026-11-29 22:51:07
595	2	81	2026-05-06	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:51:07	2026-11-29 22:51:07
596	2	82	2026-05-06	diario	Pago del recibo de energía eléctrica	1	2026-11-29 22:51:07	2026-11-29 22:51:07
597	2	83	2026-05-06	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:51:07	2026-11-29 22:51:07
598	2	84	2026-05-07	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:51:07	2026-11-29 22:51:07
599	2	85	2026-05-07	diario	Ventas al contado según corte de caja del 07/05/2026	1	2026-11-29 22:51:07	2026-11-29 22:51:07
600	2	86	2026-05-07	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:51:07	2026-11-29 22:51:07
601	2	87	2026-05-08	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:51:07	2026-11-29 22:51:07
602	2	88	2026-05-08	diario	Pago del recibo de agua (ANDA)	1	2026-11-29 22:51:07	2026-11-29 22:51:07
603	2	89	2026-05-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:51:08	2026-11-29 22:51:08
604	2	90	2026-05-09	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-29 22:51:08	2026-11-29 22:51:08
605	2	91	2026-05-09	diario	Compra de bolsas plásticas y artículos de limpieza	1	2026-11-29 22:51:08	2026-11-29 22:51:08
606	2	92	2026-05-10	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:51:08	2026-11-29 22:51:08
607	2	93	2026-05-10	diario	Pago de servicio de teléfono e internet	1	2026-11-29 22:51:08	2026-11-29 22:51:08
608	2	94	2026-05-10	diario	Pago de planilla única de ISSS y AFP del mes anterior	1	2026-11-29 22:51:08	2026-11-29 22:51:08
609	2	95	2026-05-10	diario	Pago a DISALI de la compra al crédito del 04/05/2026	1	2026-11-29 22:51:08	2026-11-29 22:51:08
610	2	96	2026-05-11	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:51:08	2026-11-29 22:51:08
611	2	97	2026-05-11	diario	Ventas al contado según corte de caja del 11/05/2026	1	2026-11-29 22:51:09	2026-11-29 22:51:09
612	2	98	2026-05-12	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:51:09	2026-11-29 22:51:09
613	2	99	2026-05-12	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-29 22:51:09	2026-11-29 22:51:09
614	2	100	2026-05-13	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:51:09	2026-11-29 22:51:09
615	2	101	2026-05-13	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:51:09	2026-11-29 22:51:09
616	2	102	2026-05-14	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:51:09	2026-11-29 22:51:09
617	2	103	2026-05-14	diario	Ventas al contado según corte de caja del 14/05/2026	1	2026-11-29 22:51:09	2026-11-29 22:51:09
618	2	104	2026-05-14	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:51:09	2026-11-29 22:51:09
619	2	105	2026-05-15	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:51:09	2026-11-29 22:51:09
620	2	106	2026-05-15	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-29 22:51:10	2026-11-29 22:51:10
621	2	107	2026-05-15	diario	Pago a distribuidora de productos de limpieza de la compra al crédito del 09/05/2026	1	2026-11-29 22:51:10	2026-11-29 22:51:10
622	2	108	2026-05-15	diario	Pago de cuota mensual del préstamo bancario	1	2026-11-29 22:51:10	2026-11-29 22:51:10
623	2	109	2026-05-15	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:51:10	2026-11-29 22:51:10
624	2	110	2026-05-16	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:51:10	2026-11-29 22:51:10
625	2	111	2026-05-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:52:20	2026-11-29 22:52:20
626	2	112	2026-05-16	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:52:20	2026-11-29 22:52:20
627	2	113	2026-05-17	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:52:21	2026-11-29 22:52:21
628	2	114	2026-05-17	diario	Devolución a Pan Bimbo de producto vencido (reintegro en efectivo)	1	2026-11-29 22:52:21	2026-11-29 22:52:21
629	2	115	2026-05-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:52:21	2026-11-29 22:52:21
630	2	116	2026-05-18	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:52:21	2026-11-29 22:52:21
631	2	117	2026-05-18	diario	Ventas al contado según corte de caja del 18/05/2026	1	2026-11-29 22:52:21	2026-11-29 22:52:21
632	2	118	2026-05-19	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:52:21	2026-11-29 22:52:21
633	2	119	2026-05-20	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:52:21	2026-11-29 22:52:21
634	2	120	2026-05-21	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:52:21	2026-11-29 22:52:21
635	2	121	2026-05-21	diario	Ventas al contado según corte de caja del 21/05/2026	1	2026-11-29 22:52:21	2026-11-29 22:52:21
636	2	122	2026-05-21	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:52:22	2026-11-29 22:52:22
637	2	123	2026-05-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:52:22	2026-11-29 22:52:22
638	2	124	2026-05-22	diario	Compra de papel, lapiceros y bolsas	1	2026-11-29 22:52:22	2026-11-29 22:52:22
639	2	125	2026-05-23	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:52:22	2026-11-29 22:52:22
640	2	126	2026-05-24	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:52:22	2026-11-29 22:52:22
641	2	127	2026-05-24	diario	Pago a DISALI de la compra al crédito del 18/05/2026	1	2026-11-29 22:52:22	2026-11-29 22:52:22
642	2	128	2026-05-24	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:52:22	2026-11-29 22:52:22
643	2	129	2026-05-25	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:52:22	2026-11-29 22:52:22
644	2	130	2026-05-25	diario	Ventas al contado según corte de caja del 25/05/2026	1	2026-11-29 22:52:23	2026-11-29 22:52:23
645	2	131	2026-05-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:52:23	2026-11-29 22:52:23
646	2	132	2026-05-26	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:52:23	2026-11-29 22:52:23
647	2	133	2026-05-27	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:52:23	2026-11-29 22:52:23
648	2	134	2026-05-28	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:52:23	2026-11-29 22:52:23
649	2	135	2026-05-28	diario	Ventas al contado según corte de caja del 28/05/2026	1	2026-11-29 22:52:23	2026-11-29 22:52:23
650	2	136	2026-05-28	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:52:23	2026-11-29 22:52:23
651	2	137	2026-05-30	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:52:23	2026-11-29 22:52:23
652	2	138	2026-05-31	diario	Comisión por venta de recargas telefónicas del mes	1	2026-11-29 22:52:23	2026-11-29 22:52:23
653	2	139	2026-05-31	diario	Ventas al contado según corte de caja del 31/05/2026	1	2026-11-29 22:52:24	2026-11-29 22:52:24
654	2	140	2026-05-31	diario	Comisión bancaria por manejo de cuenta	1	2026-11-29 22:52:24	2026-11-29 22:52:24
655	2	141	2026-05-31	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-29 22:52:24	2026-11-29 22:52:24
656	2	142	2026-05-31	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-29 22:52:24	2026-11-29 22:52:24
657	2	143	2026-05-31	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-29 22:52:24	2026-11-29 22:52:24
658	2	144	2026-06-01	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:52:24	2026-11-29 22:52:24
659	2	145	2026-06-02	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:52:24	2026-11-29 22:52:24
660	2	146	2026-06-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:52:24	2026-11-29 22:52:24
661	2	147	2026-06-02	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:52:25	2026-11-29 22:52:25
662	2	148	2026-06-03	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:52:25	2026-11-29 22:52:25
663	2	149	2026-06-04	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:52:25	2026-11-29 22:52:25
664	2	150	2026-06-04	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:52:25	2026-11-29 22:52:25
665	2	151	2026-06-04	diario	Ventas al contado según corte de caja del 04/06/2026	1	2026-11-29 22:52:25	2026-11-29 22:52:25
666	2	152	2026-06-05	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:52:25	2026-11-29 22:52:25
667	2	153	2026-06-06	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:52:25	2026-11-29 22:52:25
668	2	154	2026-06-06	diario	Pago del recibo de energía eléctrica	1	2026-11-29 22:52:25	2026-11-29 22:52:25
669	2	155	2026-06-06	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:52:25	2026-11-29 22:52:25
670	2	156	2026-06-07	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:52:26	2026-11-29 22:52:26
671	2	157	2026-06-07	diario	Ventas al contado según corte de caja del 07/06/2026	1	2026-11-29 22:52:26	2026-11-29 22:52:26
672	2	158	2026-06-07	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:52:26	2026-11-29 22:52:26
673	2	159	2026-06-08	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:52:26	2026-11-29 22:52:26
674	2	160	2026-06-08	diario	Pago del recibo de agua (ANDA)	1	2026-11-29 22:52:26	2026-11-29 22:52:26
675	2	161	2026-06-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:52:26	2026-11-29 22:52:26
676	2	162	2026-06-09	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-29 22:52:26	2026-11-29 22:52:26
677	2	163	2026-06-09	diario	Compra de bolsas plásticas y artículos de limpieza	1	2026-11-29 22:52:26	2026-11-29 22:52:26
678	2	164	2026-06-10	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:52:26	2026-11-29 22:52:26
679	2	165	2026-06-10	diario	Pago de servicio de teléfono e internet	1	2026-11-29 22:52:27	2026-11-29 22:52:27
680	2	166	2026-06-10	diario	Pago de planilla única de ISSS y AFP del mes anterior	1	2026-11-29 22:52:27	2026-11-29 22:52:27
681	2	167	2026-06-10	diario	Pago a DISALI de la compra al crédito del 04/06/2026	1	2026-11-29 22:52:27	2026-11-29 22:52:27
682	2	168	2026-06-11	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:52:27	2026-11-29 22:52:27
683	2	169	2026-06-11	diario	Ventas al contado según corte de caja del 11/06/2026	1	2026-11-29 22:52:27	2026-11-29 22:52:27
684	2	170	2026-06-12	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:52:27	2026-11-29 22:52:27
685	2	171	2026-06-12	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-29 22:52:27	2026-11-29 22:52:27
686	2	172	2026-06-13	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:52:27	2026-11-29 22:52:27
687	2	173	2026-06-13	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:52:28	2026-11-29 22:52:28
688	2	174	2026-06-14	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:52:28	2026-11-29 22:52:28
689	2	175	2026-06-14	diario	Ventas al contado según corte de caja del 14/06/2026	1	2026-11-29 22:52:28	2026-11-29 22:52:28
690	2	176	2026-06-14	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:52:28	2026-11-29 22:52:28
691	2	177	2026-06-15	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:52:28	2026-11-29 22:52:28
692	2	178	2026-06-15	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-29 22:52:28	2026-11-29 22:52:28
693	2	179	2026-06-15	diario	Pago a distribuidora de productos de limpieza de la compra al crédito del 09/06/2026	1	2026-11-29 22:52:28	2026-11-29 22:52:28
694	2	180	2026-06-15	diario	Pago de cuota mensual del préstamo bancario	1	2026-11-29 22:52:28	2026-11-29 22:52:28
695	2	181	2026-06-15	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:52:28	2026-11-29 22:52:28
696	2	182	2026-06-16	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:52:29	2026-11-29 22:52:29
697	2	183	2026-06-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:52:29	2026-11-29 22:52:29
698	2	184	2026-06-16	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:52:29	2026-11-29 22:52:29
699	2	185	2026-06-17	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:52:29	2026-11-29 22:52:29
700	2	186	2026-06-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:52:29	2026-11-29 22:52:29
701	2	187	2026-06-18	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:52:29	2026-11-29 22:52:29
702	2	188	2026-06-18	diario	Ventas al contado según corte de caja del 18/06/2026	1	2026-11-29 22:52:29	2026-11-29 22:52:29
703	2	189	2026-06-19	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:52:29	2026-11-29 22:52:29
704	2	190	2026-06-20	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:52:29	2026-11-29 22:52:29
705	2	191	2026-06-21	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:52:30	2026-11-29 22:52:30
706	2	192	2026-06-21	diario	Ventas al contado según corte de caja del 21/06/2026	1	2026-11-29 22:52:30	2026-11-29 22:52:30
707	2	193	2026-06-21	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:52:30	2026-11-29 22:52:30
708	2	194	2026-06-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:52:30	2026-11-29 22:52:30
709	2	195	2026-06-22	diario	Compra de papel, lapiceros y bolsas	1	2026-11-29 22:52:30	2026-11-29 22:52:30
710	2	196	2026-06-23	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:52:30	2026-11-29 22:52:30
711	2	197	2026-06-24	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:52:30	2026-11-29 22:52:30
712	2	198	2026-06-24	diario	Pago a DISALI de la compra al crédito del 18/06/2026	1	2026-11-29 22:52:30	2026-11-29 22:52:30
713	2	199	2026-06-24	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:52:30	2026-11-29 22:52:30
714	2	200	2026-06-25	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:52:31	2026-11-29 22:52:31
715	2	201	2026-06-25	diario	Ventas al contado según corte de caja del 25/06/2026	1	2026-11-29 22:52:31	2026-11-29 22:52:31
716	2	202	2026-06-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:52:31	2026-11-29 22:52:31
717	2	203	2026-06-26	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:52:31	2026-11-29 22:52:31
718	2	204	2026-06-27	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:52:31	2026-11-29 22:52:31
719	2	205	2026-06-28	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:52:31	2026-11-29 22:52:31
720	2	206	2026-06-28	diario	Ventas al contado según corte de caja del 28/06/2026	1	2026-11-29 22:52:31	2026-11-29 22:52:31
721	2	207	2026-06-28	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:52:31	2026-11-29 22:52:31
722	2	208	2026-06-30	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:52:32	2026-11-29 22:52:32
723	2	209	2026-06-30	diario	Comisión por venta de recargas telefónicas del mes	1	2026-11-29 22:52:32	2026-11-29 22:52:32
724	2	210	2026-06-30	diario	Ventas al contado según corte de caja del 30/06/2026	1	2026-11-29 22:52:32	2026-11-29 22:52:32
725	2	211	2026-06-30	diario	Comisión bancaria por manejo de cuenta	1	2026-11-29 22:52:32	2026-11-29 22:52:32
726	2	212	2026-06-30	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-29 22:52:32	2026-11-29 22:52:32
727	2	213	2026-06-30	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-29 22:52:32	2026-11-29 22:52:32
728	2	214	2026-06-30	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-29 22:52:32	2026-11-29 22:52:32
729	2	215	2026-07-01	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:52:32	2026-11-29 22:52:32
730	2	216	2026-07-02	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:52:32	2026-11-29 22:52:32
731	2	217	2026-07-02	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:52:33	2026-11-29 22:52:33
732	2	218	2026-07-02	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:52:33	2026-11-29 22:52:33
733	2	219	2026-07-03	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:52:33	2026-11-29 22:52:33
734	2	220	2026-07-04	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:52:33	2026-11-29 22:52:33
735	2	221	2026-07-04	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:53:21	2026-11-29 22:53:21
736	2	222	2026-07-04	diario	Ventas al contado según corte de caja del 04/07/2026	1	2026-11-29 22:53:21	2026-11-29 22:53:21
737	2	223	2026-07-05	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:53:22	2026-11-29 22:53:22
738	2	224	2026-07-06	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:53:22	2026-11-29 22:53:22
739	2	225	2026-07-06	diario	Pago del recibo de energía eléctrica	1	2026-11-29 22:53:22	2026-11-29 22:53:22
740	2	226	2026-07-06	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:53:22	2026-11-29 22:53:22
741	2	227	2026-07-07	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:53:22	2026-11-29 22:53:22
742	2	228	2026-07-07	diario	Ventas al contado según corte de caja del 07/07/2026	1	2026-11-29 22:53:22	2026-11-29 22:53:22
743	2	229	2026-07-07	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:53:22	2026-11-29 22:53:22
744	2	230	2026-07-08	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:53:22	2026-11-29 22:53:22
745	2	231	2026-07-08	diario	Pago del recibo de agua (ANDA)	1	2026-11-29 22:53:22	2026-11-29 22:53:22
746	2	232	2026-07-09	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:53:23	2026-11-29 22:53:23
747	2	233	2026-07-09	diario	Compra de mercadería a distribuidora de productos de limpieza: detergente, lejía y jabón de lavar	1	2026-11-29 22:53:23	2026-11-29 22:53:23
748	2	234	2026-07-09	diario	Compra de bolsas plásticas y artículos de limpieza	1	2026-11-29 22:53:23	2026-11-29 22:53:23
749	2	235	2026-07-10	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:53:23	2026-11-29 22:53:23
750	2	236	2026-07-10	diario	Pago de servicio de teléfono e internet	1	2026-11-29 22:53:23	2026-11-29 22:53:23
751	2	237	2026-07-10	diario	Pago de planilla única de ISSS y AFP del mes anterior	1	2026-11-29 22:53:23	2026-11-29 22:53:23
752	2	238	2026-07-10	diario	Pago a DISALI de la compra al crédito del 04/07/2026	1	2026-11-29 22:53:23	2026-11-29 22:53:23
753	2	239	2026-07-11	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:53:23	2026-11-29 22:53:23
754	2	240	2026-07-11	diario	Ventas al contado según corte de caja del 11/07/2026	1	2026-11-29 22:53:23	2026-11-29 22:53:23
755	2	241	2026-07-12	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:53:24	2026-11-29 22:53:24
756	2	242	2026-07-12	diario	Compra de mercadería a Café Listo: café instantáneo	1	2026-11-29 22:53:24	2026-11-29 22:53:24
757	2	243	2026-07-13	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:53:24	2026-11-29 22:53:24
758	2	244	2026-07-13	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:53:24	2026-11-29 22:53:24
759	2	245	2026-07-14	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:53:24	2026-11-29 22:53:24
760	2	246	2026-07-14	diario	Ventas al contado según corte de caja del 14/07/2026	1	2026-11-29 22:53:24	2026-11-29 22:53:24
761	2	247	2026-07-14	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:53:24	2026-11-29 22:53:24
762	2	248	2026-07-15	diario	Compra de mercadería a Gruma (Maseca): harina de maíz	1	2026-11-29 22:53:24	2026-11-29 22:53:24
763	2	249	2026-07-15	diario	Compra de mercadería a C. Imberton: champú, jabón de baño y pasta dental	1	2026-11-29 22:53:24	2026-11-29 22:53:24
764	2	250	2026-07-15	diario	Pago a distribuidora de productos de limpieza de la compra al crédito del 09/07/2026	1	2026-11-29 22:53:25	2026-11-29 22:53:25
765	2	251	2026-07-15	diario	Pago de cuota mensual del préstamo bancario	1	2026-11-29 22:53:25	2026-11-29 22:53:25
766	2	252	2026-07-15	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:53:25	2026-11-29 22:53:25
767	2	253	2026-07-16	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:53:25	2026-11-29 22:53:25
768	2	254	2026-07-16	diario	Compra de mercadería a mercado municipal de San Miguel: tomate, cebolla, chile verde y plátano	1	2026-11-29 22:53:25	2026-11-29 22:53:25
769	2	255	2026-07-16	diario	Transporte de mercadería desde el mercado municipal	1	2026-11-29 22:53:25	2026-11-29 22:53:25
770	2	256	2026-07-17	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:53:25	2026-11-29 22:53:25
771	2	257	2026-07-17	diario	Devolución a Dos Pinos de producto vencido (reintegro en efectivo)	1	2026-11-29 22:53:25	2026-11-29 22:53:25
772	2	258	2026-07-18	diario	Compra de mercadería a DISALI: arroz, frijol, sal, azúcar y aceite	1	2026-11-29 22:53:26	2026-11-29 22:53:26
773	2	259	2026-07-18	diario	Compra de mercadería a granja avícola local: huevos (cajillas de 30)	1	2026-11-29 22:53:26	2026-11-29 22:53:26
774	2	260	2026-07-18	diario	Ventas al contado según corte de caja del 18/07/2026	1	2026-11-29 22:53:26	2026-11-29 22:53:26
775	2	261	2026-07-19	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:53:26	2026-11-29 22:53:26
776	2	262	2026-07-20	diario	Compra de mercadería a Productos Alimenticios Diana: boquitas y galletas	1	2026-11-29 22:53:26	2026-11-29 22:53:26
777	2	263	2026-07-21	diario	Compra de mercadería a AJE (Ecoworld El Salvador): Big Cola, Cifrut y Agua Cielo	1	2026-11-29 22:53:26	2026-11-29 22:53:26
778	2	264	2026-07-21	diario	Ventas al contado según corte de caja del 21/07/2026	1	2026-11-29 22:53:26	2026-11-29 22:53:26
779	2	265	2026-07-21	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:53:26	2026-11-29 22:53:26
780	2	266	2026-07-22	diario	Compra de mercadería a Bocadeli: boquitas	1	2026-11-29 22:53:26	2026-11-29 22:53:26
781	2	267	2026-07-22	diario	Compra de papel, lapiceros y bolsas	1	2026-11-29 22:53:27	2026-11-29 22:53:27
782	2	268	2026-07-23	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:53:27	2026-11-29 22:53:27
783	2	269	2026-07-24	diario	Compra de mercadería a Dos Pinos: leche, queso, crema y yogur	1	2026-11-29 22:53:27	2026-11-29 22:53:27
784	2	270	2026-07-24	diario	Pago a DISALI de la compra al crédito del 18/07/2026	1	2026-11-29 22:53:27	2026-11-29 22:53:27
785	2	271	2026-07-24	diario	Venta al crédito (fiado) a cliente frecuente de la colonia	1	2026-11-29 22:53:27	2026-11-29 22:53:27
786	2	272	2026-07-25	diario	Compra de mercadería a Pan Lido: pan francés y pan dulce	1	2026-11-29 22:53:27	2026-11-29 22:53:27
787	2	273	2026-07-25	diario	Ventas al contado según corte de caja del 25/07/2026	1	2026-11-29 22:53:27	2026-11-29 22:53:27
788	2	274	2026-07-26	diario	Compra de mercadería a Pan Bimbo: pan de caja y pastelitos	1	2026-11-29 22:53:27	2026-11-29 22:53:27
789	2	275	2026-07-26	diario	Cobro de venta al crédito (fiado)	1	2026-11-29 22:53:28	2026-11-29 22:53:28
790	2	276	2026-07-27	diario	Compra de mercadería a Pan Sinaí: pan dulce y quesadillas	1	2026-11-29 22:53:28	2026-11-29 22:53:28
791	2	277	2026-07-28	diario	Compra de mercadería a PDC Comercial El Salvador: dulces, galletas y confitería	1	2026-11-29 22:53:28	2026-11-29 22:53:28
792	2	278	2026-07-28	diario	Ventas al contado según corte de caja del 28/07/2026	1	2026-11-29 22:53:28	2026-11-29 22:53:28
793	2	279	2026-07-28	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:53:28	2026-11-29 22:53:28
794	2	280	2026-07-30	diario	Compra de mercadería a Industrias La Constancia: Coca-Cola, Fanta y Agua Cristal	1	2026-11-29 22:53:28	2026-11-29 22:53:28
795	2	281	2026-07-30	diario	Cobro de los fiados pendientes del periodo	1	2026-11-29 22:53:28	2026-11-29 22:53:28
796	2	282	2026-07-30	diario	Comisión por venta de recargas telefónicas del mes	1	2026-11-29 22:53:28	2026-11-29 22:53:28
797	2	283	2026-07-30	diario	Ventas al contado según corte de caja del 30/07/2026	1	2026-11-29 22:53:28	2026-11-29 22:53:28
798	2	284	2026-07-30	diario	Comisión bancaria por manejo de cuenta	1	2026-11-29 22:53:29	2026-11-29 22:53:29
799	2	285	2026-07-30	diario	Planilla de sueldos del mes (2 empleados)	1	2026-11-29 22:53:29	2026-11-29 22:53:29
800	2	286	2026-07-30	diario	Aportes patronales de ISSS y AFP del mes	1	2026-11-29 22:53:29	2026-11-29 22:53:29
801	2	287	2026-07-30	diario	Pago de sueldos netos del mes por transferencia	1	2026-11-29 22:53:29	2026-11-29 22:53:29
802	2	288	2026-07-30	diario	Pago de planilla única de ISSS y AFP del mes	1	2026-11-29 22:53:29	2026-11-29 22:53:29
803	2	289	2026-07-30	diario	Depósito de efectivo en la cuenta bancaria	1	2026-11-29 22:53:29	2026-11-29 22:53:29
804	2	290	2026-07-30	ajuste	Depreciación de mobiliario y equipo del periodo (línea recta, 10 años, 4 meses)	1	2026-11-29 22:53:29	2026-11-29 22:53:29
805	2	291	2026-07-30	ajuste	Costo de venta: traslado del inventario inicial	1	2026-11-29 22:53:29	2026-11-29 22:53:29
806	2	292	2026-07-30	ajuste	Costo de venta: traslado de las compras del periodo	1	2026-11-29 22:53:30	2026-11-29 22:53:30
807	2	293	2026-07-30	ajuste	Costo de venta: traslado de los gastos sobre compras	1	2026-11-29 22:53:30	2026-11-29 22:53:30
808	2	294	2026-07-30	ajuste	Costo de venta: traslado de las rebajas y devoluciones sobre compras	1	2026-11-29 22:53:30	2026-11-29 22:53:30
809	2	295	2026-07-30	ajuste	Inventario final de mercadería según conteo del 30/07/2026	1	2026-11-29 22:53:30	2026-11-29 22:53:30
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

SELECT pg_catalog.setval('public.detalle_partidas_id_seq', 1682, true);


--
-- Name: empresas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.empresas_id_seq', 1, true);


--
-- Name: evidenciables_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.evidenciables_id_seq', 1, false);


--
-- Name: evidencias_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.evidencias_id_seq', 1, false);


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

SELECT pg_catalog.setval('public.partidas_id_seq', 809, true);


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

SELECT pg_catalog.setval('public.verificaciones_economicas_id_seq', 4, true);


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

\unrestrict ag2bkwx4PNfUEJ0FPudQPUOp6NDWWCZhT5it9egAjF10LTAvhvD4gQ4MqtdlQ3F

