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

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

-- *not* creating schema, since initdb creates it


--
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA public;


--
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: absences; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.absences (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    start_at date,
    end_at date,
    name character varying,
    comment character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.absences ALTER COLUMN id SET (pg_attver=24562536);
ALTER TABLE ONLY public.absences ALTER COLUMN user_id SET (pg_attver=24562536);
ALTER TABLE ONLY public.absences ALTER COLUMN start_at SET (pg_attver=24562536);
ALTER TABLE ONLY public.absences ALTER COLUMN end_at SET (pg_attver=24562536);
ALTER TABLE ONLY public.absences ALTER COLUMN name SET (pg_attver=24562536);
ALTER TABLE ONLY public.absences ALTER COLUMN comment SET (pg_attver=24562536);
ALTER TABLE ONLY public.absences ALTER COLUMN created_at SET (pg_attver=24562536);
ALTER TABLE ONLY public.absences ALTER COLUMN updated_at SET (pg_attver=24562536);


--
-- Name: absences_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.absences_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: absences_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.absences_id_seq OWNED BY public.absences.id;


--
-- Name: action_text_rich_texts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.action_text_rich_texts (
    id bigint NOT NULL,
    name character varying NOT NULL,
    body text,
    record_type character varying NOT NULL,
    record_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.action_text_rich_texts ALTER COLUMN id SET (pg_attver=24594416);
ALTER TABLE ONLY public.action_text_rich_texts ALTER COLUMN name SET (pg_attver=24594416);
ALTER TABLE ONLY public.action_text_rich_texts ALTER COLUMN body SET (pg_attver=24594416);
ALTER TABLE ONLY public.action_text_rich_texts ALTER COLUMN record_type SET (pg_attver=24594416);
ALTER TABLE ONLY public.action_text_rich_texts ALTER COLUMN record_id SET (pg_attver=24594416);
ALTER TABLE ONLY public.action_text_rich_texts ALTER COLUMN created_at SET (pg_attver=24594416);
ALTER TABLE ONLY public.action_text_rich_texts ALTER COLUMN updated_at SET (pg_attver=24594416);


--
-- Name: action_text_rich_texts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.action_text_rich_texts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: action_text_rich_texts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.action_text_rich_texts_id_seq OWNED BY public.action_text_rich_texts.id;


--
-- Name: active_admin_comments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.active_admin_comments (
    id integer NOT NULL,
    namespace character varying(255),
    body text,
    resource_id character varying(255) NOT NULL,
    resource_type character varying(255) NOT NULL,
    author_id integer,
    author_type character varying(255),
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);
ALTER TABLE ONLY public.active_admin_comments ALTER COLUMN id SET (pg_attver=24612768);
ALTER TABLE ONLY public.active_admin_comments ALTER COLUMN namespace SET (pg_attver=24612768);
ALTER TABLE ONLY public.active_admin_comments ALTER COLUMN body SET (pg_attver=24612768);
ALTER TABLE ONLY public.active_admin_comments ALTER COLUMN resource_id SET (pg_attver=24612768);
ALTER TABLE ONLY public.active_admin_comments ALTER COLUMN resource_type SET (pg_attver=24612768);
ALTER TABLE ONLY public.active_admin_comments ALTER COLUMN author_id SET (pg_attver=24612768);
ALTER TABLE ONLY public.active_admin_comments ALTER COLUMN author_type SET (pg_attver=24612768);
ALTER TABLE ONLY public.active_admin_comments ALTER COLUMN created_at SET (pg_attver=24612768);
ALTER TABLE ONLY public.active_admin_comments ALTER COLUMN updated_at SET (pg_attver=24612768);


--
-- Name: active_admin_comments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.active_admin_comments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: active_admin_comments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.active_admin_comments_id_seq OWNED BY public.active_admin_comments.id;


--
-- Name: active_storage_attachments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.active_storage_attachments (
    id bigint NOT NULL,
    name character varying NOT NULL,
    record_type character varying NOT NULL,
    record_id bigint NOT NULL,
    blob_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN id SET (pg_attver=24638520);
ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN name SET (pg_attver=24638520);
ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN record_type SET (pg_attver=24638520);
ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN record_id SET (pg_attver=24638520);
ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN blob_id SET (pg_attver=24638520);
ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN created_at SET (pg_attver=24638520);


--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.active_storage_attachments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.active_storage_attachments_id_seq OWNED BY public.active_storage_attachments.id;


--
-- Name: active_storage_blobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.active_storage_blobs (
    id bigint NOT NULL,
    key character varying NOT NULL,
    filename character varying NOT NULL,
    content_type character varying,
    metadata text,
    service_name character varying NOT NULL,
    byte_size bigint NOT NULL,
    checksum character varying,
    created_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN id SET (pg_attver=24655408);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN key SET (pg_attver=24655408);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN filename SET (pg_attver=24655408);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN content_type SET (pg_attver=24655408);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN metadata SET (pg_attver=24655408);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN service_name SET (pg_attver=24655408);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN byte_size SET (pg_attver=24655408);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN checksum SET (pg_attver=24655408);
ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN created_at SET (pg_attver=24655408);


--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.active_storage_blobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.active_storage_blobs_id_seq OWNED BY public.active_storage_blobs.id;


--
-- Name: active_storage_variant_records; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.active_storage_variant_records (
    id bigint NOT NULL,
    blob_id bigint NOT NULL,
    variation_digest character varying NOT NULL
);
ALTER TABLE ONLY public.active_storage_variant_records ALTER COLUMN id SET (pg_attver=24681288);
ALTER TABLE ONLY public.active_storage_variant_records ALTER COLUMN blob_id SET (pg_attver=24681288);
ALTER TABLE ONLY public.active_storage_variant_records ALTER COLUMN variation_digest SET (pg_attver=24681288);


--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.active_storage_variant_records_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.active_storage_variant_records_id_seq OWNED BY public.active_storage_variant_records.id;


--
-- Name: ar_internal_metadata; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ar_internal_metadata (
    key character varying NOT NULL,
    value character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);
ALTER TABLE ONLY public.ar_internal_metadata ALTER COLUMN key SET (pg_attver=24697216);
ALTER TABLE ONLY public.ar_internal_metadata ALTER COLUMN value SET (pg_attver=24697216);
ALTER TABLE ONLY public.ar_internal_metadata ALTER COLUMN created_at SET (pg_attver=24697216);
ALTER TABLE ONLY public.ar_internal_metadata ALTER COLUMN updated_at SET (pg_attver=24697216);


--
-- Name: blocked_addresses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.blocked_addresses (
    id bigint NOT NULL,
    email character varying NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.blocked_addresses ALTER COLUMN id SET (pg_attver=24713736);
ALTER TABLE ONLY public.blocked_addresses ALTER COLUMN email SET (pg_attver=24713736);
ALTER TABLE ONLY public.blocked_addresses ALTER COLUMN created_at SET (pg_attver=24713736);
ALTER TABLE ONLY public.blocked_addresses ALTER COLUMN updated_at SET (pg_attver=24713736);


--
-- Name: blocked_addresses_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.blocked_addresses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: blocked_addresses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.blocked_addresses_id_seq OWNED BY public.blocked_addresses.id;


--
-- Name: burns; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.burns (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    championship_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.burns ALTER COLUMN id SET (pg_attver=24729832);
ALTER TABLE ONLY public.burns ALTER COLUMN user_id SET (pg_attver=24729832);
ALTER TABLE ONLY public.burns ALTER COLUMN championship_id SET (pg_attver=24729832);
ALTER TABLE ONLY public.burns ALTER COLUMN created_at SET (pg_attver=24729832);
ALTER TABLE ONLY public.burns ALTER COLUMN updated_at SET (pg_attver=24729832);


--
-- Name: burns_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.burns_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: burns_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.burns_id_seq OWNED BY public.burns.id;


--
-- Name: calendars; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.calendars (
    id bigint NOT NULL,
    season_id bigint NOT NULL,
    name character varying NOT NULL,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);
ALTER TABLE ONLY public.calendars ALTER COLUMN id SET (pg_attver=24740040);
ALTER TABLE ONLY public.calendars ALTER COLUMN season_id SET (pg_attver=24740040);
ALTER TABLE ONLY public.calendars ALTER COLUMN name SET (pg_attver=24740040);
ALTER TABLE ONLY public.calendars ALTER COLUMN created_at SET (pg_attver=24740040);
ALTER TABLE ONLY public.calendars ALTER COLUMN updated_at SET (pg_attver=24740040);


--
-- Name: calendars_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.calendars_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: calendars_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.calendars_id_seq OWNED BY public.calendars.id;


--
-- Name: championship_group_championships; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.championship_group_championships (
    id bigint NOT NULL,
    championship_id bigint NOT NULL,
    championship_group_id bigint NOT NULL,
    index integer NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.championship_group_championships ALTER COLUMN id SET (pg_attver=24756608);
ALTER TABLE ONLY public.championship_group_championships ALTER COLUMN championship_id SET (pg_attver=24756608);
ALTER TABLE ONLY public.championship_group_championships ALTER COLUMN championship_group_id SET (pg_attver=24756608);
ALTER TABLE ONLY public.championship_group_championships ALTER COLUMN index SET (pg_attver=24756608);
ALTER TABLE ONLY public.championship_group_championships ALTER COLUMN created_at SET (pg_attver=24756608);
ALTER TABLE ONLY public.championship_group_championships ALTER COLUMN updated_at SET (pg_attver=24756608);


--
-- Name: championship_group_championships_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.championship_group_championships_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: championship_group_championships_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.championship_group_championships_id_seq OWNED BY public.championship_group_championships.id;


--
-- Name: championship_groups; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.championship_groups (
    id bigint NOT NULL,
    name character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.championship_groups ALTER COLUMN id SET (pg_attver=24768600);
ALTER TABLE ONLY public.championship_groups ALTER COLUMN name SET (pg_attver=24768600);
ALTER TABLE ONLY public.championship_groups ALTER COLUMN created_at SET (pg_attver=24768600);
ALTER TABLE ONLY public.championship_groups ALTER COLUMN updated_at SET (pg_attver=24768600);


--
-- Name: championship_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.championship_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: championship_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.championship_groups_id_seq OWNED BY public.championship_groups.id;


--
-- Name: championships; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.championships (
    id integer NOT NULL,
    season_id integer NOT NULL,
    name character varying(255) NOT NULL,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    calendar_id bigint,
    ffhb_key character varying,
    competition_key character varying
);
ALTER TABLE ONLY public.championships ALTER COLUMN id SET (pg_attver=24790592);
ALTER TABLE ONLY public.championships ALTER COLUMN season_id SET (pg_attver=24790592);
ALTER TABLE ONLY public.championships ALTER COLUMN name SET (pg_attver=24790592);
ALTER TABLE ONLY public.championships ALTER COLUMN created_at SET (pg_attver=24790592);
ALTER TABLE ONLY public.championships ALTER COLUMN updated_at SET (pg_attver=24790592);
ALTER TABLE ONLY public.championships ALTER COLUMN calendar_id SET (pg_attver=24790592);
ALTER TABLE ONLY public.championships ALTER COLUMN ffhb_key SET (pg_attver=24790592);
ALTER TABLE ONLY public.championships ALTER COLUMN competition_key SET (pg_attver=24790592);


--
-- Name: championships_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.championships_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: championships_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.championships_id_seq OWNED BY public.championships.id;


--
-- Name: channels; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.channels (
    id bigint NOT NULL,
    section_id bigint NOT NULL,
    name character varying,
    private boolean,
    system boolean,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.channels ALTER COLUMN id SET (pg_attver=24808128);
ALTER TABLE ONLY public.channels ALTER COLUMN section_id SET (pg_attver=24808128);
ALTER TABLE ONLY public.channels ALTER COLUMN name SET (pg_attver=24808128);
ALTER TABLE ONLY public.channels ALTER COLUMN private SET (pg_attver=24808128);
ALTER TABLE ONLY public.channels ALTER COLUMN system SET (pg_attver=24808128);
ALTER TABLE ONLY public.channels ALTER COLUMN created_at SET (pg_attver=24808128);
ALTER TABLE ONLY public.channels ALTER COLUMN updated_at SET (pg_attver=24808128);


--
-- Name: channels_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.channels_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: channels_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.channels_id_seq OWNED BY public.channels.id;


--
-- Name: club_admin_roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.club_admin_roles (
    id integer NOT NULL,
    club_id integer NOT NULL,
    user_id integer NOT NULL,
    name character varying(255) NOT NULL,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);
ALTER TABLE ONLY public.club_admin_roles ALTER COLUMN id SET (pg_attver=24825448);
ALTER TABLE ONLY public.club_admin_roles ALTER COLUMN club_id SET (pg_attver=24825448);
ALTER TABLE ONLY public.club_admin_roles ALTER COLUMN user_id SET (pg_attver=24825448);
ALTER TABLE ONLY public.club_admin_roles ALTER COLUMN name SET (pg_attver=24825448);
ALTER TABLE ONLY public.club_admin_roles ALTER COLUMN created_at SET (pg_attver=24825448);
ALTER TABLE ONLY public.club_admin_roles ALTER COLUMN updated_at SET (pg_attver=24825448);


--
-- Name: club_admin_roles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.club_admin_roles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: club_admin_roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.club_admin_roles_id_seq OWNED BY public.club_admin_roles.id;


--
-- Name: club_announcements; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.club_announcements (
    id bigint NOT NULL,
    author_id bigint,
    title character varying NOT NULL,
    body text NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.club_announcements ALTER COLUMN id SET (pg_attver=24835872);
ALTER TABLE ONLY public.club_announcements ALTER COLUMN author_id SET (pg_attver=24835872);
ALTER TABLE ONLY public.club_announcements ALTER COLUMN title SET (pg_attver=24835872);
ALTER TABLE ONLY public.club_announcements ALTER COLUMN body SET (pg_attver=24835872);
ALTER TABLE ONLY public.club_announcements ALTER COLUMN created_at SET (pg_attver=24835872);
ALTER TABLE ONLY public.club_announcements ALTER COLUMN updated_at SET (pg_attver=24835872);


--
-- Name: club_announcements_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.club_announcements_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: club_announcements_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.club_announcements_id_seq OWNED BY public.club_announcements.id;


--
-- Name: club_documents; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.club_documents (
    id bigint NOT NULL,
    document_folder_id bigint,
    uploaded_by_id bigint,
    title character varying NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.club_documents ALTER COLUMN id SET (pg_attver=24864408);
ALTER TABLE ONLY public.club_documents ALTER COLUMN document_folder_id SET (pg_attver=24864408);
ALTER TABLE ONLY public.club_documents ALTER COLUMN uploaded_by_id SET (pg_attver=24864408);
ALTER TABLE ONLY public.club_documents ALTER COLUMN title SET (pg_attver=24864408);
ALTER TABLE ONLY public.club_documents ALTER COLUMN created_at SET (pg_attver=24864408);
ALTER TABLE ONLY public.club_documents ALTER COLUMN updated_at SET (pg_attver=24864408);


--
-- Name: club_documents_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.club_documents_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: club_documents_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.club_documents_id_seq OWNED BY public.club_documents.id;


--
-- Name: club_events; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.club_events (
    id bigint NOT NULL,
    author_id bigint,
    title character varying NOT NULL,
    description text,
    category character varying,
    location character varying,
    starts_at timestamp(6) without time zone NOT NULL,
    ends_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.club_events ALTER COLUMN id SET (pg_attver=24881216);
ALTER TABLE ONLY public.club_events ALTER COLUMN author_id SET (pg_attver=24881216);
ALTER TABLE ONLY public.club_events ALTER COLUMN title SET (pg_attver=24881216);
ALTER TABLE ONLY public.club_events ALTER COLUMN description SET (pg_attver=24881216);
ALTER TABLE ONLY public.club_events ALTER COLUMN category SET (pg_attver=24881216);
ALTER TABLE ONLY public.club_events ALTER COLUMN location SET (pg_attver=24881216);
ALTER TABLE ONLY public.club_events ALTER COLUMN starts_at SET (pg_attver=24881216);
ALTER TABLE ONLY public.club_events ALTER COLUMN ends_at SET (pg_attver=24881216);
ALTER TABLE ONLY public.club_events ALTER COLUMN created_at SET (pg_attver=24881216);
ALTER TABLE ONLY public.club_events ALTER COLUMN updated_at SET (pg_attver=24881216);


--
-- Name: club_events_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.club_events_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: club_events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.club_events_id_seq OWNED BY public.club_events.id;


--
-- Name: clubs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.clubs (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);
ALTER TABLE ONLY public.clubs ALTER COLUMN id SET (pg_attver=24899416);
ALTER TABLE ONLY public.clubs ALTER COLUMN name SET (pg_attver=24899416);
ALTER TABLE ONLY public.clubs ALTER COLUMN created_at SET (pg_attver=24899416);
ALTER TABLE ONLY public.clubs ALTER COLUMN updated_at SET (pg_attver=24899416);


--
-- Name: clubs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.clubs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: clubs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.clubs_id_seq OWNED BY public.clubs.id;


--
-- Name: contact_messages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.contact_messages (
    id bigint NOT NULL,
    first_name character varying,
    last_name character varying,
    email character varying NOT NULL,
    subject character varying NOT NULL,
    body text NOT NULL,
    handled_at timestamp(6) without time zone,
    handled_by_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.contact_messages ALTER COLUMN id SET (pg_attver=24909208);
ALTER TABLE ONLY public.contact_messages ALTER COLUMN first_name SET (pg_attver=24909208);
ALTER TABLE ONLY public.contact_messages ALTER COLUMN last_name SET (pg_attver=24909208);
ALTER TABLE ONLY public.contact_messages ALTER COLUMN email SET (pg_attver=24909208);
ALTER TABLE ONLY public.contact_messages ALTER COLUMN subject SET (pg_attver=24909208);
ALTER TABLE ONLY public.contact_messages ALTER COLUMN body SET (pg_attver=24909208);
ALTER TABLE ONLY public.contact_messages ALTER COLUMN handled_at SET (pg_attver=24909208);
ALTER TABLE ONLY public.contact_messages ALTER COLUMN handled_by_id SET (pg_attver=24909208);
ALTER TABLE ONLY public.contact_messages ALTER COLUMN created_at SET (pg_attver=24909208);
ALTER TABLE ONLY public.contact_messages ALTER COLUMN updated_at SET (pg_attver=24909208);


--
-- Name: contact_messages_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.contact_messages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: contact_messages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.contact_messages_id_seq OWNED BY public.contact_messages.id;


--
-- Name: days; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.days (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    period_start_date date,
    period_end_date date,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    calendar_id bigint,
    selection_hidden boolean DEFAULT false NOT NULL
);
ALTER TABLE ONLY public.days ALTER COLUMN id SET (pg_attver=24928400);
ALTER TABLE ONLY public.days ALTER COLUMN name SET (pg_attver=24928400);
ALTER TABLE ONLY public.days ALTER COLUMN period_start_date SET (pg_attver=24928400);
ALTER TABLE ONLY public.days ALTER COLUMN period_end_date SET (pg_attver=24928400);
ALTER TABLE ONLY public.days ALTER COLUMN created_at SET (pg_attver=24928400);
ALTER TABLE ONLY public.days ALTER COLUMN updated_at SET (pg_attver=24928400);
ALTER TABLE ONLY public.days ALTER COLUMN calendar_id SET (pg_attver=24928400);
ALTER TABLE ONLY public.days ALTER COLUMN selection_hidden SET (pg_attver=24928400);


--
-- Name: days_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.days_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: days_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.days_id_seq OWNED BY public.days.id;


--
-- Name: document_folders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.document_folders (
    id bigint NOT NULL,
    name character varying NOT NULL,
    private boolean DEFAULT false NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.document_folders ALTER COLUMN id SET (pg_attver=24942440);
ALTER TABLE ONLY public.document_folders ALTER COLUMN name SET (pg_attver=24942440);
ALTER TABLE ONLY public.document_folders ALTER COLUMN private SET (pg_attver=24942440);
ALTER TABLE ONLY public.document_folders ALTER COLUMN created_at SET (pg_attver=24942440);
ALTER TABLE ONLY public.document_folders ALTER COLUMN updated_at SET (pg_attver=24942440);


--
-- Name: document_folders_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.document_folders_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: document_folders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.document_folders_id_seq OWNED BY public.document_folders.id;


--
-- Name: duty_tasks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.duty_tasks (
    id bigint NOT NULL,
    name character varying NOT NULL,
    user_id bigint NOT NULL,
    realised_at timestamp without time zone,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    weight integer DEFAULT 0 NOT NULL,
    key character varying,
    club_id bigint NOT NULL
);
ALTER TABLE ONLY public.duty_tasks ALTER COLUMN id SET (pg_attver=24968032);
ALTER TABLE ONLY public.duty_tasks ALTER COLUMN name SET (pg_attver=24968032);
ALTER TABLE ONLY public.duty_tasks ALTER COLUMN user_id SET (pg_attver=24968032);
ALTER TABLE ONLY public.duty_tasks ALTER COLUMN realised_at SET (pg_attver=24968032);
ALTER TABLE ONLY public.duty_tasks ALTER COLUMN created_at SET (pg_attver=24968032);
ALTER TABLE ONLY public.duty_tasks ALTER COLUMN updated_at SET (pg_attver=24968032);
ALTER TABLE ONLY public.duty_tasks ALTER COLUMN weight SET (pg_attver=24968032);
ALTER TABLE ONLY public.duty_tasks ALTER COLUMN key SET (pg_attver=24968032);
ALTER TABLE ONLY public.duty_tasks ALTER COLUMN club_id SET (pg_attver=24968032);


--
-- Name: duty_tasks_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.duty_tasks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: duty_tasks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.duty_tasks_id_seq OWNED BY public.duty_tasks.id;


--
-- Name: enrolled_team_championships; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.enrolled_team_championships (
    id integer NOT NULL,
    team_id integer,
    championship_id integer,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    enrolled_name character varying,
    ffhb_team_id character varying
);
ALTER TABLE ONLY public.enrolled_team_championships ALTER COLUMN id SET (pg_attver=24987488);
ALTER TABLE ONLY public.enrolled_team_championships ALTER COLUMN team_id SET (pg_attver=24987488);
ALTER TABLE ONLY public.enrolled_team_championships ALTER COLUMN championship_id SET (pg_attver=24987488);
ALTER TABLE ONLY public.enrolled_team_championships ALTER COLUMN created_at SET (pg_attver=24987488);
ALTER TABLE ONLY public.enrolled_team_championships ALTER COLUMN updated_at SET (pg_attver=24987488);
ALTER TABLE ONLY public.enrolled_team_championships ALTER COLUMN enrolled_name SET (pg_attver=24987488);
ALTER TABLE ONLY public.enrolled_team_championships ALTER COLUMN ffhb_team_id SET (pg_attver=24987488);


--
-- Name: enrolled_team_championships_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.enrolled_team_championships_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: enrolled_team_championships_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.enrolled_team_championships_id_seq OWNED BY public.enrolled_team_championships.id;


--
-- Name: group_memberships; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.group_memberships (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    group_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.group_memberships ALTER COLUMN id SET (pg_attver=25004672);
ALTER TABLE ONLY public.group_memberships ALTER COLUMN user_id SET (pg_attver=25004672);
ALTER TABLE ONLY public.group_memberships ALTER COLUMN group_id SET (pg_attver=25004672);
ALTER TABLE ONLY public.group_memberships ALTER COLUMN created_at SET (pg_attver=25004672);
ALTER TABLE ONLY public.group_memberships ALTER COLUMN updated_at SET (pg_attver=25004672);


--
-- Name: group_memberships_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.group_memberships_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: group_memberships_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.group_memberships_id_seq OWNED BY public.group_memberships.id;


--
-- Name: group_trainings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.group_trainings (
    id bigint NOT NULL,
    group_id bigint NOT NULL,
    training_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.group_trainings ALTER COLUMN id SET (pg_attver=25014800);
ALTER TABLE ONLY public.group_trainings ALTER COLUMN group_id SET (pg_attver=25014800);
ALTER TABLE ONLY public.group_trainings ALTER COLUMN training_id SET (pg_attver=25014800);
ALTER TABLE ONLY public.group_trainings ALTER COLUMN created_at SET (pg_attver=25014800);
ALTER TABLE ONLY public.group_trainings ALTER COLUMN updated_at SET (pg_attver=25014800);


--
-- Name: group_trainings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.group_trainings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: group_trainings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.group_trainings_id_seq OWNED BY public.group_trainings.id;


--
-- Name: groups; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.groups (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    section_id integer,
    description character varying(255),
    color character varying(255),
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    system boolean DEFAULT false NOT NULL,
    role character varying(255),
    season_id integer
);
ALTER TABLE ONLY public.groups ALTER COLUMN id SET (pg_attver=25024856);
ALTER TABLE ONLY public.groups ALTER COLUMN name SET (pg_attver=25024856);
ALTER TABLE ONLY public.groups ALTER COLUMN section_id SET (pg_attver=25024856);
ALTER TABLE ONLY public.groups ALTER COLUMN description SET (pg_attver=25024856);
ALTER TABLE ONLY public.groups ALTER COLUMN color SET (pg_attver=25024856);
ALTER TABLE ONLY public.groups ALTER COLUMN created_at SET (pg_attver=25024856);
ALTER TABLE ONLY public.groups ALTER COLUMN updated_at SET (pg_attver=25024856);
ALTER TABLE ONLY public.groups ALTER COLUMN system SET (pg_attver=25024856);
ALTER TABLE ONLY public.groups ALTER COLUMN role SET (pg_attver=25024856);
ALTER TABLE ONLY public.groups ALTER COLUMN season_id SET (pg_attver=25024856);


--
-- Name: groups_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: groups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.groups_id_seq OWNED BY public.groups.id;


--
-- Name: groups_trainings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.groups_trainings (
    training_id integer NOT NULL,
    group_id integer NOT NULL
);
ALTER TABLE ONLY public.groups_trainings ALTER COLUMN training_id SET (pg_attver=25044240);
ALTER TABLE ONLY public.groups_trainings ALTER COLUMN group_id SET (pg_attver=25044240);


--
-- Name: groups_users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.groups_users (
    user_id integer NOT NULL,
    group_id integer NOT NULL
);
ALTER TABLE ONLY public.groups_users ALTER COLUMN user_id SET (pg_attver=25048936);
ALTER TABLE ONLY public.groups_users ALTER COLUMN group_id SET (pg_attver=25048936);


--
-- Name: locations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.locations (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    address text,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    ffhb_id character varying
);
ALTER TABLE ONLY public.locations ALTER COLUMN id SET (pg_attver=25053632);
ALTER TABLE ONLY public.locations ALTER COLUMN name SET (pg_attver=25053632);
ALTER TABLE ONLY public.locations ALTER COLUMN address SET (pg_attver=25053632);
ALTER TABLE ONLY public.locations ALTER COLUMN created_at SET (pg_attver=25053632);
ALTER TABLE ONLY public.locations ALTER COLUMN updated_at SET (pg_attver=25053632);
ALTER TABLE ONLY public.locations ALTER COLUMN ffhb_id SET (pg_attver=25053632);


--
-- Name: locations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.locations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: locations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.locations_id_seq OWNED BY public.locations.id;


--
-- Name: match_availabilities; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.match_availabilities (
    id integer NOT NULL,
    match_id integer NOT NULL,
    user_id integer NOT NULL,
    available boolean DEFAULT false NOT NULL,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);
ALTER TABLE ONLY public.match_availabilities ALTER COLUMN id SET (pg_attver=25071400);
ALTER TABLE ONLY public.match_availabilities ALTER COLUMN match_id SET (pg_attver=25071400);
ALTER TABLE ONLY public.match_availabilities ALTER COLUMN user_id SET (pg_attver=25071400);
ALTER TABLE ONLY public.match_availabilities ALTER COLUMN available SET (pg_attver=25071400);
ALTER TABLE ONLY public.match_availabilities ALTER COLUMN created_at SET (pg_attver=25071400);
ALTER TABLE ONLY public.match_availabilities ALTER COLUMN updated_at SET (pg_attver=25071400);


--
-- Name: match_availabilities_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.match_availabilities_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: match_availabilities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.match_availabilities_id_seq OWNED BY public.match_availabilities.id;


--
-- Name: match_invitations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.match_invitations (
    id bigint NOT NULL,
    match_id bigint NOT NULL,
    user_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.match_invitations ALTER COLUMN id SET (pg_attver=25082552);
ALTER TABLE ONLY public.match_invitations ALTER COLUMN match_id SET (pg_attver=25082552);
ALTER TABLE ONLY public.match_invitations ALTER COLUMN user_id SET (pg_attver=25082552);
ALTER TABLE ONLY public.match_invitations ALTER COLUMN created_at SET (pg_attver=25082552);
ALTER TABLE ONLY public.match_invitations ALTER COLUMN updated_at SET (pg_attver=25082552);


--
-- Name: match_invitations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.match_invitations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: match_invitations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.match_invitations_id_seq OWNED BY public.match_invitations.id;


--
-- Name: match_selections; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.match_selections (
    id integer NOT NULL,
    match_id integer NOT NULL,
    team_id integer NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);
ALTER TABLE ONLY public.match_selections ALTER COLUMN id SET (pg_attver=25092768);
ALTER TABLE ONLY public.match_selections ALTER COLUMN match_id SET (pg_attver=25092768);
ALTER TABLE ONLY public.match_selections ALTER COLUMN team_id SET (pg_attver=25092768);
ALTER TABLE ONLY public.match_selections ALTER COLUMN user_id SET (pg_attver=25092768);
ALTER TABLE ONLY public.match_selections ALTER COLUMN created_at SET (pg_attver=25092768);
ALTER TABLE ONLY public.match_selections ALTER COLUMN updated_at SET (pg_attver=25092768);


--
-- Name: match_selections_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.match_selections_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: match_selections_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.match_selections_id_seq OWNED BY public.match_selections.id;


--
-- Name: matches; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.matches (
    id integer NOT NULL,
    championship_id integer,
    local_team_id integer,
    visitor_team_id integer,
    start_datetime timestamp without time zone,
    end_datetime timestamp without time zone,
    prevision_period_start date,
    prevision_period_end date,
    local_score integer,
    visitor_score integer,
    location_id integer,
    meeting_datetime timestamp without time zone,
    meeting_location character varying(255),
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    day_id integer,
    shared_calendar_id character varying,
    shared_calendar_url character varying,
    ffhb_key character varying,
    fdm_code character varying
);
ALTER TABLE ONLY public.matches ALTER COLUMN id SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN championship_id SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN local_team_id SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN visitor_team_id SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN start_datetime SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN end_datetime SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN prevision_period_start SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN prevision_period_end SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN local_score SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN visitor_score SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN location_id SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN meeting_datetime SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN meeting_location SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN created_at SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN updated_at SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN day_id SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN shared_calendar_id SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN shared_calendar_url SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN ffhb_key SET (pg_attver=25103232);
ALTER TABLE ONLY public.matches ALTER COLUMN fdm_code SET (pg_attver=25103232);


--
-- Name: matches_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.matches_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: matches_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.matches_id_seq OWNED BY public.matches.id;


--
-- Name: math_trainer_answer_fights; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.math_trainer_answer_fights (
    id bigint NOT NULL,
    answer_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    fight_id bigint NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.math_trainer_answer_fights ALTER COLUMN id SET (pg_attver=25138984);
ALTER TABLE ONLY public.math_trainer_answer_fights ALTER COLUMN answer_id SET (pg_attver=25138984);
ALTER TABLE ONLY public.math_trainer_answer_fights ALTER COLUMN created_at SET (pg_attver=25138984);
ALTER TABLE ONLY public.math_trainer_answer_fights ALTER COLUMN fight_id SET (pg_attver=25138984);
ALTER TABLE ONLY public.math_trainer_answer_fights ALTER COLUMN updated_at SET (pg_attver=25138984);


--
-- Name: math_trainer_answer_fights_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.math_trainer_answer_fights_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: math_trainer_answer_fights_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.math_trainer_answer_fights_id_seq OWNED BY public.math_trainer_answer_fights.id;


--
-- Name: math_trainer_answers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.math_trainer_answers (
    id bigint NOT NULL,
    card_session_id bigint,
    correct boolean,
    created_at timestamp(6) without time zone NOT NULL,
    problem_id bigint NOT NULL,
    text character varying,
    updated_at timestamp(6) without time zone NOT NULL,
    user_id bigint NOT NULL
);
ALTER TABLE ONLY public.math_trainer_answers ALTER COLUMN id SET (pg_attver=25149152);
ALTER TABLE ONLY public.math_trainer_answers ALTER COLUMN card_session_id SET (pg_attver=25149152);
ALTER TABLE ONLY public.math_trainer_answers ALTER COLUMN correct SET (pg_attver=25149152);
ALTER TABLE ONLY public.math_trainer_answers ALTER COLUMN created_at SET (pg_attver=25149152);
ALTER TABLE ONLY public.math_trainer_answers ALTER COLUMN problem_id SET (pg_attver=25149152);
ALTER TABLE ONLY public.math_trainer_answers ALTER COLUMN text SET (pg_attver=25149152);
ALTER TABLE ONLY public.math_trainer_answers ALTER COLUMN updated_at SET (pg_attver=25149152);
ALTER TABLE ONLY public.math_trainer_answers ALTER COLUMN user_id SET (pg_attver=25149152);


--
-- Name: math_trainer_answers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.math_trainer_answers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: math_trainer_answers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.math_trainer_answers_id_seq OWNED BY public.math_trainer_answers.id;


--
-- Name: math_trainer_answers_sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.math_trainer_answers_sessions (
    id bigint NOT NULL,
    answer_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    time_session_id bigint NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.math_trainer_answers_sessions ALTER COLUMN id SET (pg_attver=25170520);
ALTER TABLE ONLY public.math_trainer_answers_sessions ALTER COLUMN answer_id SET (pg_attver=25170520);
ALTER TABLE ONLY public.math_trainer_answers_sessions ALTER COLUMN created_at SET (pg_attver=25170520);
ALTER TABLE ONLY public.math_trainer_answers_sessions ALTER COLUMN time_session_id SET (pg_attver=25170520);
ALTER TABLE ONLY public.math_trainer_answers_sessions ALTER COLUMN updated_at SET (pg_attver=25170520);


--
-- Name: math_trainer_answers_sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.math_trainer_answers_sessions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: math_trainer_answers_sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.math_trainer_answers_sessions_id_seq OWNED BY public.math_trainer_answers_sessions.id;


--
-- Name: math_trainer_ar_internal_metadata; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.math_trainer_ar_internal_metadata (
    key character varying NOT NULL,
    value character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.math_trainer_ar_internal_metadata ALTER COLUMN key SET (pg_attver=25180664);
ALTER TABLE ONLY public.math_trainer_ar_internal_metadata ALTER COLUMN value SET (pg_attver=25180664);
ALTER TABLE ONLY public.math_trainer_ar_internal_metadata ALTER COLUMN created_at SET (pg_attver=25180664);
ALTER TABLE ONLY public.math_trainer_ar_internal_metadata ALTER COLUMN updated_at SET (pg_attver=25180664);


--
-- Name: math_trainer_card_session_problems; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.math_trainer_card_session_problems (
    id bigint NOT NULL,
    card_session_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    problem_id bigint NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.math_trainer_card_session_problems ALTER COLUMN id SET (pg_attver=25209440);
ALTER TABLE ONLY public.math_trainer_card_session_problems ALTER COLUMN card_session_id SET (pg_attver=25209440);
ALTER TABLE ONLY public.math_trainer_card_session_problems ALTER COLUMN created_at SET (pg_attver=25209440);
ALTER TABLE ONLY public.math_trainer_card_session_problems ALTER COLUMN problem_id SET (pg_attver=25209440);
ALTER TABLE ONLY public.math_trainer_card_session_problems ALTER COLUMN updated_at SET (pg_attver=25209440);


--
-- Name: math_trainer_card_session_problems_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.math_trainer_card_session_problems_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: math_trainer_card_session_problems_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.math_trainer_card_session_problems_id_seq OWNED BY public.math_trainer_card_session_problems.id;


--
-- Name: math_trainer_card_sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.math_trainer_card_sessions (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    title character varying,
    updated_at timestamp(6) without time zone NOT NULL,
    user_id bigint
);
ALTER TABLE ONLY public.math_trainer_card_sessions ALTER COLUMN id SET (pg_attver=25241664);
ALTER TABLE ONLY public.math_trainer_card_sessions ALTER COLUMN created_at SET (pg_attver=25241664);
ALTER TABLE ONLY public.math_trainer_card_sessions ALTER COLUMN title SET (pg_attver=25241664);
ALTER TABLE ONLY public.math_trainer_card_sessions ALTER COLUMN updated_at SET (pg_attver=25241664);
ALTER TABLE ONLY public.math_trainer_card_sessions ALTER COLUMN user_id SET (pg_attver=25241664);


--
-- Name: math_trainer_card_sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.math_trainer_card_sessions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: math_trainer_card_sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.math_trainer_card_sessions_id_seq OWNED BY public.math_trainer_card_sessions.id;


--
-- Name: math_trainer_fight_opponents; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.math_trainer_fight_opponents (
    id bigint NOT NULL,
    color_rot integer,
    created_at timestamp(6) without time zone NOT NULL,
    health integer,
    name character varying,
    operation_types jsonb DEFAULT '{}'::jsonb,
    speed integer,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.math_trainer_fight_opponents ALTER COLUMN id SET (pg_attver=25259016);
ALTER TABLE ONLY public.math_trainer_fight_opponents ALTER COLUMN color_rot SET (pg_attver=25259016);
ALTER TABLE ONLY public.math_trainer_fight_opponents ALTER COLUMN created_at SET (pg_attver=25259016);
ALTER TABLE ONLY public.math_trainer_fight_opponents ALTER COLUMN health SET (pg_attver=25259016);
ALTER TABLE ONLY public.math_trainer_fight_opponents ALTER COLUMN name SET (pg_attver=25259016);
ALTER TABLE ONLY public.math_trainer_fight_opponents ALTER COLUMN operation_types SET (pg_attver=25259016);
ALTER TABLE ONLY public.math_trainer_fight_opponents ALTER COLUMN speed SET (pg_attver=25259016);
ALTER TABLE ONLY public.math_trainer_fight_opponents ALTER COLUMN updated_at SET (pg_attver=25259016);


--
-- Name: math_trainer_fight_opponents_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.math_trainer_fight_opponents_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: math_trainer_fight_opponents_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.math_trainer_fight_opponents_id_seq OWNED BY public.math_trainer_fight_opponents.id;


--
-- Name: math_trainer_fights; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.math_trainer_fights (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    fight_opponent_id bigint NOT NULL,
    name character varying,
    remaining_opponent_health integer,
    remaining_player_health integer,
    round_duration integer,
    updated_at timestamp(6) without time zone NOT NULL,
    user_id bigint NOT NULL
);
ALTER TABLE ONLY public.math_trainer_fights ALTER COLUMN id SET (pg_attver=25277872);
ALTER TABLE ONLY public.math_trainer_fights ALTER COLUMN created_at SET (pg_attver=25277872);
ALTER TABLE ONLY public.math_trainer_fights ALTER COLUMN fight_opponent_id SET (pg_attver=25277872);
ALTER TABLE ONLY public.math_trainer_fights ALTER COLUMN name SET (pg_attver=25277872);
ALTER TABLE ONLY public.math_trainer_fights ALTER COLUMN remaining_opponent_health SET (pg_attver=25277872);
ALTER TABLE ONLY public.math_trainer_fights ALTER COLUMN remaining_player_health SET (pg_attver=25277872);
ALTER TABLE ONLY public.math_trainer_fights ALTER COLUMN round_duration SET (pg_attver=25277872);
ALTER TABLE ONLY public.math_trainer_fights ALTER COLUMN updated_at SET (pg_attver=25277872);
ALTER TABLE ONLY public.math_trainer_fights ALTER COLUMN user_id SET (pg_attver=25277872);


--
-- Name: math_trainer_fights_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.math_trainer_fights_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: math_trainer_fights_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.math_trainer_fights_id_seq OWNED BY public.math_trainer_fights.id;


--
-- Name: math_trainer_problems; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.math_trainer_problems (
    id bigint NOT NULL,
    config jsonb,
    created_at timestamp(6) without time zone NOT NULL,
    hole_position integer,
    number_1 integer,
    number_2 integer,
    type character varying,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.math_trainer_problems ALTER COLUMN id SET (pg_attver=25295784);
ALTER TABLE ONLY public.math_trainer_problems ALTER COLUMN config SET (pg_attver=25295784);
ALTER TABLE ONLY public.math_trainer_problems ALTER COLUMN created_at SET (pg_attver=25295784);
ALTER TABLE ONLY public.math_trainer_problems ALTER COLUMN hole_position SET (pg_attver=25295784);
ALTER TABLE ONLY public.math_trainer_problems ALTER COLUMN number_1 SET (pg_attver=25295784);
ALTER TABLE ONLY public.math_trainer_problems ALTER COLUMN number_2 SET (pg_attver=25295784);
ALTER TABLE ONLY public.math_trainer_problems ALTER COLUMN type SET (pg_attver=25295784);
ALTER TABLE ONLY public.math_trainer_problems ALTER COLUMN updated_at SET (pg_attver=25295784);


--
-- Name: math_trainer_problems_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.math_trainer_problems_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: math_trainer_problems_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.math_trainer_problems_id_seq OWNED BY public.math_trainer_problems.id;


--
-- Name: math_trainer_schema_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.math_trainer_schema_migrations (
    version character varying NOT NULL
);
ALTER TABLE ONLY public.math_trainer_schema_migrations ALTER COLUMN version SET (pg_attver=25313416);


--
-- Name: math_trainer_time_sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.math_trainer_time_sessions (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    minutes integer,
    operation_types jsonb DEFAULT '{}'::jsonb,
    shuffle_hole_position boolean DEFAULT false,
    updated_at timestamp(6) without time zone NOT NULL,
    user_id bigint NOT NULL
);
ALTER TABLE ONLY public.math_trainer_time_sessions ALTER COLUMN id SET (pg_attver=25324176);
ALTER TABLE ONLY public.math_trainer_time_sessions ALTER COLUMN created_at SET (pg_attver=25324176);
ALTER TABLE ONLY public.math_trainer_time_sessions ALTER COLUMN minutes SET (pg_attver=25324176);
ALTER TABLE ONLY public.math_trainer_time_sessions ALTER COLUMN operation_types SET (pg_attver=25324176);
ALTER TABLE ONLY public.math_trainer_time_sessions ALTER COLUMN shuffle_hole_position SET (pg_attver=25324176);
ALTER TABLE ONLY public.math_trainer_time_sessions ALTER COLUMN updated_at SET (pg_attver=25324176);
ALTER TABLE ONLY public.math_trainer_time_sessions ALTER COLUMN user_id SET (pg_attver=25324176);


--
-- Name: math_trainer_time_sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.math_trainer_time_sessions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: math_trainer_time_sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.math_trainer_time_sessions_id_seq OWNED BY public.math_trainer_time_sessions.id;


--
-- Name: math_trainer_users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.math_trainer_users (
    id bigint NOT NULL,
    "DeviseCreateUsers" character varying,
    confirmation_sent_at timestamp without time zone,
    confirmation_token character varying,
    confirmed_at timestamp without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    current_sign_in_at timestamp without time zone,
    current_sign_in_ip inet,
    email character varying DEFAULT ''::character varying,
    encrypted_password character varying DEFAULT ''::character varying NOT NULL,
    last_sign_in_at timestamp without time zone,
    last_sign_in_ip inet,
    remember_created_at timestamp without time zone,
    reset_password_sent_at timestamp without time zone,
    reset_password_token character varying,
    sign_in_count integer DEFAULT 0 NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    uuid character varying
);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN id SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN "DeviseCreateUsers" SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN confirmation_sent_at SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN confirmation_token SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN confirmed_at SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN created_at SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN current_sign_in_at SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN current_sign_in_ip SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN email SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN encrypted_password SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN last_sign_in_at SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN last_sign_in_ip SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN remember_created_at SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN reset_password_sent_at SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN reset_password_token SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN sign_in_count SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN updated_at SET (pg_attver=25343256);
ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN uuid SET (pg_attver=25343256);


--
-- Name: math_trainer_users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.math_trainer_users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: math_trainer_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.math_trainer_users_id_seq OWNED BY public.math_trainer_users.id;


--
-- Name: messages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.messages (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    channel_id bigint NOT NULL,
    parent_message_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.messages ALTER COLUMN id SET (pg_attver=25367336);
ALTER TABLE ONLY public.messages ALTER COLUMN user_id SET (pg_attver=25367336);
ALTER TABLE ONLY public.messages ALTER COLUMN channel_id SET (pg_attver=25367336);
ALTER TABLE ONLY public.messages ALTER COLUMN parent_message_id SET (pg_attver=25367336);
ALTER TABLE ONLY public.messages ALTER COLUMN created_at SET (pg_attver=25367336);
ALTER TABLE ONLY public.messages ALTER COLUMN updated_at SET (pg_attver=25367336);


--
-- Name: messages_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.messages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: messages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.messages_id_seq OWNED BY public.messages.id;


--
-- Name: news_articles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.news_articles (
    id bigint NOT NULL,
    author_id bigint,
    title character varying NOT NULL,
    body text NOT NULL,
    category character varying,
    emoji character varying,
    published_at timestamp(6) without time zone NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.news_articles ALTER COLUMN id SET (pg_attver=25377760);
ALTER TABLE ONLY public.news_articles ALTER COLUMN author_id SET (pg_attver=25377760);
ALTER TABLE ONLY public.news_articles ALTER COLUMN title SET (pg_attver=25377760);
ALTER TABLE ONLY public.news_articles ALTER COLUMN body SET (pg_attver=25377760);
ALTER TABLE ONLY public.news_articles ALTER COLUMN category SET (pg_attver=25377760);
ALTER TABLE ONLY public.news_articles ALTER COLUMN emoji SET (pg_attver=25377760);
ALTER TABLE ONLY public.news_articles ALTER COLUMN published_at SET (pg_attver=25377760);
ALTER TABLE ONLY public.news_articles ALTER COLUMN created_at SET (pg_attver=25377760);
ALTER TABLE ONLY public.news_articles ALTER COLUMN updated_at SET (pg_attver=25377760);


--
-- Name: news_articles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.news_articles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: news_articles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.news_articles_id_seq OWNED BY public.news_articles.id;


--
-- Name: participations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.participations (
    id integer NOT NULL,
    user_id integer NOT NULL,
    section_id integer NOT NULL,
    season_id integer NOT NULL,
    role character varying(255) NOT NULL,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    main_position character varying
);
ALTER TABLE ONLY public.participations ALTER COLUMN id SET (pg_attver=25396520);
ALTER TABLE ONLY public.participations ALTER COLUMN user_id SET (pg_attver=25396520);
ALTER TABLE ONLY public.participations ALTER COLUMN section_id SET (pg_attver=25396520);
ALTER TABLE ONLY public.participations ALTER COLUMN season_id SET (pg_attver=25396520);
ALTER TABLE ONLY public.participations ALTER COLUMN role SET (pg_attver=25396520);
ALTER TABLE ONLY public.participations ALTER COLUMN created_at SET (pg_attver=25396520);
ALTER TABLE ONLY public.participations ALTER COLUMN updated_at SET (pg_attver=25396520);
ALTER TABLE ONLY public.participations ALTER COLUMN main_position SET (pg_attver=25396520);


--
-- Name: participations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.participations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: participations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.participations_id_seq OWNED BY public.participations.id;


--
-- Name: passeport_availability_checks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.passeport_availability_checks (
    id bigint NOT NULL,
    ended_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    key character varying,
    "idQdt" integer,
    "idSit" integer,
    "dateDeb" character varying,
    "dateFin" character varying,
    params jsonb,
    response_code character varying,
    response_body character varying
);
ALTER TABLE ONLY public.passeport_availability_checks ALTER COLUMN id SET (pg_attver=25414128);
ALTER TABLE ONLY public.passeport_availability_checks ALTER COLUMN ended_at SET (pg_attver=25414128);
ALTER TABLE ONLY public.passeport_availability_checks ALTER COLUMN created_at SET (pg_attver=25414128);
ALTER TABLE ONLY public.passeport_availability_checks ALTER COLUMN updated_at SET (pg_attver=25414128);
ALTER TABLE ONLY public.passeport_availability_checks ALTER COLUMN key SET (pg_attver=25414128);
ALTER TABLE ONLY public.passeport_availability_checks ALTER COLUMN "idQdt" SET (pg_attver=25414128);
ALTER TABLE ONLY public.passeport_availability_checks ALTER COLUMN "idSit" SET (pg_attver=25414128);
ALTER TABLE ONLY public.passeport_availability_checks ALTER COLUMN "dateDeb" SET (pg_attver=25414128);
ALTER TABLE ONLY public.passeport_availability_checks ALTER COLUMN "dateFin" SET (pg_attver=25414128);
ALTER TABLE ONLY public.passeport_availability_checks ALTER COLUMN params SET (pg_attver=25414128);
ALTER TABLE ONLY public.passeport_availability_checks ALTER COLUMN response_code SET (pg_attver=25414128);
ALTER TABLE ONLY public.passeport_availability_checks ALTER COLUMN response_body SET (pg_attver=25414128);


--
-- Name: passeport_availability_checks_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.passeport_availability_checks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: passeport_availability_checks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.passeport_availability_checks_id_seq OWNED BY public.passeport_availability_checks.id;


--
-- Name: player_match_stats; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.player_match_stats (
    id bigint NOT NULL,
    match_id bigint NOT NULL,
    user_id bigint,
    player_id character varying,
    first_name character varying,
    last_name character varying,
    jersey_number integer,
    captain boolean DEFAULT false NOT NULL,
    goals integer DEFAULT 0,
    seven_meters integer DEFAULT 0,
    shots integer DEFAULT 0,
    saves integer DEFAULT 0,
    warnings integer DEFAULT 0,
    two_minutes integer DEFAULT 0,
    disqualifications integer DEFAULT 0,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    team_id bigint
);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN id SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN match_id SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN user_id SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN player_id SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN first_name SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN last_name SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN jersey_number SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN captain SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN goals SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN seven_meters SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN shots SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN saves SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN warnings SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN two_minutes SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN disqualifications SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN created_at SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN updated_at SET (pg_attver=25438184);
ALTER TABLE ONLY public.player_match_stats ALTER COLUMN team_id SET (pg_attver=25438184);


--
-- Name: player_match_stats_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.player_match_stats_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: player_match_stats_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.player_match_stats_id_seq OWNED BY public.player_match_stats.id;


--
-- Name: resajaaf_action_text_rich_texts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resajaaf_action_text_rich_texts (
    id bigint NOT NULL,
    name character varying NOT NULL,
    body text,
    record_type character varying NOT NULL,
    record_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.resajaaf_action_text_rich_texts ALTER COLUMN id SET (pg_attver=25465024);
ALTER TABLE ONLY public.resajaaf_action_text_rich_texts ALTER COLUMN name SET (pg_attver=25465024);
ALTER TABLE ONLY public.resajaaf_action_text_rich_texts ALTER COLUMN body SET (pg_attver=25465024);
ALTER TABLE ONLY public.resajaaf_action_text_rich_texts ALTER COLUMN record_type SET (pg_attver=25465024);
ALTER TABLE ONLY public.resajaaf_action_text_rich_texts ALTER COLUMN record_id SET (pg_attver=25465024);
ALTER TABLE ONLY public.resajaaf_action_text_rich_texts ALTER COLUMN created_at SET (pg_attver=25465024);
ALTER TABLE ONLY public.resajaaf_action_text_rich_texts ALTER COLUMN updated_at SET (pg_attver=25465024);


--
-- Name: resajaaf_action_text_rich_texts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.resajaaf_action_text_rich_texts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: resajaaf_action_text_rich_texts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.resajaaf_action_text_rich_texts_id_seq OWNED BY public.resajaaf_action_text_rich_texts.id;


--
-- Name: resajaaf_active_storage_attachments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resajaaf_active_storage_attachments (
    id bigint NOT NULL,
    name character varying NOT NULL,
    record_type character varying NOT NULL,
    record_id bigint NOT NULL,
    blob_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.resajaaf_active_storage_attachments ALTER COLUMN id SET (pg_attver=25482312);
ALTER TABLE ONLY public.resajaaf_active_storage_attachments ALTER COLUMN name SET (pg_attver=25482312);
ALTER TABLE ONLY public.resajaaf_active_storage_attachments ALTER COLUMN record_type SET (pg_attver=25482312);
ALTER TABLE ONLY public.resajaaf_active_storage_attachments ALTER COLUMN record_id SET (pg_attver=25482312);
ALTER TABLE ONLY public.resajaaf_active_storage_attachments ALTER COLUMN blob_id SET (pg_attver=25482312);
ALTER TABLE ONLY public.resajaaf_active_storage_attachments ALTER COLUMN created_at SET (pg_attver=25482312);


--
-- Name: resajaaf_active_storage_attachments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.resajaaf_active_storage_attachments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: resajaaf_active_storage_attachments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.resajaaf_active_storage_attachments_id_seq OWNED BY public.resajaaf_active_storage_attachments.id;


--
-- Name: resajaaf_active_storage_blobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resajaaf_active_storage_blobs (
    id bigint NOT NULL,
    key character varying NOT NULL,
    filename character varying NOT NULL,
    content_type character varying,
    metadata text,
    service_name character varying NOT NULL,
    byte_size bigint NOT NULL,
    checksum character varying,
    created_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.resajaaf_active_storage_blobs ALTER COLUMN id SET (pg_attver=25499656);
ALTER TABLE ONLY public.resajaaf_active_storage_blobs ALTER COLUMN key SET (pg_attver=25499656);
ALTER TABLE ONLY public.resajaaf_active_storage_blobs ALTER COLUMN filename SET (pg_attver=25499656);
ALTER TABLE ONLY public.resajaaf_active_storage_blobs ALTER COLUMN content_type SET (pg_attver=25499656);
ALTER TABLE ONLY public.resajaaf_active_storage_blobs ALTER COLUMN metadata SET (pg_attver=25499656);
ALTER TABLE ONLY public.resajaaf_active_storage_blobs ALTER COLUMN service_name SET (pg_attver=25499656);
ALTER TABLE ONLY public.resajaaf_active_storage_blobs ALTER COLUMN byte_size SET (pg_attver=25499656);
ALTER TABLE ONLY public.resajaaf_active_storage_blobs ALTER COLUMN checksum SET (pg_attver=25499656);
ALTER TABLE ONLY public.resajaaf_active_storage_blobs ALTER COLUMN created_at SET (pg_attver=25499656);


--
-- Name: resajaaf_active_storage_blobs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.resajaaf_active_storage_blobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: resajaaf_active_storage_blobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.resajaaf_active_storage_blobs_id_seq OWNED BY public.resajaaf_active_storage_blobs.id;


--
-- Name: resajaaf_active_storage_variant_records; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resajaaf_active_storage_variant_records (
    id bigint NOT NULL,
    blob_id bigint NOT NULL,
    variation_digest character varying NOT NULL
);
ALTER TABLE ONLY public.resajaaf_active_storage_variant_records ALTER COLUMN id SET (pg_attver=25528792);
ALTER TABLE ONLY public.resajaaf_active_storage_variant_records ALTER COLUMN blob_id SET (pg_attver=25528792);
ALTER TABLE ONLY public.resajaaf_active_storage_variant_records ALTER COLUMN variation_digest SET (pg_attver=25528792);


--
-- Name: resajaaf_active_storage_variant_records_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.resajaaf_active_storage_variant_records_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: resajaaf_active_storage_variant_records_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.resajaaf_active_storage_variant_records_id_seq OWNED BY public.resajaaf_active_storage_variant_records.id;


--
-- Name: resajaaf_ar_internal_metadata; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resajaaf_ar_internal_metadata (
    key character varying NOT NULL,
    value character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.resajaaf_ar_internal_metadata ALTER COLUMN key SET (pg_attver=25544648);
ALTER TABLE ONLY public.resajaaf_ar_internal_metadata ALTER COLUMN value SET (pg_attver=25544648);
ALTER TABLE ONLY public.resajaaf_ar_internal_metadata ALTER COLUMN created_at SET (pg_attver=25544648);
ALTER TABLE ONLY public.resajaaf_ar_internal_metadata ALTER COLUMN updated_at SET (pg_attver=25544648);


--
-- Name: resajaaf_events; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resajaaf_events (
    id bigint NOT NULL,
    name character varying,
    start_at timestamp(6) without time zone,
    end_at timestamp(6) without time zone,
    address character varying,
    location_details character varying,
    max_participants integer,
    user_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    repeat_until date,
    repeat boolean DEFAULT false NOT NULL,
    main_event_id bigint
);
ALTER TABLE ONLY public.resajaaf_events ALTER COLUMN id SET (pg_attver=25557296);
ALTER TABLE ONLY public.resajaaf_events ALTER COLUMN name SET (pg_attver=25557296);
ALTER TABLE ONLY public.resajaaf_events ALTER COLUMN start_at SET (pg_attver=25557296);
ALTER TABLE ONLY public.resajaaf_events ALTER COLUMN end_at SET (pg_attver=25557296);
ALTER TABLE ONLY public.resajaaf_events ALTER COLUMN address SET (pg_attver=25557296);
ALTER TABLE ONLY public.resajaaf_events ALTER COLUMN location_details SET (pg_attver=25557296);
ALTER TABLE ONLY public.resajaaf_events ALTER COLUMN max_participants SET (pg_attver=25557296);
ALTER TABLE ONLY public.resajaaf_events ALTER COLUMN user_id SET (pg_attver=25557296);
ALTER TABLE ONLY public.resajaaf_events ALTER COLUMN created_at SET (pg_attver=25557296);
ALTER TABLE ONLY public.resajaaf_events ALTER COLUMN updated_at SET (pg_attver=25557296);
ALTER TABLE ONLY public.resajaaf_events ALTER COLUMN repeat_until SET (pg_attver=25557296);
ALTER TABLE ONLY public.resajaaf_events ALTER COLUMN repeat SET (pg_attver=25557296);
ALTER TABLE ONLY public.resajaaf_events ALTER COLUMN main_event_id SET (pg_attver=25557296);


--
-- Name: resajaaf_events_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.resajaaf_events_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: resajaaf_events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.resajaaf_events_id_seq OWNED BY public.resajaaf_events.id;


--
-- Name: resajaaf_identities; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resajaaf_identities (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    provider character varying,
    uid character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.resajaaf_identities ALTER COLUMN id SET (pg_attver=25577368);
ALTER TABLE ONLY public.resajaaf_identities ALTER COLUMN user_id SET (pg_attver=25577368);
ALTER TABLE ONLY public.resajaaf_identities ALTER COLUMN provider SET (pg_attver=25577368);
ALTER TABLE ONLY public.resajaaf_identities ALTER COLUMN uid SET (pg_attver=25577368);
ALTER TABLE ONLY public.resajaaf_identities ALTER COLUMN created_at SET (pg_attver=25577368);
ALTER TABLE ONLY public.resajaaf_identities ALTER COLUMN updated_at SET (pg_attver=25577368);


--
-- Name: resajaaf_identities_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.resajaaf_identities_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: resajaaf_identities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.resajaaf_identities_id_seq OWNED BY public.resajaaf_identities.id;


--
-- Name: resajaaf_pack_participations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resajaaf_pack_participations (
    id bigint NOT NULL,
    pack_id bigint NOT NULL,
    participation_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.resajaaf_pack_participations ALTER COLUMN id SET (pg_attver=25594264);
ALTER TABLE ONLY public.resajaaf_pack_participations ALTER COLUMN pack_id SET (pg_attver=25594264);
ALTER TABLE ONLY public.resajaaf_pack_participations ALTER COLUMN participation_id SET (pg_attver=25594264);
ALTER TABLE ONLY public.resajaaf_pack_participations ALTER COLUMN created_at SET (pg_attver=25594264);
ALTER TABLE ONLY public.resajaaf_pack_participations ALTER COLUMN updated_at SET (pg_attver=25594264);


--
-- Name: resajaaf_pack_participations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.resajaaf_pack_participations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: resajaaf_pack_participations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.resajaaf_pack_participations_id_seq OWNED BY public.resajaaf_pack_participations.id;


--
-- Name: resajaaf_packs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resajaaf_packs (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    value integer,
    price integer,
    start_at date,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.resajaaf_packs ALTER COLUMN id SET (pg_attver=25604360);
ALTER TABLE ONLY public.resajaaf_packs ALTER COLUMN user_id SET (pg_attver=25604360);
ALTER TABLE ONLY public.resajaaf_packs ALTER COLUMN value SET (pg_attver=25604360);
ALTER TABLE ONLY public.resajaaf_packs ALTER COLUMN price SET (pg_attver=25604360);
ALTER TABLE ONLY public.resajaaf_packs ALTER COLUMN start_at SET (pg_attver=25604360);
ALTER TABLE ONLY public.resajaaf_packs ALTER COLUMN created_at SET (pg_attver=25604360);
ALTER TABLE ONLY public.resajaaf_packs ALTER COLUMN updated_at SET (pg_attver=25604360);


--
-- Name: resajaaf_packs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.resajaaf_packs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: resajaaf_packs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.resajaaf_packs_id_seq OWNED BY public.resajaaf_packs.id;


--
-- Name: resajaaf_participations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resajaaf_participations (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    event_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    num integer DEFAULT 1 NOT NULL,
    additionnal_participant_paid_with_cash integer DEFAULT 0,
    additionnal_participant_paid_with_pack integer DEFAULT 0
);
ALTER TABLE ONLY public.resajaaf_participations ALTER COLUMN id SET (pg_attver=25615192);
ALTER TABLE ONLY public.resajaaf_participations ALTER COLUMN user_id SET (pg_attver=25615192);
ALTER TABLE ONLY public.resajaaf_participations ALTER COLUMN event_id SET (pg_attver=25615192);
ALTER TABLE ONLY public.resajaaf_participations ALTER COLUMN created_at SET (pg_attver=25615192);
ALTER TABLE ONLY public.resajaaf_participations ALTER COLUMN updated_at SET (pg_attver=25615192);
ALTER TABLE ONLY public.resajaaf_participations ALTER COLUMN num SET (pg_attver=25615192);
ALTER TABLE ONLY public.resajaaf_participations ALTER COLUMN additionnal_participant_paid_with_cash SET (pg_attver=25615192);
ALTER TABLE ONLY public.resajaaf_participations ALTER COLUMN additionnal_participant_paid_with_pack SET (pg_attver=25615192);


--
-- Name: resajaaf_participations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.resajaaf_participations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: resajaaf_participations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.resajaaf_participations_id_seq OWNED BY public.resajaaf_participations.id;


--
-- Name: resajaaf_schema_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resajaaf_schema_migrations (
    version character varying NOT NULL
);
ALTER TABLE ONLY public.resajaaf_schema_migrations ALTER COLUMN version SET (pg_attver=25628608);


--
-- Name: resajaaf_users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resajaaf_users (
    id bigint NOT NULL,
    email character varying DEFAULT ''::character varying NOT NULL,
    encrypted_password character varying DEFAULT ''::character varying NOT NULL,
    reset_password_token character varying,
    reset_password_sent_at timestamp(6) without time zone,
    remember_created_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    name character varying,
    phone character varying
);
ALTER TABLE ONLY public.resajaaf_users ALTER COLUMN id SET (pg_attver=25639344);
ALTER TABLE ONLY public.resajaaf_users ALTER COLUMN email SET (pg_attver=25639344);
ALTER TABLE ONLY public.resajaaf_users ALTER COLUMN encrypted_password SET (pg_attver=25639344);
ALTER TABLE ONLY public.resajaaf_users ALTER COLUMN reset_password_token SET (pg_attver=25639344);
ALTER TABLE ONLY public.resajaaf_users ALTER COLUMN reset_password_sent_at SET (pg_attver=25639344);
ALTER TABLE ONLY public.resajaaf_users ALTER COLUMN remember_created_at SET (pg_attver=25639344);
ALTER TABLE ONLY public.resajaaf_users ALTER COLUMN created_at SET (pg_attver=25639344);
ALTER TABLE ONLY public.resajaaf_users ALTER COLUMN updated_at SET (pg_attver=25639344);
ALTER TABLE ONLY public.resajaaf_users ALTER COLUMN name SET (pg_attver=25639344);
ALTER TABLE ONLY public.resajaaf_users ALTER COLUMN phone SET (pg_attver=25639344);


--
-- Name: resajaaf_users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.resajaaf_users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: resajaaf_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.resajaaf_users_id_seq OWNED BY public.resajaaf_users.id;


--
-- Name: resajaaf_webpush_subscriptions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resajaaf_webpush_subscriptions (
    id bigint NOT NULL,
    endpoint character varying,
    p256dh_key character varying,
    auth_key character varying,
    user_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.resajaaf_webpush_subscriptions ALTER COLUMN id SET (pg_attver=25659992);
ALTER TABLE ONLY public.resajaaf_webpush_subscriptions ALTER COLUMN endpoint SET (pg_attver=25659992);
ALTER TABLE ONLY public.resajaaf_webpush_subscriptions ALTER COLUMN p256dh_key SET (pg_attver=25659992);
ALTER TABLE ONLY public.resajaaf_webpush_subscriptions ALTER COLUMN auth_key SET (pg_attver=25659992);
ALTER TABLE ONLY public.resajaaf_webpush_subscriptions ALTER COLUMN user_id SET (pg_attver=25659992);
ALTER TABLE ONLY public.resajaaf_webpush_subscriptions ALTER COLUMN created_at SET (pg_attver=25659992);
ALTER TABLE ONLY public.resajaaf_webpush_subscriptions ALTER COLUMN updated_at SET (pg_attver=25659992);


--
-- Name: resajaaf_webpush_subscriptions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.resajaaf_webpush_subscriptions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: resajaaf_webpush_subscriptions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.resajaaf_webpush_subscriptions_id_seq OWNED BY public.resajaaf_webpush_subscriptions.id;


--
-- Name: schema_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.schema_migrations (
    version character varying(255) NOT NULL
);
ALTER TABLE ONLY public.schema_migrations ALTER COLUMN version SET (pg_attver=25677272);


--
-- Name: scrapped_rankings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.scrapped_rankings (
    id bigint NOT NULL,
    scrapped_content text,
    championship_number character varying,
    deleted_at timestamp without time zone,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);
ALTER TABLE ONLY public.scrapped_rankings ALTER COLUMN id SET (pg_attver=25681624);
ALTER TABLE ONLY public.scrapped_rankings ALTER COLUMN scrapped_content SET (pg_attver=25681624);
ALTER TABLE ONLY public.scrapped_rankings ALTER COLUMN championship_number SET (pg_attver=25681624);
ALTER TABLE ONLY public.scrapped_rankings ALTER COLUMN deleted_at SET (pg_attver=25681624);
ALTER TABLE ONLY public.scrapped_rankings ALTER COLUMN created_at SET (pg_attver=25681624);
ALTER TABLE ONLY public.scrapped_rankings ALTER COLUMN updated_at SET (pg_attver=25681624);


--
-- Name: scrapped_rankings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.scrapped_rankings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: scrapped_rankings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.scrapped_rankings_id_seq OWNED BY public.scrapped_rankings.id;


--
-- Name: seasons; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.seasons (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);
ALTER TABLE ONLY public.seasons ALTER COLUMN id SET (pg_attver=25700400);
ALTER TABLE ONLY public.seasons ALTER COLUMN name SET (pg_attver=25700400);
ALTER TABLE ONLY public.seasons ALTER COLUMN start_date SET (pg_attver=25700400);
ALTER TABLE ONLY public.seasons ALTER COLUMN end_date SET (pg_attver=25700400);
ALTER TABLE ONLY public.seasons ALTER COLUMN created_at SET (pg_attver=25700400);
ALTER TABLE ONLY public.seasons ALTER COLUMN updated_at SET (pg_attver=25700400);


--
-- Name: seasons_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.seasons_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: seasons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.seasons_id_seq OWNED BY public.seasons.id;


--
-- Name: section_trainings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.section_trainings (
    id bigint NOT NULL,
    section_id bigint NOT NULL,
    training_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.section_trainings ALTER COLUMN id SET (pg_attver=25710816);
ALTER TABLE ONLY public.section_trainings ALTER COLUMN section_id SET (pg_attver=25710816);
ALTER TABLE ONLY public.section_trainings ALTER COLUMN training_id SET (pg_attver=25710816);
ALTER TABLE ONLY public.section_trainings ALTER COLUMN created_at SET (pg_attver=25710816);
ALTER TABLE ONLY public.section_trainings ALTER COLUMN updated_at SET (pg_attver=25710816);


--
-- Name: section_trainings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.section_trainings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: section_trainings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.section_trainings_id_seq OWNED BY public.section_trainings.id;


--
-- Name: section_user_invitations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.section_user_invitations (
    id integer NOT NULL,
    section_id integer NOT NULL,
    email character varying(255) NOT NULL,
    first_name character varying(255),
    last_name character varying(255),
    nickname character varying(255),
    phone_number character varying(255),
    roles character varying(255),
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);
ALTER TABLE ONLY public.section_user_invitations ALTER COLUMN id SET (pg_attver=25720976);
ALTER TABLE ONLY public.section_user_invitations ALTER COLUMN section_id SET (pg_attver=25720976);
ALTER TABLE ONLY public.section_user_invitations ALTER COLUMN email SET (pg_attver=25720976);
ALTER TABLE ONLY public.section_user_invitations ALTER COLUMN first_name SET (pg_attver=25720976);
ALTER TABLE ONLY public.section_user_invitations ALTER COLUMN last_name SET (pg_attver=25720976);
ALTER TABLE ONLY public.section_user_invitations ALTER COLUMN nickname SET (pg_attver=25720976);
ALTER TABLE ONLY public.section_user_invitations ALTER COLUMN phone_number SET (pg_attver=25720976);
ALTER TABLE ONLY public.section_user_invitations ALTER COLUMN roles SET (pg_attver=25720976);
ALTER TABLE ONLY public.section_user_invitations ALTER COLUMN created_at SET (pg_attver=25720976);
ALTER TABLE ONLY public.section_user_invitations ALTER COLUMN updated_at SET (pg_attver=25720976);


--
-- Name: section_user_invitations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.section_user_invitations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: section_user_invitations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.section_user_invitations_id_seq OWNED BY public.section_user_invitations.id;


--
-- Name: sections; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sections (
    id integer NOT NULL,
    club_id integer NOT NULL,
    name character varying(255),
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);
ALTER TABLE ONLY public.sections ALTER COLUMN id SET (pg_attver=25740960);
ALTER TABLE ONLY public.sections ALTER COLUMN club_id SET (pg_attver=25740960);
ALTER TABLE ONLY public.sections ALTER COLUMN name SET (pg_attver=25740960);
ALTER TABLE ONLY public.sections ALTER COLUMN created_at SET (pg_attver=25740960);
ALTER TABLE ONLY public.sections ALTER COLUMN updated_at SET (pg_attver=25740960);


--
-- Name: sections_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.sections_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sections_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.sections_id_seq OWNED BY public.sections.id;


--
-- Name: sections_trainings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sections_trainings (
    training_id integer NOT NULL,
    section_id integer NOT NULL
);
ALTER TABLE ONLY public.sections_trainings ALTER COLUMN training_id SET (pg_attver=25751080);
ALTER TABLE ONLY public.sections_trainings ALTER COLUMN section_id SET (pg_attver=25751080);


--
-- Name: selections; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.selections (
    id integer NOT NULL,
    user_id integer NOT NULL,
    match_id integer NOT NULL,
    team_id integer NOT NULL,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);
ALTER TABLE ONLY public.selections ALTER COLUMN id SET (pg_attver=25755776);
ALTER TABLE ONLY public.selections ALTER COLUMN user_id SET (pg_attver=25755776);
ALTER TABLE ONLY public.selections ALTER COLUMN match_id SET (pg_attver=25755776);
ALTER TABLE ONLY public.selections ALTER COLUMN team_id SET (pg_attver=25755776);
ALTER TABLE ONLY public.selections ALTER COLUMN created_at SET (pg_attver=25755776);
ALTER TABLE ONLY public.selections ALTER COLUMN updated_at SET (pg_attver=25755776);


--
-- Name: selections_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.selections_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: selections_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.selections_id_seq OWNED BY public.selections.id;


--
-- Name: shop_order_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.shop_order_items (
    id bigint NOT NULL,
    shop_order_id bigint NOT NULL,
    shop_product_id bigint,
    product_name character varying NOT NULL,
    color character varying,
    size character varying,
    quantity integer DEFAULT 1 NOT NULL,
    unit_price_cents integer NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.shop_order_items ALTER COLUMN id SET (pg_attver=75858144);
ALTER TABLE ONLY public.shop_order_items ALTER COLUMN shop_order_id SET (pg_attver=75858144);
ALTER TABLE ONLY public.shop_order_items ALTER COLUMN shop_product_id SET (pg_attver=75858144);
ALTER TABLE ONLY public.shop_order_items ALTER COLUMN product_name SET (pg_attver=75858144);
ALTER TABLE ONLY public.shop_order_items ALTER COLUMN color SET (pg_attver=75858144);
ALTER TABLE ONLY public.shop_order_items ALTER COLUMN size SET (pg_attver=75858144);
ALTER TABLE ONLY public.shop_order_items ALTER COLUMN quantity SET (pg_attver=75858144);
ALTER TABLE ONLY public.shop_order_items ALTER COLUMN unit_price_cents SET (pg_attver=75858144);
ALTER TABLE ONLY public.shop_order_items ALTER COLUMN created_at SET (pg_attver=75858144);
ALTER TABLE ONLY public.shop_order_items ALTER COLUMN updated_at SET (pg_attver=75858144);


--
-- Name: shop_order_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.shop_order_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: shop_order_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.shop_order_items_id_seq OWNED BY public.shop_order_items.id;


--
-- Name: shop_orders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.shop_orders (
    id bigint NOT NULL,
    user_id bigint,
    reference character varying NOT NULL,
    public_token character varying NOT NULL,
    buyer_first_name character varying NOT NULL,
    buyer_last_name character varying NOT NULL,
    buyer_email character varying NOT NULL,
    total_cents integer DEFAULT 0 NOT NULL,
    status character varying DEFAULT 'pending'::character varying NOT NULL,
    helloasso_checkout_intent_id character varying,
    helloasso_order_id character varying,
    paid_at timestamp(6) without time zone,
    delivered_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    player_name character varying,
    player_category character varying
);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN id SET (pg_attver=75452192);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN user_id SET (pg_attver=75452192);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN reference SET (pg_attver=75452192);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN public_token SET (pg_attver=75452192);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN buyer_first_name SET (pg_attver=75452192);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN buyer_last_name SET (pg_attver=75452192);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN buyer_email SET (pg_attver=75452192);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN total_cents SET (pg_attver=75452192);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN status SET (pg_attver=75452192);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN helloasso_checkout_intent_id SET (pg_attver=75452192);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN helloasso_order_id SET (pg_attver=75452192);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN paid_at SET (pg_attver=75452192);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN delivered_at SET (pg_attver=75452192);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN created_at SET (pg_attver=75452192);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN updated_at SET (pg_attver=75452192);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN player_name SET (pg_attver=353849848);
ALTER TABLE ONLY public.shop_orders ALTER COLUMN player_category SET (pg_attver=353870080);


--
-- Name: shop_orders_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.shop_orders_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: shop_orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.shop_orders_id_seq OWNED BY public.shop_orders.id;


--
-- Name: shop_products; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.shop_products (
    id bigint NOT NULL,
    name character varying NOT NULL,
    slug character varying NOT NULL,
    description text,
    colors character varying,
    sizes character varying,
    buy_url character varying,
    "position" integer DEFAULT 0 NOT NULL,
    available boolean DEFAULT true NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    price_cents integer
);
ALTER TABLE ONLY public.shop_products ALTER COLUMN id SET (pg_attver=70565160);
ALTER TABLE ONLY public.shop_products ALTER COLUMN name SET (pg_attver=70565160);
ALTER TABLE ONLY public.shop_products ALTER COLUMN slug SET (pg_attver=70565160);
ALTER TABLE ONLY public.shop_products ALTER COLUMN description SET (pg_attver=70565160);
ALTER TABLE ONLY public.shop_products ALTER COLUMN colors SET (pg_attver=70565160);
ALTER TABLE ONLY public.shop_products ALTER COLUMN sizes SET (pg_attver=70565160);
ALTER TABLE ONLY public.shop_products ALTER COLUMN buy_url SET (pg_attver=70565160);
ALTER TABLE ONLY public.shop_products ALTER COLUMN "position" SET (pg_attver=70565160);
ALTER TABLE ONLY public.shop_products ALTER COLUMN available SET (pg_attver=70565160);
ALTER TABLE ONLY public.shop_products ALTER COLUMN created_at SET (pg_attver=70565160);
ALTER TABLE ONLY public.shop_products ALTER COLUMN updated_at SET (pg_attver=70565160);
ALTER TABLE ONLY public.shop_products ALTER COLUMN price_cents SET (pg_attver=75298624);


--
-- Name: shop_products_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.shop_products_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: shop_products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.shop_products_id_seq OWNED BY public.shop_products.id;


--
-- Name: sms_notifications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sms_notifications (
    id integer NOT NULL,
    title character varying,
    description text,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    section_id integer
);
ALTER TABLE ONLY public.sms_notifications ALTER COLUMN id SET (pg_attver=25766192);
ALTER TABLE ONLY public.sms_notifications ALTER COLUMN title SET (pg_attver=25766192);
ALTER TABLE ONLY public.sms_notifications ALTER COLUMN description SET (pg_attver=25766192);
ALTER TABLE ONLY public.sms_notifications ALTER COLUMN created_at SET (pg_attver=25766192);
ALTER TABLE ONLY public.sms_notifications ALTER COLUMN updated_at SET (pg_attver=25766192);
ALTER TABLE ONLY public.sms_notifications ALTER COLUMN section_id SET (pg_attver=25766192);


--
-- Name: sms_notifications_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.sms_notifications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sms_notifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.sms_notifications_id_seq OWNED BY public.sms_notifications.id;


--
-- Name: solid_cable_messages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.solid_cable_messages (
    id bigint NOT NULL,
    channel bytea NOT NULL,
    payload bytea NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    channel_hash bigint NOT NULL
);
ALTER TABLE ONLY public.solid_cable_messages ALTER COLUMN id SET (pg_attver=25783072);
ALTER TABLE ONLY public.solid_cable_messages ALTER COLUMN channel SET (pg_attver=25783072);
ALTER TABLE ONLY public.solid_cable_messages ALTER COLUMN payload SET (pg_attver=25783072);
ALTER TABLE ONLY public.solid_cable_messages ALTER COLUMN created_at SET (pg_attver=25783072);
ALTER TABLE ONLY public.solid_cable_messages ALTER COLUMN channel_hash SET (pg_attver=25783072);


--
-- Name: solid_cable_messages_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.solid_cable_messages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: solid_cable_messages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.solid_cable_messages_id_seq OWNED BY public.solid_cable_messages.id;


--
-- Name: solid_cache_entries; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.solid_cache_entries (
    id bigint NOT NULL,
    key bytea NOT NULL,
    value bytea NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    key_hash bigint NOT NULL,
    byte_size integer NOT NULL
);
ALTER TABLE ONLY public.solid_cache_entries ALTER COLUMN id SET (pg_attver=25800504);
ALTER TABLE ONLY public.solid_cache_entries ALTER COLUMN key SET (pg_attver=25800504);
ALTER TABLE ONLY public.solid_cache_entries ALTER COLUMN value SET (pg_attver=25800504);
ALTER TABLE ONLY public.solid_cache_entries ALTER COLUMN created_at SET (pg_attver=25800504);
ALTER TABLE ONLY public.solid_cache_entries ALTER COLUMN key_hash SET (pg_attver=25800504);
ALTER TABLE ONLY public.solid_cache_entries ALTER COLUMN byte_size SET (pg_attver=25800504);


--
-- Name: solid_cache_entries_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.solid_cache_entries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: solid_cache_entries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.solid_cache_entries_id_seq OWNED BY public.solid_cache_entries.id;


--
-- Name: solid_queue_batch_executions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.solid_queue_batch_executions (
    id bigint NOT NULL,
    job_id bigint NOT NULL,
    batch_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.solid_queue_batch_executions ALTER COLUMN id SET (pg_attver=25817496);
ALTER TABLE ONLY public.solid_queue_batch_executions ALTER COLUMN job_id SET (pg_attver=25817496);
ALTER TABLE ONLY public.solid_queue_batch_executions ALTER COLUMN batch_id SET (pg_attver=25817496);
ALTER TABLE ONLY public.solid_queue_batch_executions ALTER COLUMN created_at SET (pg_attver=25817496);


--
-- Name: solid_queue_batch_executions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.solid_queue_batch_executions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: solid_queue_batch_executions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.solid_queue_batch_executions_id_seq OWNED BY public.solid_queue_batch_executions.id;


--
-- Name: solid_queue_batches; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.solid_queue_batches (
    id bigint NOT NULL,
    active_job_batch_id character varying,
    description character varying,
    on_finish text,
    on_success text,
    on_failure text,
    metadata text,
    total_jobs integer DEFAULT 0 NOT NULL,
    completed_jobs integer DEFAULT 0 NOT NULL,
    failed_jobs integer DEFAULT 0 NOT NULL,
    enqueued_at timestamp(6) without time zone,
    finished_at timestamp(6) without time zone,
    failed_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.solid_queue_batches ALTER COLUMN id SET (pg_attver=25827296);
ALTER TABLE ONLY public.solid_queue_batches ALTER COLUMN active_job_batch_id SET (pg_attver=25827296);
ALTER TABLE ONLY public.solid_queue_batches ALTER COLUMN description SET (pg_attver=25827296);
ALTER TABLE ONLY public.solid_queue_batches ALTER COLUMN on_finish SET (pg_attver=25827296);
ALTER TABLE ONLY public.solid_queue_batches ALTER COLUMN on_success SET (pg_attver=25827296);
ALTER TABLE ONLY public.solid_queue_batches ALTER COLUMN on_failure SET (pg_attver=25827296);
ALTER TABLE ONLY public.solid_queue_batches ALTER COLUMN metadata SET (pg_attver=25827296);
ALTER TABLE ONLY public.solid_queue_batches ALTER COLUMN total_jobs SET (pg_attver=25827296);
ALTER TABLE ONLY public.solid_queue_batches ALTER COLUMN completed_jobs SET (pg_attver=25827296);
ALTER TABLE ONLY public.solid_queue_batches ALTER COLUMN failed_jobs SET (pg_attver=25827296);
ALTER TABLE ONLY public.solid_queue_batches ALTER COLUMN enqueued_at SET (pg_attver=25827296);
ALTER TABLE ONLY public.solid_queue_batches ALTER COLUMN finished_at SET (pg_attver=25827296);
ALTER TABLE ONLY public.solid_queue_batches ALTER COLUMN failed_at SET (pg_attver=25827296);
ALTER TABLE ONLY public.solid_queue_batches ALTER COLUMN created_at SET (pg_attver=25827296);
ALTER TABLE ONLY public.solid_queue_batches ALTER COLUMN updated_at SET (pg_attver=25827296);


--
-- Name: solid_queue_batches_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.solid_queue_batches_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: solid_queue_batches_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.solid_queue_batches_id_seq OWNED BY public.solid_queue_batches.id;


--
-- Name: solid_queue_blocked_executions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.solid_queue_blocked_executions (
    id bigint NOT NULL,
    job_id bigint NOT NULL,
    queue_name character varying NOT NULL,
    priority integer DEFAULT 0 NOT NULL,
    concurrency_key character varying NOT NULL,
    expires_at timestamp(6) without time zone NOT NULL,
    created_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.solid_queue_blocked_executions ALTER COLUMN id SET (pg_attver=25851064);
ALTER TABLE ONLY public.solid_queue_blocked_executions ALTER COLUMN job_id SET (pg_attver=25851064);
ALTER TABLE ONLY public.solid_queue_blocked_executions ALTER COLUMN queue_name SET (pg_attver=25851064);
ALTER TABLE ONLY public.solid_queue_blocked_executions ALTER COLUMN priority SET (pg_attver=25851064);
ALTER TABLE ONLY public.solid_queue_blocked_executions ALTER COLUMN concurrency_key SET (pg_attver=25851064);
ALTER TABLE ONLY public.solid_queue_blocked_executions ALTER COLUMN expires_at SET (pg_attver=25851064);
ALTER TABLE ONLY public.solid_queue_blocked_executions ALTER COLUMN created_at SET (pg_attver=25851064);


--
-- Name: solid_queue_blocked_executions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.solid_queue_blocked_executions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: solid_queue_blocked_executions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.solid_queue_blocked_executions_id_seq OWNED BY public.solid_queue_blocked_executions.id;


--
-- Name: solid_queue_claimed_executions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.solid_queue_claimed_executions (
    id bigint NOT NULL,
    job_id bigint NOT NULL,
    process_id bigint,
    created_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.solid_queue_claimed_executions ALTER COLUMN id SET (pg_attver=25869472);
ALTER TABLE ONLY public.solid_queue_claimed_executions ALTER COLUMN job_id SET (pg_attver=25869472);
ALTER TABLE ONLY public.solid_queue_claimed_executions ALTER COLUMN process_id SET (pg_attver=25869472);
ALTER TABLE ONLY public.solid_queue_claimed_executions ALTER COLUMN created_at SET (pg_attver=25869472);


--
-- Name: solid_queue_claimed_executions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.solid_queue_claimed_executions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: solid_queue_claimed_executions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.solid_queue_claimed_executions_id_seq OWNED BY public.solid_queue_claimed_executions.id;


--
-- Name: solid_queue_failed_executions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.solid_queue_failed_executions (
    id bigint NOT NULL,
    job_id bigint NOT NULL,
    error text,
    created_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.solid_queue_failed_executions ALTER COLUMN id SET (pg_attver=25879376);
ALTER TABLE ONLY public.solid_queue_failed_executions ALTER COLUMN job_id SET (pg_attver=25879376);
ALTER TABLE ONLY public.solid_queue_failed_executions ALTER COLUMN error SET (pg_attver=25879376);
ALTER TABLE ONLY public.solid_queue_failed_executions ALTER COLUMN created_at SET (pg_attver=25879376);


--
-- Name: solid_queue_failed_executions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.solid_queue_failed_executions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: solid_queue_failed_executions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.solid_queue_failed_executions_id_seq OWNED BY public.solid_queue_failed_executions.id;


--
-- Name: solid_queue_jobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.solid_queue_jobs (
    id bigint NOT NULL,
    queue_name character varying NOT NULL,
    class_name character varying NOT NULL,
    arguments text,
    priority integer DEFAULT 0 NOT NULL,
    active_job_id character varying,
    scheduled_at timestamp(6) without time zone,
    finished_at timestamp(6) without time zone,
    concurrency_key character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    batch_id bigint
);
ALTER TABLE ONLY public.solid_queue_jobs ALTER COLUMN id SET (pg_attver=25895624);
ALTER TABLE ONLY public.solid_queue_jobs ALTER COLUMN queue_name SET (pg_attver=25895624);
ALTER TABLE ONLY public.solid_queue_jobs ALTER COLUMN class_name SET (pg_attver=25895624);
ALTER TABLE ONLY public.solid_queue_jobs ALTER COLUMN arguments SET (pg_attver=25895624);
ALTER TABLE ONLY public.solid_queue_jobs ALTER COLUMN priority SET (pg_attver=25895624);
ALTER TABLE ONLY public.solid_queue_jobs ALTER COLUMN active_job_id SET (pg_attver=25895624);
ALTER TABLE ONLY public.solid_queue_jobs ALTER COLUMN scheduled_at SET (pg_attver=25895624);
ALTER TABLE ONLY public.solid_queue_jobs ALTER COLUMN finished_at SET (pg_attver=25895624);
ALTER TABLE ONLY public.solid_queue_jobs ALTER COLUMN concurrency_key SET (pg_attver=25895624);
ALTER TABLE ONLY public.solid_queue_jobs ALTER COLUMN created_at SET (pg_attver=25895624);
ALTER TABLE ONLY public.solid_queue_jobs ALTER COLUMN updated_at SET (pg_attver=25895624);
ALTER TABLE ONLY public.solid_queue_jobs ALTER COLUMN batch_id SET (pg_attver=25895624);


--
-- Name: solid_queue_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.solid_queue_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: solid_queue_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.solid_queue_jobs_id_seq OWNED BY public.solid_queue_jobs.id;


--
-- Name: solid_queue_pauses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.solid_queue_pauses (
    id bigint NOT NULL,
    queue_name character varying NOT NULL,
    created_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.solid_queue_pauses ALTER COLUMN id SET (pg_attver=25915368);
ALTER TABLE ONLY public.solid_queue_pauses ALTER COLUMN queue_name SET (pg_attver=25915368);
ALTER TABLE ONLY public.solid_queue_pauses ALTER COLUMN created_at SET (pg_attver=25915368);


--
-- Name: solid_queue_pauses_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.solid_queue_pauses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: solid_queue_pauses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.solid_queue_pauses_id_seq OWNED BY public.solid_queue_pauses.id;


--
-- Name: solid_queue_processes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.solid_queue_processes (
    id bigint NOT NULL,
    kind character varying NOT NULL,
    last_heartbeat_at timestamp(6) without time zone NOT NULL,
    supervisor_id bigint,
    pid integer NOT NULL,
    hostname character varying,
    metadata text,
    created_at timestamp(6) without time zone NOT NULL,
    name character varying NOT NULL
);
ALTER TABLE ONLY public.solid_queue_processes ALTER COLUMN id SET (pg_attver=25932480);
ALTER TABLE ONLY public.solid_queue_processes ALTER COLUMN kind SET (pg_attver=25932480);
ALTER TABLE ONLY public.solid_queue_processes ALTER COLUMN last_heartbeat_at SET (pg_attver=25932480);
ALTER TABLE ONLY public.solid_queue_processes ALTER COLUMN supervisor_id SET (pg_attver=25932480);
ALTER TABLE ONLY public.solid_queue_processes ALTER COLUMN pid SET (pg_attver=25932480);
ALTER TABLE ONLY public.solid_queue_processes ALTER COLUMN hostname SET (pg_attver=25932480);
ALTER TABLE ONLY public.solid_queue_processes ALTER COLUMN metadata SET (pg_attver=25932480);
ALTER TABLE ONLY public.solid_queue_processes ALTER COLUMN created_at SET (pg_attver=25932480);
ALTER TABLE ONLY public.solid_queue_processes ALTER COLUMN name SET (pg_attver=25932480);


--
-- Name: solid_queue_processes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.solid_queue_processes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: solid_queue_processes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.solid_queue_processes_id_seq OWNED BY public.solid_queue_processes.id;


--
-- Name: solid_queue_ready_executions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.solid_queue_ready_executions (
    id bigint NOT NULL,
    job_id bigint NOT NULL,
    queue_name character varying NOT NULL,
    priority integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.solid_queue_ready_executions ALTER COLUMN id SET (pg_attver=25954120);
ALTER TABLE ONLY public.solid_queue_ready_executions ALTER COLUMN job_id SET (pg_attver=25954120);
ALTER TABLE ONLY public.solid_queue_ready_executions ALTER COLUMN queue_name SET (pg_attver=25954120);
ALTER TABLE ONLY public.solid_queue_ready_executions ALTER COLUMN priority SET (pg_attver=25954120);
ALTER TABLE ONLY public.solid_queue_ready_executions ALTER COLUMN created_at SET (pg_attver=25954120);


--
-- Name: solid_queue_ready_executions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.solid_queue_ready_executions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: solid_queue_ready_executions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.solid_queue_ready_executions_id_seq OWNED BY public.solid_queue_ready_executions.id;


--
-- Name: solid_queue_recurring_executions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.solid_queue_recurring_executions (
    id bigint NOT NULL,
    job_id bigint NOT NULL,
    task_key character varying NOT NULL,
    run_at timestamp(6) without time zone NOT NULL,
    created_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.solid_queue_recurring_executions ALTER COLUMN id SET (pg_attver=25971432);
ALTER TABLE ONLY public.solid_queue_recurring_executions ALTER COLUMN job_id SET (pg_attver=25971432);
ALTER TABLE ONLY public.solid_queue_recurring_executions ALTER COLUMN task_key SET (pg_attver=25971432);
ALTER TABLE ONLY public.solid_queue_recurring_executions ALTER COLUMN run_at SET (pg_attver=25971432);
ALTER TABLE ONLY public.solid_queue_recurring_executions ALTER COLUMN created_at SET (pg_attver=25971432);


--
-- Name: solid_queue_recurring_executions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.solid_queue_recurring_executions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: solid_queue_recurring_executions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.solid_queue_recurring_executions_id_seq OWNED BY public.solid_queue_recurring_executions.id;


--
-- Name: solid_queue_recurring_tasks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.solid_queue_recurring_tasks (
    id bigint NOT NULL,
    key character varying NOT NULL,
    schedule character varying NOT NULL,
    command character varying(2048),
    class_name character varying,
    arguments text,
    queue_name character varying,
    priority integer DEFAULT 0,
    static boolean DEFAULT true NOT NULL,
    description text,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.solid_queue_recurring_tasks ALTER COLUMN id SET (pg_attver=25988784);
ALTER TABLE ONLY public.solid_queue_recurring_tasks ALTER COLUMN key SET (pg_attver=25988784);
ALTER TABLE ONLY public.solid_queue_recurring_tasks ALTER COLUMN schedule SET (pg_attver=25988784);
ALTER TABLE ONLY public.solid_queue_recurring_tasks ALTER COLUMN command SET (pg_attver=25988784);
ALTER TABLE ONLY public.solid_queue_recurring_tasks ALTER COLUMN class_name SET (pg_attver=25988784);
ALTER TABLE ONLY public.solid_queue_recurring_tasks ALTER COLUMN arguments SET (pg_attver=25988784);
ALTER TABLE ONLY public.solid_queue_recurring_tasks ALTER COLUMN queue_name SET (pg_attver=25988784);
ALTER TABLE ONLY public.solid_queue_recurring_tasks ALTER COLUMN priority SET (pg_attver=25988784);
ALTER TABLE ONLY public.solid_queue_recurring_tasks ALTER COLUMN static SET (pg_attver=25988784);
ALTER TABLE ONLY public.solid_queue_recurring_tasks ALTER COLUMN description SET (pg_attver=25988784);
ALTER TABLE ONLY public.solid_queue_recurring_tasks ALTER COLUMN created_at SET (pg_attver=25988784);
ALTER TABLE ONLY public.solid_queue_recurring_tasks ALTER COLUMN updated_at SET (pg_attver=25988784);


--
-- Name: solid_queue_recurring_tasks_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.solid_queue_recurring_tasks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: solid_queue_recurring_tasks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.solid_queue_recurring_tasks_id_seq OWNED BY public.solid_queue_recurring_tasks.id;


--
-- Name: solid_queue_scheduled_executions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.solid_queue_scheduled_executions (
    id bigint NOT NULL,
    job_id bigint NOT NULL,
    queue_name character varying NOT NULL,
    priority integer DEFAULT 0 NOT NULL,
    scheduled_at timestamp(6) without time zone NOT NULL,
    created_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.solid_queue_scheduled_executions ALTER COLUMN id SET (pg_attver=26009968);
ALTER TABLE ONLY public.solid_queue_scheduled_executions ALTER COLUMN job_id SET (pg_attver=26009968);
ALTER TABLE ONLY public.solid_queue_scheduled_executions ALTER COLUMN queue_name SET (pg_attver=26009968);
ALTER TABLE ONLY public.solid_queue_scheduled_executions ALTER COLUMN priority SET (pg_attver=26009968);
ALTER TABLE ONLY public.solid_queue_scheduled_executions ALTER COLUMN scheduled_at SET (pg_attver=26009968);
ALTER TABLE ONLY public.solid_queue_scheduled_executions ALTER COLUMN created_at SET (pg_attver=26009968);


--
-- Name: solid_queue_scheduled_executions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.solid_queue_scheduled_executions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: solid_queue_scheduled_executions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.solid_queue_scheduled_executions_id_seq OWNED BY public.solid_queue_scheduled_executions.id;


--
-- Name: solid_queue_semaphores; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.solid_queue_semaphores (
    id bigint NOT NULL,
    key character varying NOT NULL,
    value integer DEFAULT 1 NOT NULL,
    expires_at timestamp(6) without time zone NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.solid_queue_semaphores ALTER COLUMN id SET (pg_attver=26027744);
ALTER TABLE ONLY public.solid_queue_semaphores ALTER COLUMN key SET (pg_attver=26027744);
ALTER TABLE ONLY public.solid_queue_semaphores ALTER COLUMN value SET (pg_attver=26027744);
ALTER TABLE ONLY public.solid_queue_semaphores ALTER COLUMN expires_at SET (pg_attver=26027744);
ALTER TABLE ONLY public.solid_queue_semaphores ALTER COLUMN created_at SET (pg_attver=26027744);
ALTER TABLE ONLY public.solid_queue_semaphores ALTER COLUMN updated_at SET (pg_attver=26027744);


--
-- Name: solid_queue_semaphores_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.solid_queue_semaphores_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: solid_queue_semaphores_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.solid_queue_semaphores_id_seq OWNED BY public.solid_queue_semaphores.id;


--
-- Name: starburst_announcement_views; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.starburst_announcement_views (
    id bigint NOT NULL,
    user_id integer,
    announcement_id integer,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);
ALTER TABLE ONLY public.starburst_announcement_views ALTER COLUMN id SET (pg_attver=26049976);
ALTER TABLE ONLY public.starburst_announcement_views ALTER COLUMN user_id SET (pg_attver=26049976);
ALTER TABLE ONLY public.starburst_announcement_views ALTER COLUMN announcement_id SET (pg_attver=26049976);
ALTER TABLE ONLY public.starburst_announcement_views ALTER COLUMN created_at SET (pg_attver=26049976);
ALTER TABLE ONLY public.starburst_announcement_views ALTER COLUMN updated_at SET (pg_attver=26049976);


--
-- Name: starburst_announcement_views_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.starburst_announcement_views_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: starburst_announcement_views_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.starburst_announcement_views_id_seq OWNED BY public.starburst_announcement_views.id;


--
-- Name: starburst_announcements; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.starburst_announcements (
    id bigint NOT NULL,
    title text,
    body text,
    start_delivering_at timestamp without time zone,
    stop_delivering_at timestamp without time zone,
    limit_to_users text,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    category text
);
ALTER TABLE ONLY public.starburst_announcements ALTER COLUMN id SET (pg_attver=26061152);
ALTER TABLE ONLY public.starburst_announcements ALTER COLUMN title SET (pg_attver=26061152);
ALTER TABLE ONLY public.starburst_announcements ALTER COLUMN body SET (pg_attver=26061152);
ALTER TABLE ONLY public.starburst_announcements ALTER COLUMN start_delivering_at SET (pg_attver=26061152);
ALTER TABLE ONLY public.starburst_announcements ALTER COLUMN stop_delivering_at SET (pg_attver=26061152);
ALTER TABLE ONLY public.starburst_announcements ALTER COLUMN limit_to_users SET (pg_attver=26061152);
ALTER TABLE ONLY public.starburst_announcements ALTER COLUMN created_at SET (pg_attver=26061152);
ALTER TABLE ONLY public.starburst_announcements ALTER COLUMN updated_at SET (pg_attver=26061152);
ALTER TABLE ONLY public.starburst_announcements ALTER COLUMN category SET (pg_attver=26061152);


--
-- Name: starburst_announcements_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.starburst_announcements_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: starburst_announcements_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.starburst_announcements_id_seq OWNED BY public.starburst_announcements.id;


--
-- Name: team_sections; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.team_sections (
    id integer NOT NULL,
    team_id integer NOT NULL,
    section_id integer NOT NULL,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);
ALTER TABLE ONLY public.team_sections ALTER COLUMN id SET (pg_attver=26079112);
ALTER TABLE ONLY public.team_sections ALTER COLUMN team_id SET (pg_attver=26079112);
ALTER TABLE ONLY public.team_sections ALTER COLUMN section_id SET (pg_attver=26079112);
ALTER TABLE ONLY public.team_sections ALTER COLUMN created_at SET (pg_attver=26079112);
ALTER TABLE ONLY public.team_sections ALTER COLUMN updated_at SET (pg_attver=26079112);


--
-- Name: team_sections_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.team_sections_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: team_sections_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.team_sections_id_seq OWNED BY public.team_sections.id;


--
-- Name: teams; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.teams (
    id integer NOT NULL,
    club_id integer NOT NULL,
    name character varying(255),
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);
ALTER TABLE ONLY public.teams ALTER COLUMN id SET (pg_attver=26089280);
ALTER TABLE ONLY public.teams ALTER COLUMN club_id SET (pg_attver=26089280);
ALTER TABLE ONLY public.teams ALTER COLUMN name SET (pg_attver=26089280);
ALTER TABLE ONLY public.teams ALTER COLUMN created_at SET (pg_attver=26089280);
ALTER TABLE ONLY public.teams ALTER COLUMN updated_at SET (pg_attver=26089280);


--
-- Name: teams_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.teams_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: teams_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.teams_id_seq OWNED BY public.teams.id;


--
-- Name: training_invitations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.training_invitations (
    id integer NOT NULL,
    training_id integer NOT NULL,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);
ALTER TABLE ONLY public.training_invitations ALTER COLUMN id SET (pg_attver=26099440);
ALTER TABLE ONLY public.training_invitations ALTER COLUMN training_id SET (pg_attver=26099440);
ALTER TABLE ONLY public.training_invitations ALTER COLUMN created_at SET (pg_attver=26099440);
ALTER TABLE ONLY public.training_invitations ALTER COLUMN updated_at SET (pg_attver=26099440);


--
-- Name: training_invitations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.training_invitations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: training_invitations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.training_invitations_id_seq OWNED BY public.training_invitations.id;


--
-- Name: training_presences; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.training_presences (
    id integer NOT NULL,
    user_id integer NOT NULL,
    training_id integer NOT NULL,
    is_present boolean,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    presence_validated boolean
);
ALTER TABLE ONLY public.training_presences ALTER COLUMN id SET (pg_attver=26109256);
ALTER TABLE ONLY public.training_presences ALTER COLUMN user_id SET (pg_attver=26109256);
ALTER TABLE ONLY public.training_presences ALTER COLUMN training_id SET (pg_attver=26109256);
ALTER TABLE ONLY public.training_presences ALTER COLUMN is_present SET (pg_attver=26109256);
ALTER TABLE ONLY public.training_presences ALTER COLUMN created_at SET (pg_attver=26109256);
ALTER TABLE ONLY public.training_presences ALTER COLUMN updated_at SET (pg_attver=26109256);
ALTER TABLE ONLY public.training_presences ALTER COLUMN presence_validated SET (pg_attver=26109256);


--
-- Name: training_presences_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.training_presences_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: training_presences_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.training_presences_id_seq OWNED BY public.training_presences.id;


--
-- Name: trainings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.trainings (
    id integer NOT NULL,
    start_datetime timestamp without time zone NOT NULL,
    end_datetime timestamp without time zone,
    location_id integer,
    cancelled boolean DEFAULT false,
    cancel_reason text,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    max_capacity integer
);
ALTER TABLE ONLY public.trainings ALTER COLUMN id SET (pg_attver=26120072);
ALTER TABLE ONLY public.trainings ALTER COLUMN start_datetime SET (pg_attver=26120072);
ALTER TABLE ONLY public.trainings ALTER COLUMN end_datetime SET (pg_attver=26120072);
ALTER TABLE ONLY public.trainings ALTER COLUMN location_id SET (pg_attver=26120072);
ALTER TABLE ONLY public.trainings ALTER COLUMN cancelled SET (pg_attver=26120072);
ALTER TABLE ONLY public.trainings ALTER COLUMN cancel_reason SET (pg_attver=26120072);
ALTER TABLE ONLY public.trainings ALTER COLUMN created_at SET (pg_attver=26120072);
ALTER TABLE ONLY public.trainings ALTER COLUMN updated_at SET (pg_attver=26120072);
ALTER TABLE ONLY public.trainings ALTER COLUMN max_capacity SET (pg_attver=26120072);


--
-- Name: trainings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.trainings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: trainings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.trainings_id_seq OWNED BY public.trainings.id;


--
-- Name: user_championship_stats; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_championship_stats (
    id bigint NOT NULL,
    user_id bigint,
    championship_id bigint NOT NULL,
    match_played integer,
    goals integer,
    saves integer,
    goal_average integer,
    save_average integer,
    player_id character varying,
    first_name character varying,
    last_name character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.user_championship_stats ALTER COLUMN id SET (pg_attver=26140184);
ALTER TABLE ONLY public.user_championship_stats ALTER COLUMN user_id SET (pg_attver=26140184);
ALTER TABLE ONLY public.user_championship_stats ALTER COLUMN championship_id SET (pg_attver=26140184);
ALTER TABLE ONLY public.user_championship_stats ALTER COLUMN match_played SET (pg_attver=26140184);
ALTER TABLE ONLY public.user_championship_stats ALTER COLUMN goals SET (pg_attver=26140184);
ALTER TABLE ONLY public.user_championship_stats ALTER COLUMN saves SET (pg_attver=26140184);
ALTER TABLE ONLY public.user_championship_stats ALTER COLUMN goal_average SET (pg_attver=26140184);
ALTER TABLE ONLY public.user_championship_stats ALTER COLUMN save_average SET (pg_attver=26140184);
ALTER TABLE ONLY public.user_championship_stats ALTER COLUMN player_id SET (pg_attver=26140184);
ALTER TABLE ONLY public.user_championship_stats ALTER COLUMN first_name SET (pg_attver=26140184);
ALTER TABLE ONLY public.user_championship_stats ALTER COLUMN last_name SET (pg_attver=26140184);
ALTER TABLE ONLY public.user_championship_stats ALTER COLUMN created_at SET (pg_attver=26140184);
ALTER TABLE ONLY public.user_championship_stats ALTER COLUMN updated_at SET (pg_attver=26140184);


--
-- Name: user_championship_stats_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.user_championship_stats_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_championship_stats_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.user_championship_stats_id_seq OWNED BY public.user_championship_stats.id;


--
-- Name: user_channel_messages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_channel_messages (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    channel_id bigint NOT NULL,
    message_id bigint NOT NULL,
    read boolean DEFAULT false NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.user_channel_messages ALTER COLUMN id SET (pg_attver=26160440);
ALTER TABLE ONLY public.user_channel_messages ALTER COLUMN user_id SET (pg_attver=26160440);
ALTER TABLE ONLY public.user_channel_messages ALTER COLUMN channel_id SET (pg_attver=26160440);
ALTER TABLE ONLY public.user_channel_messages ALTER COLUMN message_id SET (pg_attver=26160440);
ALTER TABLE ONLY public.user_channel_messages ALTER COLUMN read SET (pg_attver=26160440);
ALTER TABLE ONLY public.user_channel_messages ALTER COLUMN created_at SET (pg_attver=26160440);
ALTER TABLE ONLY public.user_channel_messages ALTER COLUMN updated_at SET (pg_attver=26160440);


--
-- Name: user_channel_messages_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.user_channel_messages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_channel_messages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.user_channel_messages_id_seq OWNED BY public.user_channel_messages.id;


--
-- Name: user_contact_emails; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_contact_emails (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    email character varying NOT NULL,
    label character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    last_link_sent_at timestamp(6) without time zone
);
ALTER TABLE ONLY public.user_contact_emails ALTER COLUMN id SET (pg_attver=26172080);
ALTER TABLE ONLY public.user_contact_emails ALTER COLUMN user_id SET (pg_attver=26172080);
ALTER TABLE ONLY public.user_contact_emails ALTER COLUMN email SET (pg_attver=26172080);
ALTER TABLE ONLY public.user_contact_emails ALTER COLUMN label SET (pg_attver=26172080);
ALTER TABLE ONLY public.user_contact_emails ALTER COLUMN created_at SET (pg_attver=26172080);
ALTER TABLE ONLY public.user_contact_emails ALTER COLUMN updated_at SET (pg_attver=26172080);
ALTER TABLE ONLY public.user_contact_emails ALTER COLUMN last_link_sent_at SET (pg_attver=26172080);


--
-- Name: user_contact_emails_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.user_contact_emails_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_contact_emails_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.user_contact_emails_id_seq OWNED BY public.user_contact_emails.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id integer NOT NULL,
    email character varying(255) DEFAULT ''::character varying NOT NULL,
    encrypted_password character varying(255) DEFAULT ''::character varying,
    reset_password_token character varying(255),
    reset_password_sent_at timestamp without time zone,
    remember_created_at timestamp without time zone,
    sign_in_count integer DEFAULT 0 NOT NULL,
    current_sign_in_at timestamp without time zone,
    last_sign_in_at timestamp without time zone,
    current_sign_in_ip character varying(255),
    last_sign_in_ip character varying(255),
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    first_name character varying(255),
    last_name character varying(255),
    nickname character varying(255),
    phone_number character varying(255),
    authentication_token character varying(255),
    invitation_token character varying(255),
    invitation_created_at timestamp without time zone,
    invitation_sent_at timestamp without time zone,
    invitation_accepted_at timestamp without time zone,
    invitation_limit integer,
    invited_by_id integer,
    invited_by_type character varying(255),
    invitations_count integer DEFAULT 0,
    super_admin boolean DEFAULT false NOT NULL,
    new_design boolean DEFAULT false NOT NULL,
    last_announcement_seen_at timestamp(6) without time zone
);
ALTER TABLE ONLY public.users ALTER COLUMN id SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN email SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN encrypted_password SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN reset_password_token SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN reset_password_sent_at SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN remember_created_at SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN sign_in_count SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN current_sign_in_at SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN last_sign_in_at SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN current_sign_in_ip SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN last_sign_in_ip SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN created_at SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN updated_at SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN first_name SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN last_name SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN nickname SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN phone_number SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN authentication_token SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN invitation_token SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN invitation_created_at SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN invitation_sent_at SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN invitation_accepted_at SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN invitation_limit SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN invited_by_id SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN invited_by_type SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN invitations_count SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN super_admin SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN new_design SET (pg_attver=26194280);
ALTER TABLE ONLY public.users ALTER COLUMN last_announcement_seen_at SET (pg_attver=26194280);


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
-- Name: webpush_subscriptions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.webpush_subscriptions (
    id bigint NOT NULL,
    endpoint character varying,
    p256dh_key character varying,
    auth_key character varying,
    user_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);
ALTER TABLE ONLY public.webpush_subscriptions ALTER COLUMN id SET (pg_attver=26227192);
ALTER TABLE ONLY public.webpush_subscriptions ALTER COLUMN endpoint SET (pg_attver=26227192);
ALTER TABLE ONLY public.webpush_subscriptions ALTER COLUMN p256dh_key SET (pg_attver=26227192);
ALTER TABLE ONLY public.webpush_subscriptions ALTER COLUMN auth_key SET (pg_attver=26227192);
ALTER TABLE ONLY public.webpush_subscriptions ALTER COLUMN user_id SET (pg_attver=26227192);
ALTER TABLE ONLY public.webpush_subscriptions ALTER COLUMN created_at SET (pg_attver=26227192);
ALTER TABLE ONLY public.webpush_subscriptions ALTER COLUMN updated_at SET (pg_attver=26227192);


--
-- Name: webpush_subscriptions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.webpush_subscriptions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: webpush_subscriptions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.webpush_subscriptions_id_seq OWNED BY public.webpush_subscriptions.id;


--
-- Name: absences id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.absences ALTER COLUMN id SET DEFAULT nextval('public.absences_id_seq'::regclass);


--
-- Name: action_text_rich_texts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.action_text_rich_texts ALTER COLUMN id SET DEFAULT nextval('public.action_text_rich_texts_id_seq'::regclass);


--
-- Name: active_admin_comments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_admin_comments ALTER COLUMN id SET DEFAULT nextval('public.active_admin_comments_id_seq'::regclass);


--
-- Name: active_storage_attachments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN id SET DEFAULT nextval('public.active_storage_attachments_id_seq'::regclass);


--
-- Name: active_storage_blobs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN id SET DEFAULT nextval('public.active_storage_blobs_id_seq'::regclass);


--
-- Name: active_storage_variant_records id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_variant_records ALTER COLUMN id SET DEFAULT nextval('public.active_storage_variant_records_id_seq'::regclass);


--
-- Name: blocked_addresses id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blocked_addresses ALTER COLUMN id SET DEFAULT nextval('public.blocked_addresses_id_seq'::regclass);


--
-- Name: burns id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.burns ALTER COLUMN id SET DEFAULT nextval('public.burns_id_seq'::regclass);


--
-- Name: calendars id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.calendars ALTER COLUMN id SET DEFAULT nextval('public.calendars_id_seq'::regclass);


--
-- Name: championship_group_championships id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.championship_group_championships ALTER COLUMN id SET DEFAULT nextval('public.championship_group_championships_id_seq'::regclass);


--
-- Name: championship_groups id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.championship_groups ALTER COLUMN id SET DEFAULT nextval('public.championship_groups_id_seq'::regclass);


--
-- Name: championships id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.championships ALTER COLUMN id SET DEFAULT nextval('public.championships_id_seq'::regclass);


--
-- Name: channels id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.channels ALTER COLUMN id SET DEFAULT nextval('public.channels_id_seq'::regclass);


--
-- Name: club_admin_roles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.club_admin_roles ALTER COLUMN id SET DEFAULT nextval('public.club_admin_roles_id_seq'::regclass);


--
-- Name: club_announcements id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.club_announcements ALTER COLUMN id SET DEFAULT nextval('public.club_announcements_id_seq'::regclass);


--
-- Name: club_documents id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.club_documents ALTER COLUMN id SET DEFAULT nextval('public.club_documents_id_seq'::regclass);


--
-- Name: club_events id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.club_events ALTER COLUMN id SET DEFAULT nextval('public.club_events_id_seq'::regclass);


--
-- Name: clubs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.clubs ALTER COLUMN id SET DEFAULT nextval('public.clubs_id_seq'::regclass);


--
-- Name: contact_messages id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contact_messages ALTER COLUMN id SET DEFAULT nextval('public.contact_messages_id_seq'::regclass);


--
-- Name: days id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.days ALTER COLUMN id SET DEFAULT nextval('public.days_id_seq'::regclass);


--
-- Name: document_folders id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document_folders ALTER COLUMN id SET DEFAULT nextval('public.document_folders_id_seq'::regclass);


--
-- Name: duty_tasks id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.duty_tasks ALTER COLUMN id SET DEFAULT nextval('public.duty_tasks_id_seq'::regclass);


--
-- Name: enrolled_team_championships id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.enrolled_team_championships ALTER COLUMN id SET DEFAULT nextval('public.enrolled_team_championships_id_seq'::regclass);


--
-- Name: group_memberships id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.group_memberships ALTER COLUMN id SET DEFAULT nextval('public.group_memberships_id_seq'::regclass);


--
-- Name: group_trainings id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.group_trainings ALTER COLUMN id SET DEFAULT nextval('public.group_trainings_id_seq'::regclass);


--
-- Name: groups id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.groups ALTER COLUMN id SET DEFAULT nextval('public.groups_id_seq'::regclass);


--
-- Name: locations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.locations ALTER COLUMN id SET DEFAULT nextval('public.locations_id_seq'::regclass);


--
-- Name: match_availabilities id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match_availabilities ALTER COLUMN id SET DEFAULT nextval('public.match_availabilities_id_seq'::regclass);


--
-- Name: match_invitations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match_invitations ALTER COLUMN id SET DEFAULT nextval('public.match_invitations_id_seq'::regclass);


--
-- Name: match_selections id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match_selections ALTER COLUMN id SET DEFAULT nextval('public.match_selections_id_seq'::regclass);


--
-- Name: matches id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.matches ALTER COLUMN id SET DEFAULT nextval('public.matches_id_seq'::regclass);


--
-- Name: math_trainer_answer_fights id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_answer_fights ALTER COLUMN id SET DEFAULT nextval('public.math_trainer_answer_fights_id_seq'::regclass);


--
-- Name: math_trainer_answers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_answers ALTER COLUMN id SET DEFAULT nextval('public.math_trainer_answers_id_seq'::regclass);


--
-- Name: math_trainer_answers_sessions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_answers_sessions ALTER COLUMN id SET DEFAULT nextval('public.math_trainer_answers_sessions_id_seq'::regclass);


--
-- Name: math_trainer_card_session_problems id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_card_session_problems ALTER COLUMN id SET DEFAULT nextval('public.math_trainer_card_session_problems_id_seq'::regclass);


--
-- Name: math_trainer_card_sessions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_card_sessions ALTER COLUMN id SET DEFAULT nextval('public.math_trainer_card_sessions_id_seq'::regclass);


--
-- Name: math_trainer_fight_opponents id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_fight_opponents ALTER COLUMN id SET DEFAULT nextval('public.math_trainer_fight_opponents_id_seq'::regclass);


--
-- Name: math_trainer_fights id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_fights ALTER COLUMN id SET DEFAULT nextval('public.math_trainer_fights_id_seq'::regclass);


--
-- Name: math_trainer_problems id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_problems ALTER COLUMN id SET DEFAULT nextval('public.math_trainer_problems_id_seq'::regclass);


--
-- Name: math_trainer_time_sessions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_time_sessions ALTER COLUMN id SET DEFAULT nextval('public.math_trainer_time_sessions_id_seq'::regclass);


--
-- Name: math_trainer_users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_users ALTER COLUMN id SET DEFAULT nextval('public.math_trainer_users_id_seq'::regclass);


--
-- Name: messages id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages ALTER COLUMN id SET DEFAULT nextval('public.messages_id_seq'::regclass);


--
-- Name: news_articles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.news_articles ALTER COLUMN id SET DEFAULT nextval('public.news_articles_id_seq'::regclass);


--
-- Name: participations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.participations ALTER COLUMN id SET DEFAULT nextval('public.participations_id_seq'::regclass);


--
-- Name: passeport_availability_checks id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.passeport_availability_checks ALTER COLUMN id SET DEFAULT nextval('public.passeport_availability_checks_id_seq'::regclass);


--
-- Name: player_match_stats id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player_match_stats ALTER COLUMN id SET DEFAULT nextval('public.player_match_stats_id_seq'::regclass);


--
-- Name: resajaaf_action_text_rich_texts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_action_text_rich_texts ALTER COLUMN id SET DEFAULT nextval('public.resajaaf_action_text_rich_texts_id_seq'::regclass);


--
-- Name: resajaaf_active_storage_attachments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_active_storage_attachments ALTER COLUMN id SET DEFAULT nextval('public.resajaaf_active_storage_attachments_id_seq'::regclass);


--
-- Name: resajaaf_active_storage_blobs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_active_storage_blobs ALTER COLUMN id SET DEFAULT nextval('public.resajaaf_active_storage_blobs_id_seq'::regclass);


--
-- Name: resajaaf_active_storage_variant_records id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_active_storage_variant_records ALTER COLUMN id SET DEFAULT nextval('public.resajaaf_active_storage_variant_records_id_seq'::regclass);


--
-- Name: resajaaf_events id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_events ALTER COLUMN id SET DEFAULT nextval('public.resajaaf_events_id_seq'::regclass);


--
-- Name: resajaaf_identities id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_identities ALTER COLUMN id SET DEFAULT nextval('public.resajaaf_identities_id_seq'::regclass);


--
-- Name: resajaaf_pack_participations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_pack_participations ALTER COLUMN id SET DEFAULT nextval('public.resajaaf_pack_participations_id_seq'::regclass);


--
-- Name: resajaaf_packs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_packs ALTER COLUMN id SET DEFAULT nextval('public.resajaaf_packs_id_seq'::regclass);


--
-- Name: resajaaf_participations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_participations ALTER COLUMN id SET DEFAULT nextval('public.resajaaf_participations_id_seq'::regclass);


--
-- Name: resajaaf_users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_users ALTER COLUMN id SET DEFAULT nextval('public.resajaaf_users_id_seq'::regclass);


--
-- Name: resajaaf_webpush_subscriptions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_webpush_subscriptions ALTER COLUMN id SET DEFAULT nextval('public.resajaaf_webpush_subscriptions_id_seq'::regclass);


--
-- Name: scrapped_rankings id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.scrapped_rankings ALTER COLUMN id SET DEFAULT nextval('public.scrapped_rankings_id_seq'::regclass);


--
-- Name: seasons id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.seasons ALTER COLUMN id SET DEFAULT nextval('public.seasons_id_seq'::regclass);


--
-- Name: section_trainings id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.section_trainings ALTER COLUMN id SET DEFAULT nextval('public.section_trainings_id_seq'::regclass);


--
-- Name: section_user_invitations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.section_user_invitations ALTER COLUMN id SET DEFAULT nextval('public.section_user_invitations_id_seq'::regclass);


--
-- Name: sections id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sections ALTER COLUMN id SET DEFAULT nextval('public.sections_id_seq'::regclass);


--
-- Name: selections id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.selections ALTER COLUMN id SET DEFAULT nextval('public.selections_id_seq'::regclass);


--
-- Name: shop_order_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shop_order_items ALTER COLUMN id SET DEFAULT nextval('public.shop_order_items_id_seq'::regclass);


--
-- Name: shop_orders id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shop_orders ALTER COLUMN id SET DEFAULT nextval('public.shop_orders_id_seq'::regclass);


--
-- Name: shop_products id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shop_products ALTER COLUMN id SET DEFAULT nextval('public.shop_products_id_seq'::regclass);


--
-- Name: sms_notifications id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sms_notifications ALTER COLUMN id SET DEFAULT nextval('public.sms_notifications_id_seq'::regclass);


--
-- Name: solid_cable_messages id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_cable_messages ALTER COLUMN id SET DEFAULT nextval('public.solid_cable_messages_id_seq'::regclass);


--
-- Name: solid_cache_entries id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_cache_entries ALTER COLUMN id SET DEFAULT nextval('public.solid_cache_entries_id_seq'::regclass);


--
-- Name: solid_queue_batch_executions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_batch_executions ALTER COLUMN id SET DEFAULT nextval('public.solid_queue_batch_executions_id_seq'::regclass);


--
-- Name: solid_queue_batches id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_batches ALTER COLUMN id SET DEFAULT nextval('public.solid_queue_batches_id_seq'::regclass);


--
-- Name: solid_queue_blocked_executions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_blocked_executions ALTER COLUMN id SET DEFAULT nextval('public.solid_queue_blocked_executions_id_seq'::regclass);


--
-- Name: solid_queue_claimed_executions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_claimed_executions ALTER COLUMN id SET DEFAULT nextval('public.solid_queue_claimed_executions_id_seq'::regclass);


--
-- Name: solid_queue_failed_executions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_failed_executions ALTER COLUMN id SET DEFAULT nextval('public.solid_queue_failed_executions_id_seq'::regclass);


--
-- Name: solid_queue_jobs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_jobs ALTER COLUMN id SET DEFAULT nextval('public.solid_queue_jobs_id_seq'::regclass);


--
-- Name: solid_queue_pauses id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_pauses ALTER COLUMN id SET DEFAULT nextval('public.solid_queue_pauses_id_seq'::regclass);


--
-- Name: solid_queue_processes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_processes ALTER COLUMN id SET DEFAULT nextval('public.solid_queue_processes_id_seq'::regclass);


--
-- Name: solid_queue_ready_executions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_ready_executions ALTER COLUMN id SET DEFAULT nextval('public.solid_queue_ready_executions_id_seq'::regclass);


--
-- Name: solid_queue_recurring_executions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_recurring_executions ALTER COLUMN id SET DEFAULT nextval('public.solid_queue_recurring_executions_id_seq'::regclass);


--
-- Name: solid_queue_recurring_tasks id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_recurring_tasks ALTER COLUMN id SET DEFAULT nextval('public.solid_queue_recurring_tasks_id_seq'::regclass);


--
-- Name: solid_queue_scheduled_executions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_scheduled_executions ALTER COLUMN id SET DEFAULT nextval('public.solid_queue_scheduled_executions_id_seq'::regclass);


--
-- Name: solid_queue_semaphores id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_semaphores ALTER COLUMN id SET DEFAULT nextval('public.solid_queue_semaphores_id_seq'::regclass);


--
-- Name: starburst_announcement_views id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.starburst_announcement_views ALTER COLUMN id SET DEFAULT nextval('public.starburst_announcement_views_id_seq'::regclass);


--
-- Name: starburst_announcements id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.starburst_announcements ALTER COLUMN id SET DEFAULT nextval('public.starburst_announcements_id_seq'::regclass);


--
-- Name: team_sections id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.team_sections ALTER COLUMN id SET DEFAULT nextval('public.team_sections_id_seq'::regclass);


--
-- Name: teams id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teams ALTER COLUMN id SET DEFAULT nextval('public.teams_id_seq'::regclass);


--
-- Name: training_invitations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.training_invitations ALTER COLUMN id SET DEFAULT nextval('public.training_invitations_id_seq'::regclass);


--
-- Name: training_presences id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.training_presences ALTER COLUMN id SET DEFAULT nextval('public.training_presences_id_seq'::regclass);


--
-- Name: trainings id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.trainings ALTER COLUMN id SET DEFAULT nextval('public.trainings_id_seq'::regclass);


--
-- Name: user_championship_stats id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_championship_stats ALTER COLUMN id SET DEFAULT nextval('public.user_championship_stats_id_seq'::regclass);


--
-- Name: user_channel_messages id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_channel_messages ALTER COLUMN id SET DEFAULT nextval('public.user_channel_messages_id_seq'::regclass);


--
-- Name: user_contact_emails id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_contact_emails ALTER COLUMN id SET DEFAULT nextval('public.user_contact_emails_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: webpush_subscriptions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.webpush_subscriptions ALTER COLUMN id SET DEFAULT nextval('public.webpush_subscriptions_id_seq'::regclass);


--
-- Name: absences absences_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.absences
    ADD CONSTRAINT absences_pkey PRIMARY KEY (id);


--
-- Name: action_text_rich_texts action_text_rich_texts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.action_text_rich_texts
    ADD CONSTRAINT action_text_rich_texts_pkey PRIMARY KEY (id);


--
-- Name: active_admin_comments active_admin_comments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_admin_comments
    ADD CONSTRAINT active_admin_comments_pkey PRIMARY KEY (id);


--
-- Name: active_storage_attachments active_storage_attachments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_attachments
    ADD CONSTRAINT active_storage_attachments_pkey PRIMARY KEY (id);


--
-- Name: active_storage_blobs active_storage_blobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_blobs
    ADD CONSTRAINT active_storage_blobs_pkey PRIMARY KEY (id);


--
-- Name: active_storage_variant_records active_storage_variant_records_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_variant_records
    ADD CONSTRAINT active_storage_variant_records_pkey PRIMARY KEY (id);


--
-- Name: ar_internal_metadata ar_internal_metadata_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ar_internal_metadata
    ADD CONSTRAINT ar_internal_metadata_pkey PRIMARY KEY (key);


--
-- Name: blocked_addresses blocked_addresses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blocked_addresses
    ADD CONSTRAINT blocked_addresses_pkey PRIMARY KEY (id);


--
-- Name: burns burns_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.burns
    ADD CONSTRAINT burns_pkey PRIMARY KEY (id);


--
-- Name: calendars calendars_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.calendars
    ADD CONSTRAINT calendars_pkey PRIMARY KEY (id);


--
-- Name: championship_group_championships championship_group_championships_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.championship_group_championships
    ADD CONSTRAINT championship_group_championships_pkey PRIMARY KEY (id);


--
-- Name: championship_groups championship_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.championship_groups
    ADD CONSTRAINT championship_groups_pkey PRIMARY KEY (id);


--
-- Name: championships championships_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.championships
    ADD CONSTRAINT championships_pkey PRIMARY KEY (id);


--
-- Name: channels channels_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.channels
    ADD CONSTRAINT channels_pkey PRIMARY KEY (id);


--
-- Name: club_admin_roles club_admin_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.club_admin_roles
    ADD CONSTRAINT club_admin_roles_pkey PRIMARY KEY (id);


--
-- Name: club_announcements club_announcements_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.club_announcements
    ADD CONSTRAINT club_announcements_pkey PRIMARY KEY (id);


--
-- Name: club_documents club_documents_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.club_documents
    ADD CONSTRAINT club_documents_pkey PRIMARY KEY (id);


--
-- Name: club_events club_events_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.club_events
    ADD CONSTRAINT club_events_pkey PRIMARY KEY (id);


--
-- Name: clubs clubs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.clubs
    ADD CONSTRAINT clubs_pkey PRIMARY KEY (id);


--
-- Name: contact_messages contact_messages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contact_messages
    ADD CONSTRAINT contact_messages_pkey PRIMARY KEY (id);


--
-- Name: days days_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.days
    ADD CONSTRAINT days_pkey PRIMARY KEY (id);


--
-- Name: document_folders document_folders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document_folders
    ADD CONSTRAINT document_folders_pkey PRIMARY KEY (id);


--
-- Name: duty_tasks duty_tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.duty_tasks
    ADD CONSTRAINT duty_tasks_pkey PRIMARY KEY (id);


--
-- Name: enrolled_team_championships enrolled_team_championships_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.enrolled_team_championships
    ADD CONSTRAINT enrolled_team_championships_pkey PRIMARY KEY (id);


--
-- Name: group_memberships group_memberships_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.group_memberships
    ADD CONSTRAINT group_memberships_pkey PRIMARY KEY (id);


--
-- Name: group_trainings group_trainings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.group_trainings
    ADD CONSTRAINT group_trainings_pkey PRIMARY KEY (id);


--
-- Name: groups groups_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.groups
    ADD CONSTRAINT groups_pkey PRIMARY KEY (id);


--
-- Name: locations locations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.locations
    ADD CONSTRAINT locations_pkey PRIMARY KEY (id);


--
-- Name: match_availabilities match_availabilities_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match_availabilities
    ADD CONSTRAINT match_availabilities_pkey PRIMARY KEY (id);


--
-- Name: match_invitations match_invitations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match_invitations
    ADD CONSTRAINT match_invitations_pkey PRIMARY KEY (id);


--
-- Name: match_selections match_selections_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match_selections
    ADD CONSTRAINT match_selections_pkey PRIMARY KEY (id);


--
-- Name: matches matches_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.matches
    ADD CONSTRAINT matches_pkey PRIMARY KEY (id);


--
-- Name: math_trainer_answer_fights math_trainer_answer_fights_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_answer_fights
    ADD CONSTRAINT math_trainer_answer_fights_pkey PRIMARY KEY (id);


--
-- Name: math_trainer_answers math_trainer_answers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_answers
    ADD CONSTRAINT math_trainer_answers_pkey PRIMARY KEY (id);


--
-- Name: math_trainer_answers_sessions math_trainer_answers_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_answers_sessions
    ADD CONSTRAINT math_trainer_answers_sessions_pkey PRIMARY KEY (id);


--
-- Name: math_trainer_ar_internal_metadata math_trainer_ar_internal_metadata_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_ar_internal_metadata
    ADD CONSTRAINT math_trainer_ar_internal_metadata_pkey PRIMARY KEY (key);


--
-- Name: math_trainer_card_session_problems math_trainer_card_session_problems_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_card_session_problems
    ADD CONSTRAINT math_trainer_card_session_problems_pkey PRIMARY KEY (id);


--
-- Name: math_trainer_card_sessions math_trainer_card_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_card_sessions
    ADD CONSTRAINT math_trainer_card_sessions_pkey PRIMARY KEY (id);


--
-- Name: math_trainer_fight_opponents math_trainer_fight_opponents_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_fight_opponents
    ADD CONSTRAINT math_trainer_fight_opponents_pkey PRIMARY KEY (id);


--
-- Name: math_trainer_fights math_trainer_fights_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_fights
    ADD CONSTRAINT math_trainer_fights_pkey PRIMARY KEY (id);


--
-- Name: math_trainer_problems math_trainer_problems_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_problems
    ADD CONSTRAINT math_trainer_problems_pkey PRIMARY KEY (id);


--
-- Name: math_trainer_schema_migrations math_trainer_schema_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_schema_migrations
    ADD CONSTRAINT math_trainer_schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: math_trainer_time_sessions math_trainer_time_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_time_sessions
    ADD CONSTRAINT math_trainer_time_sessions_pkey PRIMARY KEY (id);


--
-- Name: math_trainer_users math_trainer_users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_users
    ADD CONSTRAINT math_trainer_users_pkey PRIMARY KEY (id);


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id);


--
-- Name: news_articles news_articles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.news_articles
    ADD CONSTRAINT news_articles_pkey PRIMARY KEY (id);


--
-- Name: participations participations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.participations
    ADD CONSTRAINT participations_pkey PRIMARY KEY (id);


--
-- Name: passeport_availability_checks passeport_availability_checks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.passeport_availability_checks
    ADD CONSTRAINT passeport_availability_checks_pkey PRIMARY KEY (id);


--
-- Name: player_match_stats player_match_stats_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player_match_stats
    ADD CONSTRAINT player_match_stats_pkey PRIMARY KEY (id);


--
-- Name: resajaaf_action_text_rich_texts resajaaf_action_text_rich_texts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_action_text_rich_texts
    ADD CONSTRAINT resajaaf_action_text_rich_texts_pkey PRIMARY KEY (id);


--
-- Name: resajaaf_active_storage_attachments resajaaf_active_storage_attachments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_active_storage_attachments
    ADD CONSTRAINT resajaaf_active_storage_attachments_pkey PRIMARY KEY (id);


--
-- Name: resajaaf_active_storage_blobs resajaaf_active_storage_blobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_active_storage_blobs
    ADD CONSTRAINT resajaaf_active_storage_blobs_pkey PRIMARY KEY (id);


--
-- Name: resajaaf_active_storage_variant_records resajaaf_active_storage_variant_records_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_active_storage_variant_records
    ADD CONSTRAINT resajaaf_active_storage_variant_records_pkey PRIMARY KEY (id);


--
-- Name: resajaaf_ar_internal_metadata resajaaf_ar_internal_metadata_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_ar_internal_metadata
    ADD CONSTRAINT resajaaf_ar_internal_metadata_pkey PRIMARY KEY (key);


--
-- Name: resajaaf_events resajaaf_events_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_events
    ADD CONSTRAINT resajaaf_events_pkey PRIMARY KEY (id);


--
-- Name: resajaaf_identities resajaaf_identities_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_identities
    ADD CONSTRAINT resajaaf_identities_pkey PRIMARY KEY (id);


--
-- Name: resajaaf_pack_participations resajaaf_pack_participations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_pack_participations
    ADD CONSTRAINT resajaaf_pack_participations_pkey PRIMARY KEY (id);


--
-- Name: resajaaf_packs resajaaf_packs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_packs
    ADD CONSTRAINT resajaaf_packs_pkey PRIMARY KEY (id);


--
-- Name: resajaaf_participations resajaaf_participations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_participations
    ADD CONSTRAINT resajaaf_participations_pkey PRIMARY KEY (id);


--
-- Name: resajaaf_schema_migrations resajaaf_schema_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_schema_migrations
    ADD CONSTRAINT resajaaf_schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: resajaaf_users resajaaf_users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_users
    ADD CONSTRAINT resajaaf_users_pkey PRIMARY KEY (id);


--
-- Name: resajaaf_webpush_subscriptions resajaaf_webpush_subscriptions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_webpush_subscriptions
    ADD CONSTRAINT resajaaf_webpush_subscriptions_pkey PRIMARY KEY (id);


--
-- Name: scrapped_rankings scrapped_rankings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.scrapped_rankings
    ADD CONSTRAINT scrapped_rankings_pkey PRIMARY KEY (id);


--
-- Name: seasons seasons_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.seasons
    ADD CONSTRAINT seasons_pkey PRIMARY KEY (id);


--
-- Name: section_trainings section_trainings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.section_trainings
    ADD CONSTRAINT section_trainings_pkey PRIMARY KEY (id);


--
-- Name: section_user_invitations section_user_invitations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.section_user_invitations
    ADD CONSTRAINT section_user_invitations_pkey PRIMARY KEY (id);


--
-- Name: sections sections_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sections
    ADD CONSTRAINT sections_pkey PRIMARY KEY (id);


--
-- Name: selections selections_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.selections
    ADD CONSTRAINT selections_pkey PRIMARY KEY (id);


--
-- Name: shop_order_items shop_order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shop_order_items
    ADD CONSTRAINT shop_order_items_pkey PRIMARY KEY (id);


--
-- Name: shop_orders shop_orders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shop_orders
    ADD CONSTRAINT shop_orders_pkey PRIMARY KEY (id);


--
-- Name: shop_products shop_products_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shop_products
    ADD CONSTRAINT shop_products_pkey PRIMARY KEY (id);


--
-- Name: sms_notifications sms_notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sms_notifications
    ADD CONSTRAINT sms_notifications_pkey PRIMARY KEY (id);


--
-- Name: solid_cable_messages solid_cable_messages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_cable_messages
    ADD CONSTRAINT solid_cable_messages_pkey PRIMARY KEY (id);


--
-- Name: solid_cache_entries solid_cache_entries_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_cache_entries
    ADD CONSTRAINT solid_cache_entries_pkey PRIMARY KEY (id);


--
-- Name: solid_queue_batch_executions solid_queue_batch_executions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_batch_executions
    ADD CONSTRAINT solid_queue_batch_executions_pkey PRIMARY KEY (id);


--
-- Name: solid_queue_batches solid_queue_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_batches
    ADD CONSTRAINT solid_queue_batches_pkey PRIMARY KEY (id);


--
-- Name: solid_queue_blocked_executions solid_queue_blocked_executions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_blocked_executions
    ADD CONSTRAINT solid_queue_blocked_executions_pkey PRIMARY KEY (id);


--
-- Name: solid_queue_claimed_executions solid_queue_claimed_executions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_claimed_executions
    ADD CONSTRAINT solid_queue_claimed_executions_pkey PRIMARY KEY (id);


--
-- Name: solid_queue_failed_executions solid_queue_failed_executions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_failed_executions
    ADD CONSTRAINT solid_queue_failed_executions_pkey PRIMARY KEY (id);


--
-- Name: solid_queue_jobs solid_queue_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_jobs
    ADD CONSTRAINT solid_queue_jobs_pkey PRIMARY KEY (id);


--
-- Name: solid_queue_pauses solid_queue_pauses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_pauses
    ADD CONSTRAINT solid_queue_pauses_pkey PRIMARY KEY (id);


--
-- Name: solid_queue_processes solid_queue_processes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_processes
    ADD CONSTRAINT solid_queue_processes_pkey PRIMARY KEY (id);


--
-- Name: solid_queue_ready_executions solid_queue_ready_executions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_ready_executions
    ADD CONSTRAINT solid_queue_ready_executions_pkey PRIMARY KEY (id);


--
-- Name: solid_queue_recurring_executions solid_queue_recurring_executions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_recurring_executions
    ADD CONSTRAINT solid_queue_recurring_executions_pkey PRIMARY KEY (id);


--
-- Name: solid_queue_recurring_tasks solid_queue_recurring_tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_recurring_tasks
    ADD CONSTRAINT solid_queue_recurring_tasks_pkey PRIMARY KEY (id);


--
-- Name: solid_queue_scheduled_executions solid_queue_scheduled_executions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_scheduled_executions
    ADD CONSTRAINT solid_queue_scheduled_executions_pkey PRIMARY KEY (id);


--
-- Name: solid_queue_semaphores solid_queue_semaphores_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_semaphores
    ADD CONSTRAINT solid_queue_semaphores_pkey PRIMARY KEY (id);


--
-- Name: starburst_announcement_views starburst_announcement_views_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.starburst_announcement_views
    ADD CONSTRAINT starburst_announcement_views_pkey PRIMARY KEY (id);


--
-- Name: starburst_announcements starburst_announcements_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.starburst_announcements
    ADD CONSTRAINT starburst_announcements_pkey PRIMARY KEY (id);


--
-- Name: team_sections team_sections_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.team_sections
    ADD CONSTRAINT team_sections_pkey PRIMARY KEY (id);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (id);


--
-- Name: training_presences training_availabilities_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.training_presences
    ADD CONSTRAINT training_availabilities_pkey PRIMARY KEY (id);


--
-- Name: training_invitations training_invitations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.training_invitations
    ADD CONSTRAINT training_invitations_pkey PRIMARY KEY (id);


--
-- Name: trainings trainings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.trainings
    ADD CONSTRAINT trainings_pkey PRIMARY KEY (id);


--
-- Name: user_championship_stats user_championship_stats_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_championship_stats
    ADD CONSTRAINT user_championship_stats_pkey PRIMARY KEY (id);


--
-- Name: user_channel_messages user_channel_messages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_channel_messages
    ADD CONSTRAINT user_channel_messages_pkey PRIMARY KEY (id);


--
-- Name: user_contact_emails user_contact_emails_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_contact_emails
    ADD CONSTRAINT user_contact_emails_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: webpush_subscriptions webpush_subscriptions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.webpush_subscriptions
    ADD CONSTRAINT webpush_subscriptions_pkey PRIMARY KEY (id);


--
-- Name: index_absences_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_absences_on_user_id ON public.absences USING btree (user_id);


--
-- Name: index_action_text_rich_texts_uniqueness; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_action_text_rich_texts_uniqueness ON public.action_text_rich_texts USING btree (record_type, record_id, name);


--
-- Name: index_active_admin_comments_on_author_type_and_author_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_active_admin_comments_on_author_type_and_author_id ON public.active_admin_comments USING btree (author_type, author_id);


--
-- Name: index_active_admin_comments_on_namespace; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_active_admin_comments_on_namespace ON public.active_admin_comments USING btree (namespace);


--
-- Name: index_active_admin_comments_on_resource_type_and_resource_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_active_admin_comments_on_resource_type_and_resource_id ON public.active_admin_comments USING btree (resource_type, resource_id);


--
-- Name: index_active_storage_attachments_on_blob_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_active_storage_attachments_on_blob_id ON public.active_storage_attachments USING btree (blob_id);


--
-- Name: index_active_storage_attachments_uniqueness; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_active_storage_attachments_uniqueness ON public.active_storage_attachments USING btree (record_type, record_id, name, blob_id);


--
-- Name: index_active_storage_blobs_on_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_active_storage_blobs_on_key ON public.active_storage_blobs USING btree (key);


--
-- Name: index_active_storage_variant_records_uniqueness; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_active_storage_variant_records_uniqueness ON public.active_storage_variant_records USING btree (blob_id, variation_digest);


--
-- Name: index_blocked_addresses_on_email; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_blocked_addresses_on_email ON public.blocked_addresses USING btree (email);


--
-- Name: index_burns_on_championship_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_burns_on_championship_id ON public.burns USING btree (championship_id);


--
-- Name: index_burns_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_burns_on_user_id ON public.burns USING btree (user_id);


--
-- Name: index_calendars_on_season_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_calendars_on_season_id ON public.calendars USING btree (season_id);


--
-- Name: index_championship_group_championships_on_championship_group_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_championship_group_championships_on_championship_group_id ON public.championship_group_championships USING btree (championship_group_id);


--
-- Name: index_championship_group_championships_on_championship_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_championship_group_championships_on_championship_id ON public.championship_group_championships USING btree (championship_id);


--
-- Name: index_championships_on_calendar_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_championships_on_calendar_id ON public.championships USING btree (calendar_id);


--
-- Name: index_championships_on_season_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_championships_on_season_id ON public.championships USING btree (season_id);


--
-- Name: index_championships_on_season_id_and_competition_key; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_championships_on_season_id_and_competition_key ON public.championships USING btree (season_id, competition_key);


--
-- Name: index_channels_on_section_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_channels_on_section_id ON public.channels USING btree (section_id);


--
-- Name: index_club_admin_roles_on_club_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_club_admin_roles_on_club_id ON public.club_admin_roles USING btree (club_id);


--
-- Name: index_club_admin_roles_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_club_admin_roles_on_user_id ON public.club_admin_roles USING btree (user_id);


--
-- Name: index_club_announcements_on_author_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_club_announcements_on_author_id ON public.club_announcements USING btree (author_id);


--
-- Name: index_club_announcements_on_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_club_announcements_on_created_at ON public.club_announcements USING btree (created_at);


--
-- Name: index_club_documents_on_document_folder_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_club_documents_on_document_folder_id ON public.club_documents USING btree (document_folder_id);


--
-- Name: index_club_documents_on_uploaded_by_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_club_documents_on_uploaded_by_id ON public.club_documents USING btree (uploaded_by_id);


--
-- Name: index_club_events_on_author_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_club_events_on_author_id ON public.club_events USING btree (author_id);


--
-- Name: index_club_events_on_starts_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_club_events_on_starts_at ON public.club_events USING btree (starts_at);


--
-- Name: index_contact_messages_on_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_contact_messages_on_created_at ON public.contact_messages USING btree (created_at);


--
-- Name: index_contact_messages_on_handled_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_contact_messages_on_handled_at ON public.contact_messages USING btree (handled_at);


--
-- Name: index_contact_messages_on_handled_by_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_contact_messages_on_handled_by_id ON public.contact_messages USING btree (handled_by_id);


--
-- Name: index_days_on_calendar_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_days_on_calendar_id ON public.days USING btree (calendar_id);


--
-- Name: index_document_folders_on_name; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_document_folders_on_name ON public.document_folders USING btree (name);


--
-- Name: index_duty_tasks_on_club_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_duty_tasks_on_club_id ON public.duty_tasks USING btree (club_id);


--
-- Name: index_duty_tasks_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_duty_tasks_on_user_id ON public.duty_tasks USING btree (user_id);


--
-- Name: index_enrolled_team_championships_on_championship_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_enrolled_team_championships_on_championship_id ON public.enrolled_team_championships USING btree (championship_id);


--
-- Name: index_enrolled_team_championships_on_team_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_enrolled_team_championships_on_team_id ON public.enrolled_team_championships USING btree (team_id);


--
-- Name: index_group_memberships_on_group_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_group_memberships_on_group_id ON public.group_memberships USING btree (group_id);


--
-- Name: index_group_memberships_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_group_memberships_on_user_id ON public.group_memberships USING btree (user_id);


--
-- Name: index_group_memberships_on_user_id_and_group_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_group_memberships_on_user_id_and_group_id ON public.group_memberships USING btree (user_id, group_id);


--
-- Name: index_group_trainings_on_group_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_group_trainings_on_group_id ON public.group_trainings USING btree (group_id);


--
-- Name: index_group_trainings_on_group_id_and_training_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_group_trainings_on_group_id_and_training_id ON public.group_trainings USING btree (group_id, training_id);


--
-- Name: index_group_trainings_on_training_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_group_trainings_on_training_id ON public.group_trainings USING btree (training_id);


--
-- Name: index_groups_on_season_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_groups_on_season_id ON public.groups USING btree (season_id);


--
-- Name: index_groups_on_section_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_groups_on_section_id ON public.groups USING btree (section_id);


--
-- Name: index_groups_trainings_on_group_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_groups_trainings_on_group_id ON public.groups_trainings USING btree (group_id);


--
-- Name: index_groups_trainings_on_training_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_groups_trainings_on_training_id ON public.groups_trainings USING btree (training_id);


--
-- Name: index_groups_users_on_group_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_groups_users_on_group_id ON public.groups_users USING btree (group_id);


--
-- Name: index_groups_users_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_groups_users_on_user_id ON public.groups_users USING btree (user_id);


--
-- Name: index_match_availabilities_on_match_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_match_availabilities_on_match_id ON public.match_availabilities USING btree (match_id);


--
-- Name: index_match_availabilities_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_match_availabilities_on_user_id ON public.match_availabilities USING btree (user_id);


--
-- Name: index_match_invitations_on_match_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_match_invitations_on_match_id ON public.match_invitations USING btree (match_id);


--
-- Name: index_match_invitations_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_match_invitations_on_user_id ON public.match_invitations USING btree (user_id);


--
-- Name: index_match_selections_on_match_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_match_selections_on_match_id ON public.match_selections USING btree (match_id);


--
-- Name: index_match_selections_on_team_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_match_selections_on_team_id ON public.match_selections USING btree (team_id);


--
-- Name: index_match_selections_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_match_selections_on_user_id ON public.match_selections USING btree (user_id);


--
-- Name: index_matches_on_championship_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_matches_on_championship_id ON public.matches USING btree (championship_id);


--
-- Name: index_matches_on_day_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_matches_on_day_id ON public.matches USING btree (day_id);


--
-- Name: index_matches_on_location_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_matches_on_location_id ON public.matches USING btree (location_id);


--
-- Name: index_math_trainer_answer_fights_on_answer_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_math_trainer_answer_fights_on_answer_id ON public.math_trainer_answer_fights USING btree (answer_id);


--
-- Name: index_math_trainer_answer_fights_on_fight_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_math_trainer_answer_fights_on_fight_id ON public.math_trainer_answer_fights USING btree (fight_id);


--
-- Name: index_math_trainer_answers_on_card_session_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_math_trainer_answers_on_card_session_id ON public.math_trainer_answers USING btree (card_session_id);


--
-- Name: index_math_trainer_answers_on_problem_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_math_trainer_answers_on_problem_id ON public.math_trainer_answers USING btree (problem_id);


--
-- Name: index_math_trainer_answers_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_math_trainer_answers_on_user_id ON public.math_trainer_answers USING btree (user_id);


--
-- Name: index_math_trainer_answers_sessions_on_answer_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_math_trainer_answers_sessions_on_answer_id ON public.math_trainer_answers_sessions USING btree (answer_id);


--
-- Name: index_math_trainer_answers_sessions_on_time_session_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_math_trainer_answers_sessions_on_time_session_id ON public.math_trainer_answers_sessions USING btree (time_session_id);


--
-- Name: index_math_trainer_card_session_problems_on_card_session_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_math_trainer_card_session_problems_on_card_session_id ON public.math_trainer_card_session_problems USING btree (card_session_id);


--
-- Name: index_math_trainer_card_session_problems_on_problem_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_math_trainer_card_session_problems_on_problem_id ON public.math_trainer_card_session_problems USING btree (problem_id);


--
-- Name: index_math_trainer_card_sessions_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_math_trainer_card_sessions_on_user_id ON public.math_trainer_card_sessions USING btree (user_id);


--
-- Name: index_math_trainer_fights_on_fight_opponent_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_math_trainer_fights_on_fight_opponent_id ON public.math_trainer_fights USING btree (fight_opponent_id);


--
-- Name: index_math_trainer_fights_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_math_trainer_fights_on_user_id ON public.math_trainer_fights USING btree (user_id);


--
-- Name: index_math_trainer_index_users_on_confirmation_token; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_math_trainer_index_users_on_confirmation_token ON public.math_trainer_users USING btree (confirmation_token);


--
-- Name: index_math_trainer_index_users_on_email; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_math_trainer_index_users_on_email ON public.math_trainer_users USING btree (email);


--
-- Name: index_math_trainer_index_users_on_reset_password_token; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_math_trainer_index_users_on_reset_password_token ON public.math_trainer_users USING btree (reset_password_token);


--
-- Name: index_math_trainer_index_users_on_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_math_trainer_index_users_on_uuid ON public.math_trainer_users USING btree (uuid);


--
-- Name: index_messages_on_channel_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_messages_on_channel_id ON public.messages USING btree (channel_id);


--
-- Name: index_messages_on_parent_message_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_messages_on_parent_message_id ON public.messages USING btree (parent_message_id);


--
-- Name: index_messages_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_messages_on_user_id ON public.messages USING btree (user_id);


--
-- Name: index_news_articles_on_author_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_news_articles_on_author_id ON public.news_articles USING btree (author_id);


--
-- Name: index_news_articles_on_category; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_news_articles_on_category ON public.news_articles USING btree (category);


--
-- Name: index_news_articles_on_published_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_news_articles_on_published_at ON public.news_articles USING btree (published_at);


--
-- Name: index_participations_on_season_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_participations_on_season_id ON public.participations USING btree (season_id);


--
-- Name: index_participations_on_section_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_participations_on_section_id ON public.participations USING btree (section_id);


--
-- Name: index_participations_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_participations_on_user_id ON public.participations USING btree (user_id);


--
-- Name: index_player_match_stats_on_match_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_player_match_stats_on_match_id ON public.player_match_stats USING btree (match_id);


--
-- Name: index_player_match_stats_on_match_id_and_player_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_player_match_stats_on_match_id_and_player_id ON public.player_match_stats USING btree (match_id, player_id);


--
-- Name: index_player_match_stats_on_team_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_player_match_stats_on_team_id ON public.player_match_stats USING btree (team_id);


--
-- Name: index_player_match_stats_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_player_match_stats_on_user_id ON public.player_match_stats USING btree (user_id);


--
-- Name: index_resajaaf_action_text_rich_texts_uniqueness; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_resajaaf_action_text_rich_texts_uniqueness ON public.resajaaf_action_text_rich_texts USING btree (record_type, record_id, name);


--
-- Name: index_resajaaf_active_storage_attachments_on_blob_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resajaaf_active_storage_attachments_on_blob_id ON public.resajaaf_active_storage_attachments USING btree (blob_id);


--
-- Name: index_resajaaf_active_storage_attachments_uniqueness; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_resajaaf_active_storage_attachments_uniqueness ON public.resajaaf_active_storage_attachments USING btree (record_type, record_id, name, blob_id);


--
-- Name: index_resajaaf_active_storage_blobs_on_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_resajaaf_active_storage_blobs_on_key ON public.resajaaf_active_storage_blobs USING btree (key);


--
-- Name: index_resajaaf_active_storage_variant_records_uniqueness; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_resajaaf_active_storage_variant_records_uniqueness ON public.resajaaf_active_storage_variant_records USING btree (blob_id, variation_digest);


--
-- Name: index_resajaaf_events_on_main_event_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resajaaf_events_on_main_event_id ON public.resajaaf_events USING btree (main_event_id);


--
-- Name: index_resajaaf_events_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resajaaf_events_on_user_id ON public.resajaaf_events USING btree (user_id);


--
-- Name: index_resajaaf_identities_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resajaaf_identities_on_user_id ON public.resajaaf_identities USING btree (user_id);


--
-- Name: index_resajaaf_pack_participations_on_pack_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resajaaf_pack_participations_on_pack_id ON public.resajaaf_pack_participations USING btree (pack_id);


--
-- Name: index_resajaaf_pack_participations_on_participation_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resajaaf_pack_participations_on_participation_id ON public.resajaaf_pack_participations USING btree (participation_id);


--
-- Name: index_resajaaf_packs_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resajaaf_packs_on_user_id ON public.resajaaf_packs USING btree (user_id);


--
-- Name: index_resajaaf_participations_on_event_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resajaaf_participations_on_event_id ON public.resajaaf_participations USING btree (event_id);


--
-- Name: index_resajaaf_participations_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resajaaf_participations_on_user_id ON public.resajaaf_participations USING btree (user_id);


--
-- Name: index_resajaaf_users_on_email; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_resajaaf_users_on_email ON public.resajaaf_users USING btree (email);


--
-- Name: index_resajaaf_users_on_reset_password_token; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_resajaaf_users_on_reset_password_token ON public.resajaaf_users USING btree (reset_password_token);


--
-- Name: index_resajaaf_webpush_subscriptions_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_resajaaf_webpush_subscriptions_on_user_id ON public.resajaaf_webpush_subscriptions USING btree (user_id);


--
-- Name: index_section_trainings_on_section_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_section_trainings_on_section_id ON public.section_trainings USING btree (section_id);


--
-- Name: index_section_trainings_on_section_id_and_training_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_section_trainings_on_section_id_and_training_id ON public.section_trainings USING btree (section_id, training_id);


--
-- Name: index_section_trainings_on_training_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_section_trainings_on_training_id ON public.section_trainings USING btree (training_id);


--
-- Name: index_section_user_invitations_on_section_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_section_user_invitations_on_section_id ON public.section_user_invitations USING btree (section_id);


--
-- Name: index_sections_on_club_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_sections_on_club_id ON public.sections USING btree (club_id);


--
-- Name: index_selections_on_match_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_selections_on_match_id ON public.selections USING btree (match_id);


--
-- Name: index_selections_on_team_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_selections_on_team_id ON public.selections USING btree (team_id);


--
-- Name: index_selections_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_selections_on_user_id ON public.selections USING btree (user_id);


--
-- Name: index_shop_order_items_on_shop_order_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_shop_order_items_on_shop_order_id ON public.shop_order_items USING btree (shop_order_id);


--
-- Name: index_shop_order_items_on_shop_product_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_shop_order_items_on_shop_product_id ON public.shop_order_items USING btree (shop_product_id);


--
-- Name: index_shop_orders_on_helloasso_checkout_intent_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_shop_orders_on_helloasso_checkout_intent_id ON public.shop_orders USING btree (helloasso_checkout_intent_id);


--
-- Name: index_shop_orders_on_public_token; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_shop_orders_on_public_token ON public.shop_orders USING btree (public_token);


--
-- Name: index_shop_orders_on_reference; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_shop_orders_on_reference ON public.shop_orders USING btree (reference);


--
-- Name: index_shop_orders_on_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_shop_orders_on_status ON public.shop_orders USING btree (status);


--
-- Name: index_shop_orders_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_shop_orders_on_user_id ON public.shop_orders USING btree (user_id);


--
-- Name: index_shop_products_on_available_and_position; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_shop_products_on_available_and_position ON public.shop_products USING btree (available, "position");


--
-- Name: index_shop_products_on_slug; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_shop_products_on_slug ON public.shop_products USING btree (slug);


--
-- Name: index_sms_notifications_on_section_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_sms_notifications_on_section_id ON public.sms_notifications USING btree (section_id);


--
-- Name: index_solid_cable_messages_on_channel; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_cable_messages_on_channel ON public.solid_cable_messages USING btree (channel);


--
-- Name: index_solid_cable_messages_on_channel_hash; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_cable_messages_on_channel_hash ON public.solid_cable_messages USING btree (channel_hash);


--
-- Name: index_solid_cable_messages_on_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_cable_messages_on_created_at ON public.solid_cable_messages USING btree (created_at);


--
-- Name: index_solid_cache_entries_on_byte_size; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_cache_entries_on_byte_size ON public.solid_cache_entries USING btree (byte_size);


--
-- Name: index_solid_cache_entries_on_key_hash; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_solid_cache_entries_on_key_hash ON public.solid_cache_entries USING btree (key_hash);


--
-- Name: index_solid_cache_entries_on_key_hash_and_byte_size; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_cache_entries_on_key_hash_and_byte_size ON public.solid_cache_entries USING btree (key_hash, byte_size);


--
-- Name: index_solid_queue_batch_executions_on_batch_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_batch_executions_on_batch_id ON public.solid_queue_batch_executions USING btree (batch_id);


--
-- Name: index_solid_queue_batch_executions_on_job_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_solid_queue_batch_executions_on_job_id ON public.solid_queue_batch_executions USING btree (job_id);


--
-- Name: index_solid_queue_batches_on_active_job_batch_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_solid_queue_batches_on_active_job_batch_id ON public.solid_queue_batches USING btree (active_job_batch_id);


--
-- Name: index_solid_queue_batches_on_finished_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_batches_on_finished_at ON public.solid_queue_batches USING btree (finished_at);


--
-- Name: index_solid_queue_blocked_executions_for_maintenance; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_blocked_executions_for_maintenance ON public.solid_queue_blocked_executions USING btree (expires_at, concurrency_key);


--
-- Name: index_solid_queue_blocked_executions_for_release; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_blocked_executions_for_release ON public.solid_queue_blocked_executions USING btree (concurrency_key, priority, job_id);


--
-- Name: index_solid_queue_blocked_executions_on_job_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_solid_queue_blocked_executions_on_job_id ON public.solid_queue_blocked_executions USING btree (job_id);


--
-- Name: index_solid_queue_claimed_executions_on_job_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_solid_queue_claimed_executions_on_job_id ON public.solid_queue_claimed_executions USING btree (job_id);


--
-- Name: index_solid_queue_claimed_executions_on_process_id_and_job_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_claimed_executions_on_process_id_and_job_id ON public.solid_queue_claimed_executions USING btree (process_id, job_id);


--
-- Name: index_solid_queue_dispatch_all; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_dispatch_all ON public.solid_queue_scheduled_executions USING btree (scheduled_at, priority, job_id);


--
-- Name: index_solid_queue_failed_executions_on_job_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_solid_queue_failed_executions_on_job_id ON public.solid_queue_failed_executions USING btree (job_id);


--
-- Name: index_solid_queue_jobs_for_alerting; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_jobs_for_alerting ON public.solid_queue_jobs USING btree (scheduled_at, finished_at);


--
-- Name: index_solid_queue_jobs_for_filtering; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_jobs_for_filtering ON public.solid_queue_jobs USING btree (queue_name, finished_at);


--
-- Name: index_solid_queue_jobs_on_active_job_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_jobs_on_active_job_id ON public.solid_queue_jobs USING btree (active_job_id);


--
-- Name: index_solid_queue_jobs_on_batch_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_jobs_on_batch_id ON public.solid_queue_jobs USING btree (batch_id);


--
-- Name: index_solid_queue_jobs_on_class_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_jobs_on_class_name ON public.solid_queue_jobs USING btree (class_name);


--
-- Name: index_solid_queue_jobs_on_finished_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_jobs_on_finished_at ON public.solid_queue_jobs USING btree (finished_at);


--
-- Name: index_solid_queue_pauses_on_queue_name; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_solid_queue_pauses_on_queue_name ON public.solid_queue_pauses USING btree (queue_name);


--
-- Name: index_solid_queue_poll_all; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_poll_all ON public.solid_queue_ready_executions USING btree (priority, job_id);


--
-- Name: index_solid_queue_poll_by_queue; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_poll_by_queue ON public.solid_queue_ready_executions USING btree (queue_name, priority, job_id);


--
-- Name: index_solid_queue_processes_on_last_heartbeat_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_processes_on_last_heartbeat_at ON public.solid_queue_processes USING btree (last_heartbeat_at);


--
-- Name: index_solid_queue_processes_on_name_and_supervisor_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_solid_queue_processes_on_name_and_supervisor_id ON public.solid_queue_processes USING btree (name, supervisor_id);


--
-- Name: index_solid_queue_processes_on_supervisor_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_processes_on_supervisor_id ON public.solid_queue_processes USING btree (supervisor_id);


--
-- Name: index_solid_queue_ready_executions_on_job_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_solid_queue_ready_executions_on_job_id ON public.solid_queue_ready_executions USING btree (job_id);


--
-- Name: index_solid_queue_recurring_executions_on_job_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_solid_queue_recurring_executions_on_job_id ON public.solid_queue_recurring_executions USING btree (job_id);


--
-- Name: index_solid_queue_recurring_executions_on_task_key_and_run_at; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_solid_queue_recurring_executions_on_task_key_and_run_at ON public.solid_queue_recurring_executions USING btree (task_key, run_at);


--
-- Name: index_solid_queue_recurring_tasks_on_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_solid_queue_recurring_tasks_on_key ON public.solid_queue_recurring_tasks USING btree (key);


--
-- Name: index_solid_queue_recurring_tasks_on_static; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_recurring_tasks_on_static ON public.solid_queue_recurring_tasks USING btree (static);


--
-- Name: index_solid_queue_scheduled_executions_on_job_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_solid_queue_scheduled_executions_on_job_id ON public.solid_queue_scheduled_executions USING btree (job_id);


--
-- Name: index_solid_queue_semaphores_on_expires_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_semaphores_on_expires_at ON public.solid_queue_semaphores USING btree (expires_at);


--
-- Name: index_solid_queue_semaphores_on_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_solid_queue_semaphores_on_key ON public.solid_queue_semaphores USING btree (key);


--
-- Name: index_solid_queue_semaphores_on_key_and_value; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_solid_queue_semaphores_on_key_and_value ON public.solid_queue_semaphores USING btree (key, value);


--
-- Name: index_team_sections_on_section_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_team_sections_on_section_id ON public.team_sections USING btree (section_id);


--
-- Name: index_team_sections_on_team_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_team_sections_on_team_id ON public.team_sections USING btree (team_id);


--
-- Name: index_teams_on_club_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_teams_on_club_id ON public.teams USING btree (club_id);


--
-- Name: index_time_sessions_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_time_sessions_on_user_id ON public.math_trainer_time_sessions USING btree (user_id);


--
-- Name: index_training_invitations_on_training_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_training_invitations_on_training_id ON public.training_invitations USING btree (training_id);


--
-- Name: index_training_presences_on_training_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_training_presences_on_training_id ON public.training_presences USING btree (training_id);


--
-- Name: index_training_presences_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_training_presences_on_user_id ON public.training_presences USING btree (user_id);


--
-- Name: index_trainings_on_location_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_trainings_on_location_id ON public.trainings USING btree (location_id);


--
-- Name: index_user_championship_stats_on_championship_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_user_championship_stats_on_championship_id ON public.user_championship_stats USING btree (championship_id);


--
-- Name: index_user_championship_stats_on_championship_id_and_player_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_user_championship_stats_on_championship_id_and_player_id ON public.user_championship_stats USING btree (championship_id, player_id);


--
-- Name: index_user_championship_stats_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_user_championship_stats_on_user_id ON public.user_championship_stats USING btree (user_id);


--
-- Name: index_user_channel_messages_on_channel_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_user_channel_messages_on_channel_id ON public.user_channel_messages USING btree (channel_id);


--
-- Name: index_user_channel_messages_on_message_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_user_channel_messages_on_message_id ON public.user_channel_messages USING btree (message_id);


--
-- Name: index_user_channel_messages_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_user_channel_messages_on_user_id ON public.user_channel_messages USING btree (user_id);


--
-- Name: index_user_contact_emails_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_user_contact_emails_on_user_id ON public.user_contact_emails USING btree (user_id);


--
-- Name: index_user_contact_emails_on_user_id_and_email; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_user_contact_emails_on_user_id_and_email ON public.user_contact_emails USING btree (user_id, email);


--
-- Name: index_users_on_email; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_users_on_email ON public.users USING btree (email);


--
-- Name: index_users_on_invitation_token; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_users_on_invitation_token ON public.users USING btree (invitation_token);


--
-- Name: index_users_on_invitations_count; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_users_on_invitations_count ON public.users USING btree (invitations_count);


--
-- Name: index_users_on_invited_by_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_users_on_invited_by_id ON public.users USING btree (invited_by_id);


--
-- Name: index_users_on_reset_password_token; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_users_on_reset_password_token ON public.users USING btree (reset_password_token);


--
-- Name: index_webpush_subscriptions_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_webpush_subscriptions_on_user_id ON public.webpush_subscriptions USING btree (user_id);


--
-- Name: starburst_announcement_view_index; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX starburst_announcement_view_index ON public.starburst_announcement_views USING btree (user_id, announcement_id);


--
-- Name: unique_schema_migrations; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX unique_schema_migrations ON public.schema_migrations USING btree (version);


--
-- Name: groups fk_rails_00def4e4db; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.groups
    ADD CONSTRAINT fk_rails_00def4e4db FOREIGN KEY (season_id) REFERENCES public.seasons(id);


--
-- Name: shop_order_items fk_rails_05960c81d0; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shop_order_items
    ADD CONSTRAINT fk_rails_05960c81d0 FOREIGN KEY (shop_product_id) REFERENCES public.shop_products(id) ON DELETE SET NULL;


--
-- Name: user_channel_messages fk_rails_06ba0d9ef5; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_channel_messages
    ADD CONSTRAINT fk_rails_06ba0d9ef5 FOREIGN KEY (message_id) REFERENCES public.messages(id);


--
-- Name: player_match_stats fk_rails_0dd8597d69; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player_match_stats
    ADD CONSTRAINT fk_rails_0dd8597d69 FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: burns fk_rails_0ff98c47ee; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.burns
    ADD CONSTRAINT fk_rails_0ff98c47ee FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: math_trainer_time_sessions fk_rails_101014aabf; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_time_sessions
    ADD CONSTRAINT fk_rails_101014aabf FOREIGN KEY (user_id) REFERENCES public.math_trainer_users(id);


--
-- Name: math_trainer_answers_sessions fk_rails_10bc568b98; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_answers_sessions
    ADD CONSTRAINT fk_rails_10bc568b98 FOREIGN KEY (time_session_id) REFERENCES public.math_trainer_time_sessions(id);


--
-- Name: resajaaf_identities fk_rails_1350714310; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_identities
    ADD CONSTRAINT fk_rails_1350714310 FOREIGN KEY (user_id) REFERENCES public.resajaaf_users(id);


--
-- Name: group_memberships fk_rails_14271168a1; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.group_memberships
    ADD CONSTRAINT fk_rails_14271168a1 FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: club_documents fk_rails_14e1e9aee8; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.club_documents
    ADD CONSTRAINT fk_rails_14e1e9aee8 FOREIGN KEY (uploaded_by_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: section_trainings fk_rails_1a883ef79e; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.section_trainings
    ADD CONSTRAINT fk_rails_1a883ef79e FOREIGN KEY (training_id) REFERENCES public.trainings(id);


--
-- Name: messages fk_rails_273a25a7a6; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT fk_rails_273a25a7a6 FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: championships fk_rails_28cd7f9140; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.championships
    ADD CONSTRAINT fk_rails_28cd7f9140 FOREIGN KEY (calendar_id) REFERENCES public.calendars(id);


--
-- Name: resajaaf_active_storage_attachments fk_rails_3145820d0c; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_active_storage_attachments
    ADD CONSTRAINT fk_rails_3145820d0c FOREIGN KEY (blob_id) REFERENCES public.resajaaf_active_storage_blobs(id);


--
-- Name: solid_queue_recurring_executions fk_rails_318a5533ed; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_recurring_executions
    ADD CONSTRAINT fk_rails_318a5533ed FOREIGN KEY (job_id) REFERENCES public.solid_queue_jobs(id) ON DELETE CASCADE;


--
-- Name: math_trainer_answers fk_rails_397d14b689; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_answers
    ADD CONSTRAINT fk_rails_397d14b689 FOREIGN KEY (problem_id) REFERENCES public.math_trainer_problems(id);


--
-- Name: solid_queue_failed_executions fk_rails_39bbc7a631; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_failed_executions
    ADD CONSTRAINT fk_rails_39bbc7a631 FOREIGN KEY (job_id) REFERENCES public.solid_queue_jobs(id) ON DELETE CASCADE;


--
-- Name: user_championship_stats fk_rails_3c673c75ba; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_championship_stats
    ADD CONSTRAINT fk_rails_3c673c75ba FOREIGN KEY (championship_id) REFERENCES public.championships(id);


--
-- Name: news_articles fk_rails_400253b38a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.news_articles
    ADD CONSTRAINT fk_rails_400253b38a FOREIGN KEY (author_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: user_contact_emails fk_rails_477ea98e45; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_contact_emails
    ADD CONSTRAINT fk_rails_477ea98e45 FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: shop_order_items fk_rails_4910394dfc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shop_order_items
    ADD CONSTRAINT fk_rails_4910394dfc FOREIGN KEY (shop_order_id) REFERENCES public.shop_orders(id) ON DELETE CASCADE;


--
-- Name: solid_queue_blocked_executions fk_rails_4cd34e2228; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_blocked_executions
    ADD CONSTRAINT fk_rails_4cd34e2228 FOREIGN KEY (job_id) REFERENCES public.solid_queue_jobs(id) ON DELETE CASCADE;


--
-- Name: math_trainer_fights fk_rails_4fa7a6c133; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_fights
    ADD CONSTRAINT fk_rails_4fa7a6c133 FOREIGN KEY (fight_opponent_id) REFERENCES public.math_trainer_fight_opponents(id);


--
-- Name: resajaaf_webpush_subscriptions fk_rails_50dfc5a924; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_webpush_subscriptions
    ADD CONSTRAINT fk_rails_50dfc5a924 FOREIGN KEY (user_id) REFERENCES public.resajaaf_users(id);


--
-- Name: player_match_stats fk_rails_56199862e3; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player_match_stats
    ADD CONSTRAINT fk_rails_56199862e3 FOREIGN KEY (team_id) REFERENCES public.teams(id);


--
-- Name: contact_messages fk_rails_57eaaa051a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contact_messages
    ADD CONSTRAINT fk_rails_57eaaa051a FOREIGN KEY (handled_by_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: math_trainer_answers fk_rails_5a2d47b89b; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_answers
    ADD CONSTRAINT fk_rails_5a2d47b89b FOREIGN KEY (user_id) REFERENCES public.math_trainer_users(id);


--
-- Name: messages fk_rails_5baf0f07af; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT fk_rails_5baf0f07af FOREIGN KEY (channel_id) REFERENCES public.channels(id);


--
-- Name: user_channel_messages fk_rails_5bcec6a1b6; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_channel_messages
    ADD CONSTRAINT fk_rails_5bcec6a1b6 FOREIGN KEY (channel_id) REFERENCES public.channels(id);


--
-- Name: championship_group_championships fk_rails_630a2514ca; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.championship_group_championships
    ADD CONSTRAINT fk_rails_630a2514ca FOREIGN KEY (championship_group_id) REFERENCES public.championship_groups(id);


--
-- Name: duty_tasks fk_rails_63d1d5e703; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.duty_tasks
    ADD CONSTRAINT fk_rails_63d1d5e703 FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: player_match_stats fk_rails_652e460fb5; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player_match_stats
    ADD CONSTRAINT fk_rails_652e460fb5 FOREIGN KEY (match_id) REFERENCES public.matches(id);


--
-- Name: resajaaf_pack_participations fk_rails_6f1c5ddf29; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_pack_participations
    ADD CONSTRAINT fk_rails_6f1c5ddf29 FOREIGN KEY (participation_id) REFERENCES public.resajaaf_participations(id);


--
-- Name: resajaaf_active_storage_variant_records fk_rails_6ff2d3beb9; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_active_storage_variant_records
    ADD CONSTRAINT fk_rails_6ff2d3beb9 FOREIGN KEY (blob_id) REFERENCES public.resajaaf_active_storage_blobs(id);


--
-- Name: math_trainer_answer_fights fk_rails_792464e76b; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_answer_fights
    ADD CONSTRAINT fk_rails_792464e76b FOREIGN KEY (answer_id) REFERENCES public.math_trainer_answers(id);


--
-- Name: shop_orders fk_rails_7a6bec8977; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shop_orders
    ADD CONSTRAINT fk_rails_7a6bec8977 FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: solid_queue_batch_executions fk_rails_7c5e073422; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_batch_executions
    ADD CONSTRAINT fk_rails_7c5e073422 FOREIGN KEY (batch_id) REFERENCES public.solid_queue_batches(id) ON DELETE CASCADE;


--
-- Name: solid_queue_ready_executions fk_rails_81fcbd66af; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_ready_executions
    ADD CONSTRAINT fk_rails_81fcbd66af FOREIGN KEY (job_id) REFERENCES public.solid_queue_jobs(id) ON DELETE CASCADE;


--
-- Name: math_trainer_answer_fights fk_rails_87f3f8f273; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_answer_fights
    ADD CONSTRAINT fk_rails_87f3f8f273 FOREIGN KEY (fight_id) REFERENCES public.math_trainer_fights(id);


--
-- Name: duty_tasks fk_rails_8982d9731c; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.duty_tasks
    ADD CONSTRAINT fk_rails_8982d9731c FOREIGN KEY (club_id) REFERENCES public.clubs(id);


--
-- Name: resajaaf_events fk_rails_8b547bd5cd; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_events
    ADD CONSTRAINT fk_rails_8b547bd5cd FOREIGN KEY (user_id) REFERENCES public.resajaaf_users(id);


--
-- Name: sms_notifications fk_rails_8bf31290ff; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sms_notifications
    ADD CONSTRAINT fk_rails_8bf31290ff FOREIGN KEY (section_id) REFERENCES public.sections(id);


--
-- Name: webpush_subscriptions fk_rails_90c23a43b6; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.webpush_subscriptions
    ADD CONSTRAINT fk_rails_90c23a43b6 FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: user_channel_messages fk_rails_9207d54fb1; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_channel_messages
    ADD CONSTRAINT fk_rails_9207d54fb1 FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: resajaaf_pack_participations fk_rails_93a450be6e; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_pack_participations
    ADD CONSTRAINT fk_rails_93a450be6e FOREIGN KEY (pack_id) REFERENCES public.resajaaf_packs(id);


--
-- Name: active_storage_variant_records fk_rails_993965df05; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_variant_records
    ADD CONSTRAINT fk_rails_993965df05 FOREIGN KEY (blob_id) REFERENCES public.active_storage_blobs(id);


--
-- Name: absences fk_rails_99832e8dde; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.absences
    ADD CONSTRAINT fk_rails_99832e8dde FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: solid_queue_claimed_executions fk_rails_9cfe4d4944; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_claimed_executions
    ADD CONSTRAINT fk_rails_9cfe4d4944 FOREIGN KEY (job_id) REFERENCES public.solid_queue_jobs(id) ON DELETE CASCADE;


--
-- Name: days fk_rails_a3ef261ae8; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.days
    ADD CONSTRAINT fk_rails_a3ef261ae8 FOREIGN KEY (calendar_id) REFERENCES public.calendars(id);


--
-- Name: burns fk_rails_b06610d01f; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.burns
    ADD CONSTRAINT fk_rails_b06610d01f FOREIGN KEY (championship_id) REFERENCES public.championships(id);


--
-- Name: match_invitations fk_rails_b43dc6188f; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match_invitations
    ADD CONSTRAINT fk_rails_b43dc6188f FOREIGN KEY (match_id) REFERENCES public.matches(id);


--
-- Name: math_trainer_fights fk_rails_b854315c26; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_fights
    ADD CONSTRAINT fk_rails_b854315c26 FOREIGN KEY (user_id) REFERENCES public.math_trainer_users(id);


--
-- Name: math_trainer_card_session_problems fk_rails_b8ca7ca137; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_card_session_problems
    ADD CONSTRAINT fk_rails_b8ca7ca137 FOREIGN KEY (problem_id) REFERENCES public.math_trainer_problems(id);


--
-- Name: solid_queue_batch_executions fk_rails_bc9f981155; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_batch_executions
    ADD CONSTRAINT fk_rails_bc9f981155 FOREIGN KEY (job_id) REFERENCES public.solid_queue_jobs(id) ON DELETE CASCADE;


--
-- Name: championship_group_championships fk_rails_c03e8d5650; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.championship_group_championships
    ADD CONSTRAINT fk_rails_c03e8d5650 FOREIGN KEY (championship_id) REFERENCES public.championships(id);


--
-- Name: active_storage_attachments fk_rails_c3b3935057; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_attachments
    ADD CONSTRAINT fk_rails_c3b3935057 FOREIGN KEY (blob_id) REFERENCES public.active_storage_blobs(id);


--
-- Name: solid_queue_scheduled_executions fk_rails_c4316f352d; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.solid_queue_scheduled_executions
    ADD CONSTRAINT fk_rails_c4316f352d FOREIGN KEY (job_id) REFERENCES public.solid_queue_jobs(id) ON DELETE CASCADE;


--
-- Name: resajaaf_packs fk_rails_c80e9ee549; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_packs
    ADD CONSTRAINT fk_rails_c80e9ee549 FOREIGN KEY (user_id) REFERENCES public.resajaaf_users(id);


--
-- Name: messages fk_rails_c90b5a8a0c; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT fk_rails_c90b5a8a0c FOREIGN KEY (parent_message_id) REFERENCES public.messages(id);


--
-- Name: math_trainer_answers_sessions fk_rails_ca8dbcd7ac; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_answers_sessions
    ADD CONSTRAINT fk_rails_ca8dbcd7ac FOREIGN KEY (answer_id) REFERENCES public.math_trainer_answers(id);


--
-- Name: group_trainings fk_rails_cbe56c6a68; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.group_trainings
    ADD CONSTRAINT fk_rails_cbe56c6a68 FOREIGN KEY (training_id) REFERENCES public.trainings(id);


--
-- Name: group_trainings fk_rails_cca466091e; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.group_trainings
    ADD CONSTRAINT fk_rails_cca466091e FOREIGN KEY (group_id) REFERENCES public.groups(id);


--
-- Name: user_championship_stats fk_rails_cd04ba13f5; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_championship_stats
    ADD CONSTRAINT fk_rails_cd04ba13f5 FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: group_memberships fk_rails_d05778f88b; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.group_memberships
    ADD CONSTRAINT fk_rails_d05778f88b FOREIGN KEY (group_id) REFERENCES public.groups(id);


--
-- Name: math_trainer_answers fk_rails_d05e8d6f1c; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_answers
    ADD CONSTRAINT fk_rails_d05e8d6f1c FOREIGN KEY (card_session_id) REFERENCES public.math_trainer_card_sessions(id);


--
-- Name: club_announcements fk_rails_d3f16b647f; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.club_announcements
    ADD CONSTRAINT fk_rails_d3f16b647f FOREIGN KEY (author_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: club_events fk_rails_d42990e4d4; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.club_events
    ADD CONSTRAINT fk_rails_d42990e4d4 FOREIGN KEY (author_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: resajaaf_participations fk_rails_d529d7027f; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_participations
    ADD CONSTRAINT fk_rails_d529d7027f FOREIGN KEY (user_id) REFERENCES public.resajaaf_users(id);


--
-- Name: calendars fk_rails_d5af2ea0d7; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.calendars
    ADD CONSTRAINT fk_rails_d5af2ea0d7 FOREIGN KEY (season_id) REFERENCES public.seasons(id);


--
-- Name: club_documents fk_rails_ec280047b4; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.club_documents
    ADD CONSTRAINT fk_rails_ec280047b4 FOREIGN KEY (document_folder_id) REFERENCES public.document_folders(id) ON DELETE SET NULL;


--
-- Name: resajaaf_participations fk_rails_efd8161620; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resajaaf_participations
    ADD CONSTRAINT fk_rails_efd8161620 FOREIGN KEY (event_id) REFERENCES public.resajaaf_events(id);


--
-- Name: math_trainer_card_sessions fk_rails_f1a020d53a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_card_sessions
    ADD CONSTRAINT fk_rails_f1a020d53a FOREIGN KEY (user_id) REFERENCES public.math_trainer_users(id);


--
-- Name: channels fk_rails_f6471a0a6e; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.channels
    ADD CONSTRAINT fk_rails_f6471a0a6e FOREIGN KEY (section_id) REFERENCES public.sections(id);


--
-- Name: math_trainer_card_session_problems fk_rails_f73c9568f8; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.math_trainer_card_session_problems
    ADD CONSTRAINT fk_rails_f73c9568f8 FOREIGN KEY (card_session_id) REFERENCES public.math_trainer_card_sessions(id);


--
-- Name: section_trainings fk_rails_fb378323a1; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.section_trainings
    ADD CONSTRAINT fk_rails_fb378323a1 FOREIGN KEY (section_id) REFERENCES public.sections(id);


--
-- PostgreSQL database dump complete
--

SET search_path TO "$user", public;

INSERT INTO "schema_migrations" (version) VALUES
('20261220120000'),
('20261217222745'),
('20261217215204'),
('20261217205438'),
('20261212120000'),
('20261212004111'),
('20261212003923'),
('20261212003708'),
('20261212003419'),
('20261031120000'),
('20261011120000'),
('20261007120000'),
('20261002090000'),
('20260924204039'),
('20260924204032'),
('20260924204015'),
('20260912190252'),
('20260912190251'),
('20260912190250'),
('20260910055624'),
('20260903000000'),
('20260704000000'),
('20260619094233'),
('20260619094232'),
('20260619094226'),
('20260415202457'),
('20260331061048'),
('20250427000002'),
('20250427000001'),
('20250427000000'),
('20241001230918'),
('20240919161108'),
('20240911191722'),
('20240824082227'),
('20240511190103'),
('20240508190226'),
('20240508190225'),
('20240508190224'),
('20230812101849'),
('20230811135453'),
('20230811120426'),
('20230619061517'),
('20230510192951'),
('20230505130520'),
('20230501224339'),
('20230501224338'),
('20230430231249'),
('20230430230119'),
('20221203131102'),
('20221203130714'),
('20221122023407'),
('20221117125158'),
('20221116214058'),
('20221116170801'),
('20221113133011'),
('20221113132742'),
('20221112112719'),
('20221105151924'),
('20221102220838'),
('20221022103955'),
('20221022102857'),
('20221022101600'),
('20200111155856'),
('20200111153438'),
('20191109141804'),
('20191028203722'),
('20190815120810'),
('20190810083558'),
('20181111222300'),
('20171204231461'),
('20171204231460'),
('20171204231459'),
('20171204011052'),
('20171203223432'),
('20170901203938'),
('20170831214713'),
('20170831210855'),
('20170827132240'),
('20170827131723'),
('20170827130444'),
('20151001220222'),
('20151001205837'),
('20150921195823'),
('20150914210202'),
('20150912195224'),
('20141004110951'),
('20140916002059'),
('20140916001826'),
('20140914200502'),
('20140827075827'),
('20140827001808'),
('20140826213041'),
('20140826212650'),
('20140817220826'),
('20140729202306'),
('20140729201646'),
('20140726224443'),
('20140726215100'),
('20140721221124'),
('20140721220032'),
('20140720162906'),
('20140718224416'),
('20140718003332'),
('20140717141139'),
('20140717140018'),
('20140716195442'),
('20140715224555'),
('20140715220358'),
('20140715220157'),
('20140715205819'),
('20140715205030'),
('20140711223032'),
('20140711220546'),
('20140711215545'),
('20140711215459'),
('20140711204344'),
('20140711204336'),
('20140711200237'),
('20140711200234');

