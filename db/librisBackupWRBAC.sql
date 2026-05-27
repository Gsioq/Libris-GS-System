--
-- PostgreSQL database dump
--

\restrict Dnhzze4XpqFKIJrNCoaP4NVnwHceaiFSW3zyuSP5mINmn7VLUjFfKyNiEvHiOkz

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-05-14 16:47:10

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
-- TOC entry 234 (class 1259 OID 16477)
-- Name: bookmarks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bookmarks (
    id integer NOT NULL,
    username character varying(100),
    book_title character varying(255),
    page_number integer
);


ALTER TABLE public.bookmarks OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 16476)
-- Name: bookmarks_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.bookmarks_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.bookmarks_id_seq OWNER TO postgres;

--
-- TOC entry 5171 (class 0 OID 0)
-- Dependencies: 233
-- Name: bookmarks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.bookmarks_id_seq OWNED BY public.bookmarks.id;


--
-- TOC entry 236 (class 1259 OID 16485)
-- Name: books; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.books (
    book_id integer NOT NULL,
    title character varying(255),
    author character varying(255),
    genre character varying(100),
    description text,
    uploaded_by integer,
    status character varying(20) DEFAULT 'PENDING'::character varying,
    file_path text
);


ALTER TABLE public.books OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 16484)
-- Name: books_book_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.books_book_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.books_book_id_seq OWNER TO postgres;

--
-- TOC entry 5172 (class 0 OID 0)
-- Dependencies: 235
-- Name: books_book_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.books_book_id_seq OWNED BY public.books.book_id;


--
-- TOC entry 240 (class 1259 OID 16508)
-- Name: discussions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.discussions (
    discussion_id integer NOT NULL,
    username character varying(100),
    title character varying(255),
    content text,
    status character varying(20) DEFAULT 'PENDING'::character varying,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.discussions OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 16507)
-- Name: discussions_discussion_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.discussions_discussion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.discussions_discussion_id_seq OWNER TO postgres;

--
-- TOC entry 5173 (class 0 OID 0)
-- Dependencies: 239
-- Name: discussions_discussion_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.discussions_discussion_id_seq OWNED BY public.discussions.discussion_id;


--
-- TOC entry 224 (class 1259 OID 16424)
-- Name: email_verification; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.email_verification (
    verification_id integer NOT NULL,
    user_id integer,
    token character varying(255) NOT NULL,
    expiration_time timestamp without time zone,
    verified boolean DEFAULT false
);


ALTER TABLE public.email_verification OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16423)
-- Name: email_verification_verification_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.email_verification_verification_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.email_verification_verification_id_seq OWNER TO postgres;

--
-- TOC entry 5174 (class 0 OID 0)
-- Dependencies: 223
-- Name: email_verification_verification_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.email_verification_verification_id_seq OWNED BY public.email_verification.verification_id;


--
-- TOC entry 222 (class 1259 OID 16409)
-- Name: login_activity; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.login_activity (
    log_id integer NOT NULL,
    user_id integer,
    status character varying(100) NOT NULL,
    login_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.login_activity OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16408)
-- Name: login_activity_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.login_activity_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.login_activity_log_id_seq OWNER TO postgres;

--
-- TOC entry 5175 (class 0 OID 0)
-- Dependencies: 221
-- Name: login_activity_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.login_activity_log_id_seq OWNED BY public.login_activity.log_id;


--
-- TOC entry 244 (class 1259 OID 16532)
-- Name: moderation_notifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.moderation_notifications (
    notification_id integer NOT NULL,
    content_type character varying(50),
    message text,
    is_read boolean DEFAULT false,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.moderation_notifications OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 16531)
-- Name: moderation_notifications_notification_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.moderation_notifications_notification_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.moderation_notifications_notification_id_seq OWNER TO postgres;

--
-- TOC entry 5176 (class 0 OID 0)
-- Dependencies: 243
-- Name: moderation_notifications_notification_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.moderation_notifications_notification_id_seq OWNED BY public.moderation_notifications.notification_id;


--
-- TOC entry 228 (class 1259 OID 16453)
-- Name: payments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payments (
    id integer NOT NULL,
    username character varying(100),
    payment_method character varying(100),
    amount numeric(10,2),
    paid boolean
);


ALTER TABLE public.payments OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16452)
-- Name: payments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payments_id_seq OWNER TO postgres;

--
-- TOC entry 5177 (class 0 OID 0)
-- Dependencies: 227
-- Name: payments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payments_id_seq OWNED BY public.payments.id;


--
-- TOC entry 226 (class 1259 OID 16439)
-- Name: phone_verification; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.phone_verification (
    otp_id integer NOT NULL,
    user_id integer,
    otp_code character varying(10),
    expiration_time timestamp without time zone,
    verified boolean DEFAULT false
);


