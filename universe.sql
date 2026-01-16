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
    name character varying(20) NOT NULL,
    galaxy_id integer NOT NULL,
    estimated_star_count integer,
    age_million_years integer,
    galaxy_type text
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
-- Name: last_one; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.last_one (
    last_one_id integer NOT NULL,
    name character varying(20) NOT NULL,
    last_column integer
);


ALTER TABLE public.last_one OWNER TO freecodecamp;

--
-- Name: last_one_last_one_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.last_one_last_one_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.last_one_last_one_id_seq OWNER TO freecodecamp;

--
-- Name: last_one_last_one_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.last_one_last_one_id_seq OWNED BY public.last_one.last_one_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    name character varying(20) NOT NULL,
    moon_id integer NOT NULL,
    mean_radius_km integer,
    mass_earth_moons numeric,
    composition text,
    planet_id integer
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
    name character varying(20) NOT NULL,
    planet_id integer NOT NULL,
    planet_type text,
    has_atmosphere boolean,
    mass_earths numeric,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    name character varying(20) NOT NULL,
    mass_solar numeric,
    has_planets boolean,
    star_id integer NOT NULL,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: last_one last_one_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.last_one ALTER COLUMN last_one_id SET DEFAULT nextval('public.last_one_last_one_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('Milky Way', 1, 250000, 13600, 'Spiral');
INSERT INTO public.galaxy VALUES ('Andromeda', 2, 1000000, 10000, 'Spiral');
INSERT INTO public.galaxy VALUES ('Triangulum', 3, 40000, 12000, 'Spiral');
INSERT INTO public.galaxy VALUES ('Messier 87', 4, 1200000, 13000, 'Elliptical');
INSERT INTO public.galaxy VALUES ('Large Magellanic', 5, 30000, 13000, 'Irregular');
INSERT INTO public.galaxy VALUES ('Sombrero', 6, 800000, 13000, 'Spiral');


--
-- Data for Name: last_one; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.last_one VALUES (1, 'merhaba', 1);
INSERT INTO public.last_one VALUES (2, 'bay bay', 2);
INSERT INTO public.last_one VALUES (3, 'gorusuruz', 2);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('LunaX', 1, 1737, 1.0, 'Rocky', 1);
INSERT INTO public.moon VALUES ('PhobosX', 2, 11, 0.00001, 'Rocky', 1);
INSERT INTO public.moon VALUES ('DeimosX', 3, 6, 0.000002, 'Rocky', 1);
INSERT INTO public.moon VALUES ('IoX', 4, 1821, 0.015, 'Volcanic', 1);
INSERT INTO public.moon VALUES ('EuropaX', 5, 1560, 0.008, 'Ice', 1);
INSERT INTO public.moon VALUES ('GanymedeX', 6, 2634, 0.025, 'Ice-Rock', 1);
INSERT INTO public.moon VALUES ('CallistoX', 7, 2410, 0.018, 'Ice-Rock', 1);
INSERT INTO public.moon VALUES ('TitanX', 8, 2575, 0.022, 'Ice', 1);
INSERT INTO public.moon VALUES ('EnceladusX', 9, 252, 0.00018, 'Ice', 1);
INSERT INTO public.moon VALUES ('MimasX', 10, 198, 0.00006, 'Ice', 1);
INSERT INTO public.moon VALUES ('TritonX', 11, 1353, 0.0036, 'Ice', 1);
INSERT INTO public.moon VALUES ('CharonX', 12, 606, 0.0025, 'Ice-Rock', 1);
INSERT INTO public.moon VALUES ('OberonX', 13, 761, 0.003, 'Ice', 1);
INSERT INTO public.moon VALUES ('TitaniaX', 14, 789, 0.004, 'Ice', 1);
INSERT INTO public.moon VALUES ('RheaX', 15, 763, 0.003, 'Ice', 1);
INSERT INTO public.moon VALUES ('IapetusX', 16, 734, 0.003, 'Ice', 1);
INSERT INTO public.moon VALUES ('DioneX', 17, 561, 0.0018, 'Ice', 1);
INSERT INTO public.moon VALUES ('TethysX', 18, 531, 0.0011, 'Ice', 1);
INSERT INTO public.moon VALUES ('HyperionX', 19, 135, 0.00003, 'Porous Ice', 1);
INSERT INTO public.moon VALUES ('MirandaX', 20, 236, 0.0006, 'Ice', 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('MercuryX', 1, 'Terrestrial', false, 0.055, 1);
INSERT INTO public.planet VALUES ('VenusX', 2, 'Terrestrial', true, 0.815, 1);
INSERT INTO public.planet VALUES ('EarthX', 3, 'Terrestrial', true, 1.0, 1);
INSERT INTO public.planet VALUES ('MarsX', 4, 'Terrestrial', true, 0.107, 1);
INSERT INTO public.planet VALUES ('JupiterX', 5, 'Gas Giant', true, 317.8, 1);
INSERT INTO public.planet VALUES ('SaturnX', 6, 'Gas Giant', true, 95.2, 1);
INSERT INTO public.planet VALUES ('UranusX', 7, 'Ice Giant', true, 14.5, 1);
INSERT INTO public.planet VALUES ('NeptuneX', 8, 'Ice Giant', true, 17.1, 1);
INSERT INTO public.planet VALUES ('Kepler22b', 9, 'Super-Earth', true, 36.0, 1);
INSERT INTO public.planet VALUES ('Gliese581c', 10, 'Super-Earth', true, 5.5, 1);
INSERT INTO public.planet VALUES ('HD209458b', 11, 'Hot Jupiter', true, 220.0, 1);
INSERT INTO public.planet VALUES ('WASP12b', 12, 'Hot Jupiter', true, 450.0, 1);
INSERT INTO public.planet VALUES ('TRAPPIST1e', 13, 'Terrestrial', true, 0.77, 1);
INSERT INTO public.planet VALUES ('TRAPPIST1f', 14, 'Terrestrial', true, 0.93, 1);
INSERT INTO public.planet VALUES ('TRAPPIST1g', 15, 'Terrestrial', true, 1.15, 1);
INSERT INTO public.planet VALUES ('Kepler16b', 16, 'Gas Giant', true, 105.0, 1);
INSERT INTO public.planet VALUES ('Kepler452b', 17, 'Super-Earth', true, 5.0, 1);
INSERT INTO public.planet VALUES ('ProximaB', 18, 'Terrestrial', true, 1.27, 1);
INSERT INTO public.planet VALUES ('LHS1140b', 19, 'Super-Earth', true, 6.6, 1);
INSERT INTO public.planet VALUES ('TOI700d', 20, 'Terrestrial', true, 1.72, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('Sun', 1.0, true, 1, 1);
INSERT INTO public.star VALUES ('ProximaCentauri', 0.122, true, 2, 1);
INSERT INTO public.star VALUES ('SiriusA', 2.02, false, 3, 1);
INSERT INTO public.star VALUES ('Betelgeuse', 11.6, false, 4, 2);
INSERT INTO public.star VALUES ('Rigel', 21.0, false, 5, 6);
INSERT INTO public.star VALUES ('Vega', 2.135, true, 6, 3);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: last_one_last_one_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.last_one_last_one_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 20, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: last_one last_one_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.last_one
    ADD CONSTRAINT last_one_pkey PRIMARY KEY (last_one_id);


--
-- Name: moon moon_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_key UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: last_one uq_last_one_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.last_one
    ADD CONSTRAINT uq_last_one_name UNIQUE (name);


--
-- Name: star uq_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT uq_name UNIQUE (name);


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

