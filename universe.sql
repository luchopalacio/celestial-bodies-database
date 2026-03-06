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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(50) NOT NULL,
    diameter_km integer,
    is_potentially_hazardous boolean
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    number_of_stars integer,
    distance_from_earth numeric,
    is_spherical boolean NOT NULL,
    has_life boolean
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
    name character varying(50) NOT NULL,
    description text,
    diameter_in_km integer,
    orbital_period_days integer,
    mass numeric,
    is_spherical boolean,
    has_atmosphere boolean,
    planet_id integer NOT NULL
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
    name character varying(50) NOT NULL,
    description text,
    diameter_in_km integer,
    distance_from_star numeric,
    has_life boolean,
    is_spherical boolean,
    orbital_period_days integer,
    star_id integer NOT NULL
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
    name character varying(50) NOT NULL,
    description text,
    diameter_in_km integer,
    lifespan_in_million_years integer,
    mass numeric,
    is_spherical boolean,
    is_supernova_candidate boolean,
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 940, false);
INSERT INTO public.asteroid VALUES (2, 'Apophis', 1, true);
INSERT INTO public.asteroid VALUES (3, 'Bennu', 1, true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our galaxy', 13600, 100000000, 0, true, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest large galaxy', 10000, 1000000000, 2537000, true, false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral galaxy', 12000, 40000000, 3000000, true, false);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Interacting galaxy', 10000, 100000000, 23000000, true, false);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Bright galaxy', 13000, 80000000, 29000000, true, false);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 'Supergiant galaxy', 13000, 1000000000, 53000000, true, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (10, 'Titan', 'Only moon with a thick atmosphere.', 5150, 15, 13.45, true, true, 6);
INSERT INTO public.moon VALUES (11, 'Enceladus', 'Has water-rich plumes.', 504, 1, 0.11, true, true, 6);
INSERT INTO public.moon VALUES (12, 'Mimas', 'Looks like the Death Star.', 396, 1, 0.04, true, false, 6);
INSERT INTO public.moon VALUES (13, 'Iapetus', 'Known for its two-tone color.', 1469, 79, 1.80, true, false, 6);
INSERT INTO public.moon VALUES (14, 'Titania', 'Largest moon of Uranus.', 1577, 8, 3.50, true, false, 7);
INSERT INTO public.moon VALUES (15, 'Oberon', 'Most distant major moon of Uranus.', 1522, 13, 3.01, true, false, 7);
INSERT INTO public.moon VALUES (16, 'Triton', 'Largest moon of Neptune.', 2706, 5, 21.40, true, true, 8);
INSERT INTO public.moon VALUES (17, 'Sirius Luna A', 'Orbiting Sirius Prime', 1000, 12, 0.40, true, false, 10);
INSERT INTO public.moon VALUES (18, 'Sirius Luna B', 'Orbiting Sirius Prime', 500, 30, 0.05, false, false, 10);
INSERT INTO public.moon VALUES (19, 'Bellatrix Moon', 'Orbiting Bellatrixia', 2000, 100, 1.10, true, false, 12);
INSERT INTO public.moon VALUES (20, 'Rigel Satellite', 'Small rock around Rigel-7', 150, 5, 0.01, false, false, 13);
INSERT INTO public.moon VALUES (21, 'Vega Moon Alpha', 'First moon of Vega One', 1200, 20, 0.60, true, false, 15);
INSERT INTO public.moon VALUES (22, 'Vega Moon Beta', 'Second moon of Vega One', 300, 50, 0.02, false, false, 15);
INSERT INTO public.moon VALUES (1, 'Moon', 'Earths only natural satellite.', 3474, 27, 7.34, true, false, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Larger moon of Mars.', 22, 1, 0.01, false, false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smaller moon of Mars.', 12, 1, 0.01, false, false, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Most geologically active object.', 3642, 1, 8.93, true, true, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Has a subsurface ocean.', 3121, 3, 4.80, true, true, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in the solar system.', 5262, 7, 14.80, true, true, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Heavily cratered surface.', 4820, 16, 10.70, true, false, 5);
INSERT INTO public.moon VALUES (8, 'Amalthea', 'Small, potato-shaped inner moon of Jupiter.', 167, 0, 0.002, false, false, 5);
INSERT INTO public.moon VALUES (9, 'Himalia', 'Jupiter´s largest irregular, prograde satellite.', 170, 250, 0.004, false, false, 5);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'The smallest planet in our solar system.', 4879, 57.9, false, true, 88, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Second planet from the Sun, very hot.', 12104, 108.2, false, true, 225, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Our home planet, only one with known life.', 12742, 149.6, true, true, 365, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'The Red Planet.', 6779, 227.9, false, true, 687, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Largest planet in the solar system.', 139820, 778.6, false, true, 4333, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Famous for its complex ring system.', 116460, 1433.5, false, true, 10759, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'An ice giant with a tilted axis.', 50724, 2872.5, false, true, 30687, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'The most distant major planet.', 49244, 4495.1, false, true, 60190, 1);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 'Exoplanet in the habitable zone.', 14000, 7.5, false, true, 11, 5);
INSERT INTO public.planet VALUES (10, 'Sirius Prime', 'Hypothetical rocky planet', 15000, 150.0, false, true, 400, 2);
INSERT INTO public.planet VALUES (11, 'Sirius Minor', 'Small icy world', 3000, 450.5, false, true, 1200, 2);
INSERT INTO public.planet VALUES (12, 'Bellatrixia', 'A planet near a supergiant', 200000, 1500.0, false, true, 5000, 3);
INSERT INTO public.planet VALUES (13, 'Rigel-7', 'Famous in science fiction', 13000, 800.0, false, true, 2500, 4);
INSERT INTO public.planet VALUES (14, 'Proxima c', 'Cold super-earth', 25000, 1.5, false, true, 1900, 5);
INSERT INTO public.planet VALUES (15, 'Vega One', 'Dusty ring world', 18000, 90.0, false, true, 450, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Our star', 1392000, 10000, 1, true, false, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'Bright star', 2400000, 200, 2.1, true, false, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Red supergiant', 1200000000, 10, 20, true, true, 1);
INSERT INTO public.star VALUES (4, 'Rigel', 'Blue supergiant', 78000000, 8, 21, true, true, 1);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 'Closest star', 200000, 4000, 0.12, true, false, 1);
INSERT INTO public.star VALUES (6, 'Vega', 'Bright star', 2300000, 500, 2.1, true, false, 2);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 22, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 15, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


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
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy unique_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxy_name UNIQUE (name);


--
-- Name: moon unique_moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_moon_name UNIQUE (name);


--
-- Name: planet unique_planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_planet_name UNIQUE (name);


--
-- Name: star unique_star_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_star_name UNIQUE (name);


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