ALTER TABLE public.phone_verification OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16438)
-- Name: phone_verification_otp_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.phone_verification_otp_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.phone_verification_otp_id_seq OWNER TO postgres;

--
-- TOC entry 5178 (class 0 OID 0)
-- Dependencies: 225
-- Name: phone_verification_otp_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.phone_verification_otp_id_seq OWNED BY public.phone_verification.otp_id;


--
-- TOC entry 232 (class 1259 OID 16469)
-- Name: reading_progress; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reading_progress (
    id integer NOT NULL,
    username character varying(100),
    book_title character varying(255),
    current_page integer,
    total_pages integer,
    progress_percentage numeric(5,2)
);


ALTER TABLE public.reading_progress OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 16468)
-- Name: reading_progress_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.reading_progress_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reading_progress_id_seq OWNER TO postgres;

--
-- TOC entry 5179 (class 0 OID 0)
-- Dependencies: 231
-- Name: reading_progress_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.reading_progress_id_seq OWNED BY public.reading_progress.id;


--
-- TOC entry 242 (class 1259 OID 16520)
-- Name: reviews; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reviews (
    review_id integer NOT NULL,
    username character varying(100),
    book_title character varying(255),
    rating integer,
    review_text text,
    status character varying(20) DEFAULT 'PENDING'::character varying,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.reviews OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 16519)
-- Name: reviews_review_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.reviews_review_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reviews_review_id_seq OWNER TO postgres;

--
-- TOC entry 5180 (class 0 OID 0)
-- Dependencies: 241
-- Name: reviews_review_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.reviews_review_id_seq OWNED BY public.reviews.review_id;


--
-- TOC entry 246 (class 1259 OID 16544)
-- Name: role_invites; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.role_invites (
    invite_id integer NOT NULL,
    email character varying(255) NOT NULL,
    role character varying(50) NOT NULL,
    invite_code character varying(100) NOT NULL,
    status character varying(50) DEFAULT 'PENDING'::character varying,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.role_invites OWNER TO postgres;

--
-- TOC entry 245 (class 1259 OID 16543)
-- Name: role_invites_invite_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.role_invites_invite_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.role_invites_invite_id_seq OWNER TO postgres;

--
-- TOC entry 5181 (class 0 OID 0)
-- Dependencies: 245
-- Name: role_invites_invite_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.role_invites_invite_id_seq OWNED BY public.role_invites.invite_id;


--
-- TOC entry 230 (class 1259 OID 16461)
-- Name: subscriptions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.subscriptions (
    id integer NOT NULL,
    username character varying(100),
    plan_name character varying(100),
    price numeric(10,2),
    active boolean
);


ALTER TABLE public.subscriptions OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 16460)
-- Name: subscriptions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.subscriptions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.subscriptions_id_seq OWNER TO postgres;

--
-- TOC entry 5182 (class 0 OID 0)
-- Dependencies: 229
-- Name: subscriptions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.subscriptions_id_seq OWNED BY public.subscriptions.id;


--
-- TOC entry 238 (class 1259 OID 16496)
-- Name: system_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.system_logs (
    log_id integer NOT NULL,
    username character varying(100),
    action text,
    log_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.system_logs OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 16495)
-- Name: system_logs_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.system_logs_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.system_logs_log_id_seq OWNER TO postgres;

--
-- TOC entry 5183 (class 0 OID 0)
-- Dependencies: 237
-- Name: system_logs_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.system_logs_log_id_seq OWNED BY public.system_logs.log_id;


--
-- TOC entry 220 (class 1259 OID 16389)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(50) NOT NULL,
    password character varying(255) NOT NULL,
    email character varying(100) NOT NULL,
    phone_number character varying(20),
    role character varying(30) NOT NULL,
    attempts integer DEFAULT 0,
    lock_time bigint DEFAULT 0,
    is_verified boolean DEFAULT false,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    two_factor_enabled boolean DEFAULT false,
    account_status character varying(20) DEFAULT 'ACTIVE'::character varying
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16388)
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_user_id_seq OWNER TO postgres;

--
-- TOC entry 5184 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- TOC entry 4937 (class 2604 OID 16480)
-- Name: bookmarks id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bookmarks ALTER COLUMN id SET DEFAULT nextval('public.bookmarks_id_seq'::regclass);


--
-- TOC entry 4938 (class 2604 OID 16488)
-- Name: books book_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books ALTER COLUMN book_id SET DEFAULT nextval('public.books_book_id_seq'::regclass);


