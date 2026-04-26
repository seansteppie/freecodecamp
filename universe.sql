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
-- Name: collection; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.collection (
    collection_id integer NOT NULL,
    name character varying(10),
    star_id integer NOT NULL,
    planet_id integer NOT NULL,
    moon_id integer NOT NULL
);


ALTER TABLE public.collection OWNER TO freecodecamp;

--
-- Name: collection_collection_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.collection_collection_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.collection_collection_id_seq OWNER TO freecodecamp;

--
-- Name: collection_collection_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.collection_collection_id_seq OWNED BY public.collection.collection_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(20) NOT NULL,
    description text,
    luminosity integer NOT NULL,
    mass integer NOT NULL,
    density numeric NOT NULL,
    red_shifted boolean NOT NULL,
    spiral boolean NOT NULL,
    star_id integer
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
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(20) NOT NULL,
    planet_id integer NOT NULL,
    diameter integer NOT NULL,
    mass integer NOT NULL,
    density numeric NOT NULL,
    has_water boolean NOT NULL,
    human_visited boolean NOT NULL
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
    name character varying(20) NOT NULL,
    star_id integer NOT NULL,
    moon_id integer NOT NULL,
    diameter integer NOT NULL,
    mass integer NOT NULL,
    density numeric NOT NULL,
    has_water boolean NOT NULL,
    human_visited boolean NOT NULL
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
    star_id integer NOT NULL,
    name character varying(20) NOT NULL,
    galaxy_id integer NOT NULL,
    planet_id integer NOT NULL,
    luminosity integer NOT NULL,
    mass integer NOT NULL,
    density numeric NOT NULL,
    dwarf boolean NOT NULL,
    gclass boolean NOT NULL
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
-- Name: collection collection_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.collection ALTER COLUMN collection_id SET DEFAULT nextval('public.collection_collection_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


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
-- Data for Name: collection; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.collection VALUES (1, 'earth', 1, 1, 1);
INSERT INTO public.collection VALUES (2, 'mars', 1, 2, 7);
INSERT INTO public.collection VALUES (3, 'jupiter', 1, 3, 3);
INSERT INTO public.collection VALUES (4, 'saturn', 1, 4, 25);
INSERT INTO public.collection VALUES (5, 'uranus', 1, 5, 26);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'milky way', 'home of humans', 10000, 10000, 100.23, false, true, NULL);
INSERT INTO public.galaxy VALUES (2, 'galaxy_1', 'Galaxy 1', 1001, 100, 9.9, false, false, NULL);
INSERT INTO public.galaxy VALUES (3, 'galaxy_2', 'Galaxy 2', 1002, 100, 9.9, false, true, NULL);
INSERT INTO public.galaxy VALUES (4, 'galaxy_3', 'Galaxy 3', 1003, 100, 9.9, false, false, NULL);
INSERT INTO public.galaxy VALUES (5, 'galaxy_4', 'Galaxy 4', 1004, 100, 9.9, true, true, NULL);
INSERT INTO public.galaxy VALUES (6, 'galaxy_5', 'Galaxy 5', 1005, 100, 9.9, false, false, NULL);
INSERT INTO public.galaxy VALUES (7, 'galaxy_6', 'Galaxy 6', 1006, 100, 9.9, true, false, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'the moon', 1, 1000, 1000, 23.3, true, true);
INSERT INTO public.moon VALUES (3, 'io', 3, 333, 444, 34.2, true, true);
INSERT INTO public.moon VALUES (4, 'euroapa', 3, 22, 3, 22.1, true, true);
INSERT INTO public.moon VALUES (5, 'ganymede', 3, 22, 3, 22.1, true, true);
INSERT INTO public.moon VALUES (6, 'calisto', 3, 22, 3, 22.1, true, true);
INSERT INTO public.moon VALUES (7, 'phobos', 2, 22, 3, 22.1, true, true);
INSERT INTO public.moon VALUES (8, 'deimos', 2, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (9, 'amalthea', 3, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (10, 'himalia', 3, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (11, 'elara', 3, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (12, 'pasiphae', 3, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (13, 'sinope', 3, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (14, 'lysithe', 3, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (15, 'carme', 3, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (16, 'ananke', 3, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (17, 'lede', 3, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (18, 'thebe', 3, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (19, 'adrastea', 3, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (20, 'metis', 3, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (21, 'callirrhoe', 3, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (22, 'themisto', 3, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (23, 'megaclite', 3, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (24, 'mimas', 4, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (25, 'enceladus', 4, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (26, 'ariel', 5, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (27, 'titania', 5, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (28, 'triton', 7, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (29, 'galatea', 7, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (30, 'charon', 8, 22, 3, 221, true, true);
INSERT INTO public.moon VALUES (31, 'nix', 8, 22, 3, 221, true, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'earth', 1, 1, 99999, 8888, 2000.3, true, true);
INSERT INTO public.planet VALUES (2, 'mars', 1, 1, 3000, 4000, 2.3, true, true);
INSERT INTO public.planet VALUES (3, 'jupiter', 1, 1, 3000, 4000, 2.3, true, true);
INSERT INTO public.planet VALUES (4, 'saturn', 1, 1, 3000, 4000, 2.3, true, true);
INSERT INTO public.planet VALUES (5, 'uranus', 1, 1, 3000, 4000, 2.3, true, true);
INSERT INTO public.planet VALUES (6, 'mercury', 1, 1, 3000, 4000, 2.3, true, true);
INSERT INTO public.planet VALUES (7, 'neptune', 1, 1, 3000, 4000, 2.3, true, true);
INSERT INTO public.planet VALUES (8, 'pluto', 1, 1, 3000, 4000, 2.3, true, true);
INSERT INTO public.planet VALUES (9, 'haumea', 1, 1, 3000, 4000, 2.3, false, false);
INSERT INTO public.planet VALUES (10, 'quaoar', 1, 1, 3000, 4000, 2.3, false, false);
INSERT INTO public.planet VALUES (11, 'makemake', 1, 1, 3000, 4000, 2.3, false, false);
INSERT INTO public.planet VALUES (12, 'gonggon', 1, 1, 3000, 4000, 2.3, false, false);
INSERT INTO public.planet VALUES (13, 'eris', 1, 1, 3000, 4000, 2.3, false, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'sol', 1, 1, 10000, 10000, 23.1, false, true);
INSERT INTO public.star VALUES (2, 'sun1', 1, 1, 20000, 20000, 99.1, false, false);
INSERT INTO public.star VALUES (3, 'sun2', 1, 1, 20000, 20000, 99.1, false, false);
INSERT INTO public.star VALUES (4, 'sun3', 1, 1, 20000, 20000, 99.1, false, false);
INSERT INTO public.star VALUES (5, 'sun4', 1, 1, 20000, 20000, 99.1, false, false);
INSERT INTO public.star VALUES (6, 'sun5', 1, 1, 20000, 20000, 99.1, false, false);
INSERT INTO public.star VALUES (7, 'sun6', 1, 1, 20000, 20000, 99.1, false, false);


--
-- Name: collection_collection_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.collection_collection_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 31, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: collection collection_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.collection
    ADD CONSTRAINT collection_name_key UNIQUE (name);


--
-- Name: collection collection_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.collection
    ADD CONSTRAINT collection_pkey PRIMARY KEY (collection_id);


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
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: collection collection_moon_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.collection
    ADD CONSTRAINT collection_moon_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: collection collection_planet_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.collection
    ADD CONSTRAINT collection_planet_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: collection collection_star_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.collection
    ADD CONSTRAINT collection_star_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: galaxy galaxy_star_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_star_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon moon_planet_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_moon_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_moon_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: planet planet_star_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: star star_planet_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_planet_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- PostgreSQL database dump complete
--

