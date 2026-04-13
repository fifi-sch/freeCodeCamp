--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50),
    mass_in_solar_m_mantissa numeric,
    mass_in_solar_m_exponent integer,
    local_group boolean NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: known_native; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.known_native (
    known_native_id integer NOT NULL,
    name character varying(50),
    planet_id integer NOT NULL
);


ALTER TABLE public.known_native OWNER TO freecodecamp;

--
-- Name: known_native_known_native_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.known_native_known_native_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.known_native_known_native_id_seq OWNER TO freecodecamp;

--
-- Name: known_native_known_native_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.known_native_known_native_id_seq OWNED BY public.known_native.known_native_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(20),
    planet_id integer NOT NULL,
    label character varying(20),
    absolute_magnitude numeric
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(20),
    mass_in_kg_mantissa numeric,
    mass_in_kg_exponent integer,
    star_id integer NOT NULL,
    saved_by_the_doctor boolean,
    description text
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(20),
    galaxy_id integer NOT NULL,
    is_psychedelic boolean,
    name_can_be_repeated_thrice boolean
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: known_native known_native_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.known_native ALTER COLUMN known_native_id SET DEFAULT nextval('public.known_native_known_native_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 1.15, 12, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 1.5, 12, true);
INSERT INTO public.galaxy VALUES (5, 'Pegasus Dwarf Irregular', 3.0, 8, true);
INSERT INTO public.galaxy VALUES (3, 'Transylvania', 3.7, 15, false);
INSERT INTO public.galaxy VALUES (4, 'Wrarth', 9.4, 27, false);
INSERT INTO public.galaxy VALUES (6, 'Schmalaxy', 5.4, 13, false);


--
-- Data for Name: known_native; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.known_native VALUES (1, 'Me', 1);
INSERT INTO public.known_native VALUES (2, 'Grant Morrison', 1);
INSERT INTO public.known_native VALUES (3, 'Governor Hensell', 3);
INSERT INTO public.known_native VALUES (4, 'The Doctor', 4);
INSERT INTO public.known_native VALUES (5, 'The Master', 4);
INSERT INTO public.known_native VALUES (6, 'Beep the Meep', 5);
INSERT INTO public.known_native VALUES (7, 'Doctor Frank''N''Further', 7);
INSERT INTO public.known_native VALUES (8, 'Magenta', 7);
INSERT INTO public.known_native VALUES (9, 'Riff Raff', 7);
INSERT INTO public.known_native VALUES (10, 'Ford Prefect', 14);
INSERT INTO public.known_native VALUES (11, 'Zaphod Beeblbrox', 14);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Titan', 17, 'VI', -1.3);
INSERT INTO public.moon VALUES (2, 'Rhea', 17, 'V', 0.1);
INSERT INTO public.moon VALUES (3, 'Iapetus', 17, 'VIII', 1.2);
INSERT INTO public.moon VALUES (4, 'Dione', 17, 'IV', 0.8);
INSERT INTO public.moon VALUES (5, 'Tethys', 17, 'III', 0.7);
INSERT INTO public.moon VALUES (6, 'Enceladus', 17, 'II', 2.1);
INSERT INTO public.moon VALUES (7, 'Mimas', 17, 'I', 3.2);
INSERT INTO public.moon VALUES (8, 'Phoebe', 17, 'IX', 6.7);
INSERT INTO public.moon VALUES (9, 'Hyperion', 17, 'VII', 4.8);
INSERT INTO public.moon VALUES (10, 'Janus', 17, 'X', 4.5);
INSERT INTO public.moon VALUES (11, 'Epimetheus', 17, 'XI', 4.5);
INSERT INTO public.moon VALUES (12, 'Prometheus', 17, 'XVI', 6.7);
INSERT INTO public.moon VALUES (13, 'Pandora', 17, 'XVII', 6.5);
INSERT INTO public.moon VALUES (14, 'Helene', 17, 'XII', 8.2);
INSERT INTO public.moon VALUES (15, 'Atlas', 17, 'XV', 8.5);
INSERT INTO public.moon VALUES (16, 'Pan', 17, 'XVIII', 9.2);
INSERT INTO public.moon VALUES (17, 'Daphnis', 17, 'XXXV', NULL);
INSERT INTO public.moon VALUES (18, 'Methone', 17, 'XXXII', NULL);
INSERT INTO public.moon VALUES (19, 'Siamaq', 17, 'XXIX', 10.6);
INSERT INTO public.moon VALUES (20, 'Paaliaq', 17, 'XX', 11.7);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 5.97, 24, 1, true, 'Mostly harmless');
INSERT INTO public.planet VALUES (2, 'Mondas', 5.97, 24, 1, false, 'Twin planet of the Earth and homeworld to the Cybermen');
INSERT INTO public.planet VALUES (3, 'Vulcan', 3.30, 23, 1, true, 'Le Verrier''s fever dream');
INSERT INTO public.planet VALUES (4, 'Gallifrey', 7.6, 26, 3, true, 'Homeworld of the Doctor filled with pedantic bureaucrats');
INSERT INTO public.planet VALUES (5, 'Meepworld', 2.3, 21, 2, false, 'Home of the Meepkind');
INSERT INTO public.planet VALUES (6, 'Wrarth', 3.11, 24, 2, false, 'Home of the Wrarth');
INSERT INTO public.planet VALUES (7, 'Transsexual', 6.9, 23, 4, false, 'A place of seduction where hearts are cold because it''s nigh all day');
INSERT INTO public.planet VALUES (8, 'Mars', 6.41, 23, 1, true, 'Known to harbor manhunters');
INSERT INTO public.planet VALUES (13, 'Castrovalva', 2.1, 20, 5, false, 'Might not be actually Castrovalva');
INSERT INTO public.planet VALUES (14, 'Betelgeuse V', 2.4, 23, 7, false, 'Might make it difficult to satisfactorily explain what a Hrung is, nor why it should choose to collapse into Betelgeuse Seven');
INSERT INTO public.planet VALUES (15, 'Betelgeuse VII', 2.3, 12, 7, false, 'STATUS: Destroyed');
INSERT INTO public.planet VALUES (16, 'Schmanet', 3.7, 13, 8, false, 'Schmescription');
INSERT INTO public.planet VALUES (17, 'Saturn', 5.68, 26, 1, false, 'Has fuckton of moons');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (7, 'Betelgeuse', 1, false, false);
INSERT INTO public.star VALUES (2, 'Black sun', 4, true, true);
INSERT INTO public.star VALUES (1, 'Sun', 1, false, true);
INSERT INTO public.star VALUES (3, 'Binary star', 1, false, true);
INSERT INTO public.star VALUES (5, 'Phylox', 2, false, true);
INSERT INTO public.star VALUES (4, NULL, 3, false, true);
INSERT INTO public.star VALUES (8, 'Schmar', 6, false, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: known_native_known_native_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.known_native_known_native_id_seq', 11, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 17, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 8, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: known_native known_native_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.known_native
    ADD CONSTRAINT known_native_name_key UNIQUE (name);


--
-- Name: known_native known_native_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.known_native
    ADD CONSTRAINT known_native_name_key1 UNIQUE (name);


--
-- Name: known_native known_native_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.known_native
    ADD CONSTRAINT known_native_pkey PRIMARY KEY (known_native_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: star planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT planet_pkey PRIMARY KEY (star_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: planet star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT star_pkey PRIMARY KEY (planet_id);


--
-- Name: known_native known_native_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.known_native
    ADD CONSTRAINT known_native_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