--
-- TOC entry 4942 (class 2604 OID 16511)
-- Name: discussions discussion_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discussions ALTER COLUMN discussion_id SET DEFAULT nextval('public.discussions_discussion_id_seq'::regclass);


--
-- TOC entry 4930 (class 2604 OID 16427)
-- Name: email_verification verification_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.email_verification ALTER COLUMN verification_id SET DEFAULT nextval('public.email_verification_verification_id_seq'::regclass);


--
-- TOC entry 4928 (class 2604 OID 16412)
-- Name: login_activity log_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.login_activity ALTER COLUMN log_id SET DEFAULT nextval('public.login_activity_log_id_seq'::regclass);


--
-- TOC entry 4948 (class 2604 OID 16535)
-- Name: moderation_notifications notification_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moderation_notifications ALTER COLUMN notification_id SET DEFAULT nextval('public.moderation_notifications_notification_id_seq'::regclass);


--
-- TOC entry 4934 (class 2604 OID 16456)
-- Name: payments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments ALTER COLUMN id SET DEFAULT nextval('public.payments_id_seq'::regclass);


--
-- TOC entry 4932 (class 2604 OID 16442)
-- Name: phone_verification otp_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.phone_verification ALTER COLUMN otp_id SET DEFAULT nextval('public.phone_verification_otp_id_seq'::regclass);


--
-- TOC entry 4936 (class 2604 OID 16472)
-- Name: reading_progress id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reading_progress ALTER COLUMN id SET DEFAULT nextval('public.reading_progress_id_seq'::regclass);


--
-- TOC entry 4945 (class 2604 OID 16523)
-- Name: reviews review_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews ALTER COLUMN review_id SET DEFAULT nextval('public.reviews_review_id_seq'::regclass);


--
-- TOC entry 4951 (class 2604 OID 16547)
-- Name: role_invites invite_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_invites ALTER COLUMN invite_id SET DEFAULT nextval('public.role_invites_invite_id_seq'::regclass);


--
-- TOC entry 4935 (class 2604 OID 16464)
-- Name: subscriptions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subscriptions ALTER COLUMN id SET DEFAULT nextval('public.subscriptions_id_seq'::regclass);


--
-- TOC entry 4940 (class 2604 OID 16499)
-- Name: system_logs log_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.system_logs ALTER COLUMN log_id SET DEFAULT nextval('public.system_logs_log_id_seq'::regclass);


--
-- TOC entry 4921 (class 2604 OID 16392)
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- TOC entry 5153 (class 0 OID 16477)
-- Dependencies: 234
-- Data for Name: bookmarks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bookmarks (id, username, book_title, page_number) FROM stdin;
1	testuser1	Java Programming	120
2	testuser2	Java Programming	120
3	readerFinal	Data Structures in Java	250
4	KDSF	Sample	1
5	KDSF	Sample	4
6	KDSF	Sample	9
7	KDSF	Sample	13
8	librarian1	Sample	2
9	KDSF	Sample	10
\.


--
-- TOC entry 5155 (class 0 OID 16485)
-- Dependencies: 236
-- Data for Name: books; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.books (book_id, title, author, genre, description, uploaded_by, status, file_path) FROM stdin;
2	Data Structures in Java	James Smith	Academic	A complete academic guide to Java data structures.	17	PENDING	\N
1	Java Programming	James Gosling	Academic	A complete guide to Java.	10	APPROVED	\N
3	Sample	sample author	academic	This is a sample book to test PDFUploading	10	PENDING	C:\\Users\\katel\\Downloads\\PSU FINAL.pdf
\.


--
-- TOC entry 5159 (class 0 OID 16508)
-- Dependencies: 240
-- Data for Name: discussions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.discussions (discussion_id, username, title, content, status, created_at) FROM stdin;
1	mod1	Sample Discussion1	This is a test to see if discussion works.	APPROVED	2026-05-14 15:34:29.355333
2	mod1	Sample Discussion2	testing from recent fix	APPROVED	2026-05-14 15:46:47.889953
3	mod1	Sample Discussion3	testing flag discussion	FLAGGED	2026-05-14 15:46:59.144683
\.


--
-- TOC entry 5143 (class 0 OID 16424)
-- Dependencies: 224
-- Data for Name: email_verification; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.email_verification (verification_id, user_id, token, expiration_time, verified) FROM stdin;
\.


--
-- TOC entry 5141 (class 0 OID 16409)
-- Dependencies: 222
-- Data for Name: login_activity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.login_activity (log_id, user_id, status, login_time) FROM stdin;
10	7	SUCCESS	2026-05-01 10:21:41.532556
24	19	SUCCESS	2026-05-13 15:38:06.156208
25	10	SUCCESS	2026-05-13 15:47:29.905533
26	10	SUCCESS	2026-05-13 16:35:20.538421
27	19	SUCCESS	2026-05-13 16:39:08.275544
28	19	SUCCESS	2026-05-13 16:40:14.778247
29	19	SUCCESS	2026-05-13 16:46:45.453861
30	19	SUCCESS	2026-05-13 16:51:28.461475
31	19	SUCCESS	2026-05-13 16:55:10.892444
32	19	SUCCESS	2026-05-13 17:02:34.947412
33	19	SUCCESS	2026-05-13 17:16:04.549881
34	19	SUCCESS	2026-05-13 17:20:59.061778
35	19	SUCCESS	2026-05-13 17:24:49.447952
36	19	SUCCESS	2026-05-13 17:34:32.403669
37	19	SUCCESS	2026-05-13 17:41:30.551678
38	19	SUCCESS	2026-05-13 17:45:16.956109
39	10	SUCCESS	2026-05-13 17:50:19.229307
40	19	SUCCESS	2026-05-13 17:50:45.641772
41	19	SUCCESS	2026-05-13 18:02:32.737875
42	19	SUCCESS	2026-05-13 18:08:32.735589
43	19	SUCCESS	2026-05-13 18:08:56.66741
44	19	SUCCESS	2026-05-13 18:09:44.983791
45	19	SUCCESS	2026-05-13 18:12:29.113567
46	19	SUCCESS	2026-05-13 18:13:28.117199
47	19	SUCCESS	2026-05-13 18:15:07.582221
49	22	SUCCESS	2026-05-13 19:48:08.12047
50	22	SUCCESS	2026-05-13 20:12:45.994135
51	22	SUCCESS	2026-05-13 20:53:00.49141
52	22	SUCCESS	2026-05-13 20:53:19.430815
53	22	SUCCESS	2026-05-13 20:54:31.959544
54	22	SUCCESS	2026-05-13 21:12:45.765188
55	22	SUCCESS	2026-05-13 21:13:23.742521
56	22	SUCCESS	2026-05-13 21:13:47.714627
57	22	SUCCESS	2026-05-13 21:16:58.149753
58	22	SUCCESS	2026-05-13 21:18:16.774084
59	22	SUCCESS	2026-05-13 21:28:44.555311
60	22	SUCCESS	2026-05-13 21:35:21.663724
61	22	SUCCESS	2026-05-13 21:47:12.286773
62	22	SUCCESS	2026-05-13 22:09:39.02868
63	9	SUCCESS	2026-05-14 14:02:18.877202
64	22	SUCCESS	2026-05-14 14:28:44.097512
65	7	SUCCESS	2026-05-14 14:30:31.627871
66	22	SUCCESS	2026-05-14 14:56:24.553198
67	7	SUCCESS	2026-05-14 14:58:15.790107
68	19	SUCCESS	2026-05-14 15:06:38.536973
69	7	SUCCESS	2026-05-14 15:07:52.642657
70	7	SUCCESS	2026-05-14 15:09:46.551517
71	7	SUCCESS	2026-05-14 15:17:19.138738
72	7	SUCCESS	2026-05-14 15:24:55.652522
73	7	SUCCESS	2026-05-14 15:33:28.206138
74	7	SUCCESS	2026-05-14 15:41:15.149856
75	7	SUCCESS	2026-05-14 15:45:44.956259
76	7	SUCCESS	2026-05-14 15:50:23.619259
77	9	SUCCESS	2026-05-14 15:51:58.612177
78	9	SUCCESS	2026-05-14 16:15:01.570967
79	9	SUCCESS	2026-05-14 16:19:28.974625
80	9	SUCCESS	2026-05-14 16:26:15.709281
81	9	SUCCESS	2026-05-14 16:27:19.031106
82	23	SUCCESS	2026-05-14 16:29:39.145747
83	9	SUCCESS	2026-05-14 16:39:53.243495
84	9	SUCCESS	2026-05-14 16:40:47.921968
85	7	BANNED ACCOUNT LOGIN ATTEMPT	2026-05-14 16:41:09.740727
86	9	SUCCESS	2026-05-14 16:41:41.504623
87	7	SUCCESS	2026-05-14 16:41:57.693255
\.


--
-- TOC entry 5163 (class 0 OID 16532)
-- Dependencies: 244
-- Data for Name: moderation_notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.moderation_notifications (notification_id, content_type, message, is_read, created_at) FROM stdin;
1	REVIEW	New review submitted for: Sample	f	2026-05-14 14:57:34.135243
2	REVIEW	New review submitted for: Sample	f	2026-05-14 15:07:01.115099
3	DISCUSSION	New discussion submitted: Sample Discussion1	f	2026-05-14 15:34:29.461495
4	REVIEW	New review submitted for: Sample	f	2026-05-14 15:35:08.173817
5	REVIEW	New review submitted for: Sample	f	2026-05-14 15:41:55.900852
6	REVIEW	New review submitted for: Sample	f	2026-05-14 15:46:10.860704
7	DISCUSSION	New discussion submitted: Sample Discussion2	f	2026-05-14 15:46:47.987294
8	DISCUSSION	New discussion submitted: Sample Discussion3	f	2026-05-14 15:46:59.250411
\.


--
-- TOC entry 5147 (class 0 OID 16453)
-- Dependencies: 228
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payments (id, username, payment_method, amount, paid) FROM stdin;
1	testuser1	GCash	199.00	t
2	testuser2	GCash	199.00	t
3	readerFinal	GCash	299.00	t
\.


--
-- TOC entry 5145 (class 0 OID 16439)
-- Dependencies: 226
-- Data for Name: phone_verification; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.phone_verification (otp_id, user_id, otp_code, expiration_time, verified) FROM stdin;
\.


--
-- TOC entry 5151 (class 0 OID 16469)
-- Dependencies: 232
-- Data for Name: reading_progress; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reading_progress (id, username, book_title, current_page, total_pages, progress_percentage) FROM stdin;
1	testuser1	Java Programming	120	500	24.00
2	testuser2	Java Programming	120	500	24.00
3	readerFinal	Data Structures in Java	250	500	50.00
4	KDSF	Sample	13	14	92.86
5	KDSF	Sample	14	14	100.00
6	KDSF	Sample	13	14	92.86
7	KDSF	Sample	12	14	85.71
8	KDSF	Sample	13	14	92.86
9	KDSF	Sample	13	14	92.86
10	KDSF	Sample	10	14	71.43
11	KDSF	Sample	11	14	78.57
12	KDSF	Sample	10	14	71.43
13	KDSF	Sample	10	14	71.43
14	KDSF	Sample	10	14	71.43
15	KDSF	Sample	11	14	78.57
16	KDSF	Sample	10	14	71.43
17	KDSF	Sample	9	14	64.29
18	KDSF	Sample	8	14	57.14
19	KDSF	Sample	9	14	64.29
20	KDSF	Sample	10	14	71.43
21	KDSF	Sample	11	14	78.57
22	KDSF	Sample	10	14	71.43
23	KDSF	Sample	9	14	64.29
24	KDSF	Sample	8	14	57.14
\.


--
-- TOC entry 5161 (class 0 OID 16520)
-- Dependencies: 242
-- Data for Name: reviews; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reviews (review_id, username, book_title, rating, review_text, status, created_at) FROM stdin;
1	Tari	Sample	5	This is a test Review	APPROVED	2026-05-13 22:10:38.009284
2	Tari	Sample	5	Sample Review	APPROVED	2026-05-14 14:29:55.168598
3	Tari	Sample	5	Sample Review	APPROVED	2026-05-14 14:57:34.037866
4	KDSF	Sample	5	new review	APPROVED	2026-05-14 15:07:01.020336
5	mod1	Sample	5	testing sample if it conflicts with Discussion	APPROVED	2026-05-14 15:35:08.069809
6	mod1	Sample	5	testing from recent fix	APPROVED	2026-05-14 15:41:55.812727
7	mod1	Sample	5	flag test	FLAGGED	2026-05-14 15:46:10.750756
\.


--
-- TOC entry 5165 (class 0 OID 16544)
-- Dependencies: 246
-- Data for Name: role_invites; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.role_invites (invite_id, email, role, invite_code, status, created_at) FROM stdin;
1	katelyndawn.sf@gmail.com	ADMIN	INV-1778746821489	PENDING	2026-05-14 16:20:21.531318
2	adminseuiopwe@gmail.com	ADMIN	INV-1778746835222	PENDING	2026-05-14 16:20:35.268926
3	adminseuiopwe@gmail.com	ADMIN	INV-1778746911273	PENDING	2026-05-14 16:21:51.315655
4	katelyndawn.sf@gmail.com	ADMIN	INV-1778747253361	PENDING	2026-05-14 16:27:33.406555
\.


--
-- TOC entry 5149 (class 0 OID 16461)
-- Dependencies: 230
-- Data for Name: subscriptions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.subscriptions (id, username, plan_name, price, active) FROM stdin;
1	testuser1	Premium Monthly	199.00	t
2	testuser2	Premium Monthly	199.00	t
3	readerFinal	Premium Annual	999.00	t
\.


--
-- TOC entry 5157 (class 0 OID 16496)
-- Dependencies: 238
-- Data for Name: system_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.system_logs (log_id, username, action, log_time) FROM stdin;
1	testuser2	User registered	2026-05-11 18:45:38.634457
2	testuser2	User logged in successfully	2026-05-11 18:45:39.887749
3	testuser2	Payment completed	2026-05-11 18:45:41.813829
4	testuser2	Subscription to: Premium Monthly	2026-05-11 18:45:41.988375
5	readerFinal	User registered	2026-05-11 19:14:14.445123
6	adminFinal	User registered	2026-05-11 19:14:14.774244
7	librarianFinal	User registered	2026-05-11 19:14:15.103162
8	moderatorFinal	User registered	2026-05-11 19:14:15.355033
9	readerFinal	User logged in successfully	2026-05-11 19:14:16.329041
10	librarianFinal	Uploaded book: Data Structures in Java	2026-05-11 19:14:17.334793
11	moderatorFinal	Moderated book ID: 1 -> APPROVED	2026-05-11 19:14:17.730169
12	readerFinal	Payment completed	2026-05-11 19:14:17.91416
13	readerFinal	Subscription to: Premium Annual	2026-05-11 19:14:18.100292
14	KDSF	User registered	2026-05-13 15:37:53.83992
15	KDSF	User logged in successfully	2026-05-13 15:38:06.212477
16	librarian1	User logged in successfully	2026-05-13 15:47:29.964916
17	librarian1	User logged in successfully	2026-05-13 16:35:20.611877
18	librarian1	Uploaded book: Sample	2026-05-13 16:36:43.6003
19	KDSF	User logged in successfully	2026-05-13 16:39:08.40433
20	KDSF	User logged in successfully	2026-05-13 16:40:14.837516
21	KDSF	User logged in successfully	2026-05-13 16:46:45.513306
22	KDSF	User logged in successfully	2026-05-13 16:51:28.558013
23	KDSF	User logged in successfully	2026-05-13 16:55:10.96238
24	KDSF	User logged in successfully	2026-05-13 17:02:35.010743
25	KDSF	User logged in successfully	2026-05-13 17:16:04.60778
26	KDSF	User logged in successfully	2026-05-13 17:20:59.12268
27	KDSF	User logged in successfully	2026-05-13 17:24:49.509839
28	KDSF	User logged in successfully	2026-05-13 17:34:32.47662
29	KDSF	User logged in successfully	2026-05-13 17:41:30.627834
30	KDSF	User logged in successfully	2026-05-13 17:45:17.014487
31	librarian1	User logged in successfully	2026-05-13 17:50:19.335719
32	KDSF	User logged in successfully	2026-05-13 17:50:45.706351
33	KDSF	User logged in successfully	2026-05-13 18:02:32.845555
34	KDSF	User logged in successfully	2026-05-13 18:08:32.80392
35	KDSF	User logged in successfully	2026-05-13 18:08:56.726208
36	KDSF	User logged in successfully	2026-05-13 18:09:45.061852
37	KDSF	User logged in successfully	2026-05-13 18:12:29.184383
38	KDSF	User logged in successfully	2026-05-13 18:13:28.202084
39	KDSF	User logged in successfully	2026-05-13 18:15:07.662105
40	Tari	User registered	2026-05-13 19:12:11.353653
41	Tari	User logged in successfully	2026-05-13 19:28:21.980453
42	Tari	User registered	2026-05-13 19:47:51.249149
43	Tari	User logged in successfully	2026-05-13 19:48:08.164534
44	Tari	User logged in successfully	2026-05-13 20:12:46.091103
45	Tari	User logged in successfully	2026-05-13 20:53:00.589565
46	Tari	User logged in successfully	2026-05-13 20:53:19.479953
47	Tari	User logged in successfully	2026-05-13 20:54:32.055518
48	Tari	User logged in successfully	2026-05-13 21:12:45.839132
49	Tari	User logged in successfully	2026-05-13 21:13:23.957446
50	Tari	User logged in successfully	2026-05-13 21:13:47.817801
51	Tari	User logged in successfully	2026-05-13 21:16:58.259803
52	Tari	User logged in successfully	2026-05-13 21:18:16.943449
53	Tari	User logged in successfully	2026-05-13 21:28:44.639019
54	Tari	User logged in successfully	2026-05-13 21:35:21.743061
55	Tari	User logged in successfully	2026-05-13 21:47:12.36975
56	Tari	User logged in successfully	2026-05-13 22:09:39.08825
57	Tari	Reviewed book: Sample	2026-05-13 22:10:38.060031
58	admin1	User logged in successfully	2026-05-14 14:02:18.989179
59	Tari	User logged in successfully	2026-05-14 14:28:44.264835
60	Tari	Reviewed book: Sample	2026-05-14 14:29:55.212307
61	mod1	User logged in successfully	2026-05-14 14:30:31.669053
62	Tari	User logged in successfully	2026-05-14 14:56:24.627669
63	Tari	Reviewed book: Sample	2026-05-14 14:57:34.084094
64	mod1	User logged in successfully	2026-05-14 14:58:15.837582
65	KDSF	User logged in successfully	2026-05-14 15:06:38.586597
66	KDSF	Reviewed book: Sample	2026-05-14 15:07:01.06689
67	mod1	User logged in successfully	2026-05-14 15:07:52.688417
68	mod1	User logged in successfully	2026-05-14 15:09:46.657939
69	mod1	User logged in successfully	2026-05-14 15:17:19.215977
70	mod1	User logged in successfully	2026-05-14 15:24:55.728044
71	mod1	User logged in successfully	2026-05-14 15:33:28.268875
72	mod1	Created discussion: Sample Discussion1	2026-05-14 15:34:29.408063
73	mod1	Reviewed book: Sample	2026-05-14 15:35:08.121966
74	mod1	User logged in successfully	2026-05-14 15:41:15.378776
75	mod1	Reviewed book: Sample	2026-05-14 15:41:55.856756
76	mod1	User logged in successfully	2026-05-14 15:45:45.041461
77	mod1	Reviewed book: Sample	2026-05-14 15:46:10.804775
78	mod1	Created discussion: Sample Discussion2	2026-05-14 15:46:47.939987
79	mod1	Created discussion: Sample Discussion3	2026-05-14 15:46:59.197942
80	mod1	User logged in successfully	2026-05-14 15:50:23.686439
81	admin1	User logged in successfully	2026-05-14 15:51:58.776006
82	admin1	User logged in successfully	2026-05-14 16:15:01.632934
83	admin1	User logged in successfully	2026-05-14 16:19:29.05231
84	admin1	User logged in successfully	2026-05-14 16:26:15.768811
85	admin1	User logged in successfully	2026-05-14 16:27:19.10047
86	adminK	User registered	2026-05-14 16:29:26.846969
87	adminK	User logged in successfully	2026-05-14 16:29:39.187757
88	admin1	User logged in successfully	2026-05-14 16:39:53.313381
89	admin1	User logged in successfully	2026-05-14 16:40:47.982209
90	admin1	User logged in successfully	2026-05-14 16:41:41.548211
91	mod1	User logged in successfully	2026-05-14 16:41:57.736837
\.


--
-- TOC entry 5139 (class 0 OID 16389)
-- Dependencies: 220
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (user_id, username, password, email, phone_number, role, attempts, lock_time, is_verified, created_at, two_factor_enabled, account_status) FROM stdin;
22	Tari	tari	t5ri.rey@gmail.com	\N	READER	0	0	t	2026-05-13 19:47:51.153791	t	ACTIVE
19	KDSF	123	kdsf@gmail.com	09012310108	READER	0	0	t	2026-05-13 15:37:53.726345	f	ACTIVE
10	librarian1	libpass	librarian@gmail.com	09111111111	LIBRARIAN	0	0	t	2026-05-11 18:20:35.370885	f	ACTIVE
23	adminK	adminK	katelyndawn.sf@gmail.com	\N	ADMIN	0	0	t	2026-05-14 16:29:26.776273	f	ACTIVE
9	admin1	adminpass	admin@gmail.com	09987654321	ADMIN	0	0	t	2026-05-11 18:20:35.296171	f	ACTIVE
7	mod1	modpass	mod@gmail.com	09222222222	CONTENT_MODERATOR	0	0	t	2026-05-01 10:21:38.100898	f	ACTIVE
\.


--
-- TOC entry 5185 (class 0 OID 0)
-- Dependencies: 233
-- Name: bookmarks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.bookmarks_id_seq', 9, true);


--
-- TOC entry 5186 (class 0 OID 0)
-- Dependencies: 235
-- Name: books_book_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.books_book_id_seq', 3, true);


--
-- TOC entry 5187 (class 0 OID 0)
-- Dependencies: 239
-- Name: discussions_discussion_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.discussions_discussion_id_seq', 3, true);


--
-- TOC entry 5188 (class 0 OID 0)
-- Dependencies: 223
-- Name: email_verification_verification_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.email_verification_verification_id_seq', 1, false);


--
-- TOC entry 5189 (class 0 OID 0)
-- Dependencies: 221
-- Name: login_activity_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.login_activity_log_id_seq', 87, true);


--
-- TOC entry 5190 (class 0 OID 0)
-- Dependencies: 243
-- Name: moderation_notifications_notification_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.moderation_notifications_notification_id_seq', 8, true);


--
-- TOC entry 5191 (class 0 OID 0)
-- Dependencies: 227
-- Name: payments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payments_id_seq', 3, true);


--
-- TOC entry 5192 (class 0 OID 0)
-- Dependencies: 225
-- Name: phone_verification_otp_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.phone_verification_otp_id_seq', 1, false);


--
-- TOC entry 5193 (class 0 OID 0)
-- Dependencies: 231
-- Name: reading_progress_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reading_progress_id_seq', 24, true);


--
-- TOC entry 5194 (class 0 OID 0)
-- Dependencies: 241
-- Name: reviews_review_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reviews_review_id_seq', 7, true);


--
-- TOC entry 5195 (class 0 OID 0)
-- Dependencies: 245
-- Name: role_invites_invite_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.role_invites_invite_id_seq', 4, true);


--
-- TOC entry 5196 (class 0 OID 0)
-- Dependencies: 229
-- Name: subscriptions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.subscriptions_id_seq', 3, true);


--
-- TOC entry 5197 (class 0 OID 0)
-- Dependencies: 237
-- Name: system_logs_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.system_logs_log_id_seq', 91, true);


--
-- TOC entry 5198 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_user_id_seq', 23, true);


--
-- TOC entry 4973 (class 2606 OID 16483)
-- Name: bookmarks bookmarks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bookmarks
    ADD CONSTRAINT bookmarks_pkey PRIMARY KEY (id);


--
-- TOC entry 4975 (class 2606 OID 16493)
-- Name: books books_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_pkey PRIMARY KEY (book_id);


--
-- TOC entry 4979 (class 2606 OID 16518)
-- Name: discussions discussions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discussions
    ADD CONSTRAINT discussions_pkey PRIMARY KEY (discussion_id);


--
-- TOC entry 4963 (class 2606 OID 16432)
-- Name: email_verification email_verification_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.email_verification
    ADD CONSTRAINT email_verification_pkey PRIMARY KEY (verification_id);


--
-- TOC entry 4961 (class 2606 OID 16417)
-- Name: login_activity login_activity_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.login_activity
    ADD CONSTRAINT login_activity_pkey PRIMARY KEY (log_id);


--
-- TOC entry 4983 (class 2606 OID 16542)
-- Name: moderation_notifications moderation_notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moderation_notifications
    ADD CONSTRAINT moderation_notifications_pkey PRIMARY KEY (notification_id);


--
-- TOC entry 4967 (class 2606 OID 16459)
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (id);


--
-- TOC entry 4965 (class 2606 OID 16446)
-- Name: phone_verification phone_verification_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.phone_verification
    ADD CONSTRAINT phone_verification_pkey PRIMARY KEY (otp_id);


--
-- TOC entry 4971 (class 2606 OID 16475)
-- Name: reading_progress reading_progress_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reading_progress
    ADD CONSTRAINT reading_progress_pkey PRIMARY KEY (id);


--
-- TOC entry 4981 (class 2606 OID 16530)
-- Name: reviews reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (review_id);


--
-- TOC entry 4985 (class 2606 OID 16557)
-- Name: role_invites role_invites_invite_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_invites
    ADD CONSTRAINT role_invites_invite_code_key UNIQUE (invite_code);


--
-- TOC entry 4987 (class 2606 OID 16555)
-- Name: role_invites role_invites_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_invites
    ADD CONSTRAINT role_invites_pkey PRIMARY KEY (invite_id);


--
-- TOC entry 4969 (class 2606 OID 16467)
-- Name: subscriptions subscriptions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subscriptions
    ADD CONSTRAINT subscriptions_pkey PRIMARY KEY (id);


--
-- TOC entry 4977 (class 2606 OID 16505)
-- Name: system_logs system_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.system_logs
    ADD CONSTRAINT system_logs_pkey PRIMARY KEY (log_id);


--
-- TOC entry 4955 (class 2606 OID 16407)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 4957 (class 2606 OID 16403)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 4959 (class 2606 OID 16405)
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- TOC entry 4989 (class 2606 OID 16433)
-- Name: email_verification email_verification_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.email_verification
    ADD CONSTRAINT email_verification_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 4988 (class 2606 OID 16418)
-- Name: login_activity login_activity_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.login_activity
    ADD CONSTRAINT login_activity_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 4990 (class 2606 OID 16447)
-- Name: phone_verification phone_verification_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.phone_verification
    ADD CONSTRAINT phone_verification_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


-- Completed on 2026-05-14 16:47:10

--
-- PostgreSQL database dump complete
--

\unrestrict Dnhzze4XpqFKIJrNCoaP4NVnwHceaiFSW3zyuSP5mINmn7VLUjFfKyNiEvHiOkz

