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
-- Name: constellation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(255) NOT NULL,
    abbreviation character(3),
    description text
);


ALTER TABLE public.constellation OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.constellation_constellation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constellation_constellation_id_seq OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.constellation_constellation_id_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    planet_types text,
    galaxy_types text,
    distance_from_earth integer,
    density numeric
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
    name character varying(255) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    planet_types text,
    galaxy_types text,
    distance_from_earth integer,
    density numeric,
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
    name character varying(255) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    planet_types text,
    galaxy_types text,
    distance_from_earth integer,
    density numeric,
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
    name character varying(255) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    planet_types text,
    galaxy_types text,
    distance_from_earth integer,
    density numeric,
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
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellation_constellation_id_seq'::regclass);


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
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constellation VALUES (1, 'Orion', 'Ori', 'The Hunter, prominent winter constellation');
INSERT INTO public.constellation VALUES (2, 'Ursa Major', 'UMa', 'The Great Bear, contains the Big Dipper');
INSERT INTO public.constellation VALUES (3, 'Cygnus', 'Cyg', 'The Swan, also known as the Northern Cross');
INSERT INTO public.constellation VALUES (4, 'Scorpius', 'Sco', 'The Scorpion, visible in summer');
INSERT INTO public.constellation VALUES (5, 'Taurus', 'Tau', 'The Bull, contains the Pleiades');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', true, true, 13600, 'spiral-arm planets', 'spiral', 0, 0.000000000000000000000000001);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest spiral galaxy to the Milky Way', false, true, 10000, 'varied', 'spiral', 2500000, NULL);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Small spiral galaxy, member of Local Group', false, true, 8000, 'mostly old stars', 'spiral', 3000000, NULL);
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 'Giant elliptical galaxy with a supermassive black hole', false, true, 13000, 'few planets', 'elliptical', 53500000, NULL);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Classic spiral galaxy with prominent arms', false, true, 4000, 'many young stars', 'spiral', 23000000, NULL);
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 'Unusual spiral galaxy with a large central bulge', false, true, 9000, 'rich in globular clusters', 'spiral', 29000000, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth''s only natural satellite', false, true, 4500, 'rocky, dusty', 'Milky Way', 0, 3.34, 1);
INSERT INTO public.moon VALUES (2, 'Europa', 'Jupiter’s icy moon with a subsurface ocean', false, true, 4500, 'icy, water-ice crust', 'Milky Way', 634, 3.01, 3);
INSERT INTO public.moon VALUES (4, 'Ganymede', 'Largest moon in the solar system (Jupiter), has its own magnetic field', false, true, 4500, 'rocky, icy crust', 'Milky Way', 0, 1.94, 3);
INSERT INTO public.moon VALUES (5, 'Phobos', 'Small, irregular moon of Mars', false, false, 4500, 'rocky', 'Milky Way', 0, 1.88, 2);
INSERT INTO public.moon VALUES (6, 'Deimos', 'Even smaller moon of Mars', false, false, 4500, 'rocky', 'Milky Way', 0, 1.47, 2);
INSERT INTO public.moon VALUES (7, 'Io', 'Volcanic moon of Jupiter', false, true, 4500, 'volcanic', 'Milky Way', 0, 3.53, 3);
INSERT INTO public.moon VALUES (8, 'Callisto', 'Heavily cratered moon of Jupiter', false, true, 4500, 'icy, rocky', 'Milky Way', 0, 1.83, 3);
INSERT INTO public.moon VALUES (9, 'Titan', 'Large moon of Saturn with atmosphere', false, true, 4500, 'icy, methane lakes', 'Milky Way', 0, 1.88, 6);
INSERT INTO public.moon VALUES (10, 'Enceladus', 'Icy moon with geysers', false, true, 4500, 'icy', 'Milky Way', 0, 1.61, 6);
INSERT INTO public.moon VALUES (11, 'Triton', 'Neptune''s largest moon', false, true, 4500, 'icy, retrograde', 'Milky Way', 0, 2.06, 8);
INSERT INTO public.moon VALUES (12, 'Charon', 'Pluto''s large moon (dwarf planet not listed, use a placeholder planet? Assign to Neptune or add Pluto as planet)', false, true, 4500, 'icy', 'Milky Way', 0, 1.70, 8);
INSERT INTO public.moon VALUES (13, 'Mimas', 'Saturn moon with large crater', false, true, 4500, 'icy', 'Milky Way', 0, 1.15, 6);
INSERT INTO public.moon VALUES (14, 'Tethys', 'Saturn moon', false, true, 4500, 'icy', 'Milky Way', 0, 0.98, 6);
INSERT INTO public.moon VALUES (15, 'Dione', 'Saturn moon', false, true, 4500, 'icy', 'Milky Way', 0, 1.48, 6);
INSERT INTO public.moon VALUES (16, 'Rhea', 'Saturn moon', false, true, 4500, 'icy', 'Milky Way', 0, 1.24, 6);
INSERT INTO public.moon VALUES (17, 'Iapetus', 'Two‑tone Saturn moon', false, true, 4500, 'icy', 'Milky Way', 0, 1.08, 6);
INSERT INTO public.moon VALUES (18, 'Oberon', 'Uranus moon', false, true, 4500, 'icy', 'Milky Way', 0, 1.63, 7);
INSERT INTO public.moon VALUES (19, 'Titania', 'Largest Uranus moon', false, true, 4500, 'icy', 'Milky Way', 0, 1.71, 7);
INSERT INTO public.moon VALUES (20, 'Miranda', 'Uranus moon with extreme terrain', false, true, 4500, 'icy', 'Milky Way', 0, 1.20, 7);
INSERT INTO public.moon VALUES (3, 'Hyperion', 'Spongy, irregular moon of Saturn', false, false, 4500, 'rocky, icy', 'Milky Way', 0, 0.54, 6);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'Blue marble', true, true, 4500, 'terrestrial', 'Milky Way', 0, 5.51, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 'The Red Planet, potential for past microbial life', false, true, 4500, 'terrestrial, desert', 'Milky Way', 0, 3.93, 1);
INSERT INTO public.planet VALUES (3, 'Jupiter', 'Gas giant, largest planet in our solar system', false, true, 4500, 'gas giant', 'Milky Way', 0, 1.33, 1);
INSERT INTO public.planet VALUES (4, 'Venus', 'Earth''s "sister planet" with a toxic, thick atmosphere and extreme greenhouse effect', false, true, 4500, 'terrestrial, volcanic', 'Milky Way', 0, 5.24, 1);
INSERT INTO public.planet VALUES (5, 'Mercury', 'Smallest and closest planet to the Sun', false, true, 4500, 'terrestrial, rocky', 'Milky Way', 0, 5.43, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Famous for its ring system', false, true, 4500, 'gas giant', 'Milky Way', 0, 0.687, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant tilted on its side', false, true, 4500, 'ice giant', 'Milky Way', 0, 1.27, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Deep blue, strongest winds in solar system', false, true, 4500, 'ice giant', 'Milky Way', 0, 1.64, 1);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 'Exoplanet in habitable zone', false, true, 4000, 'super-Earth', 'Milky Way', 600, NULL, 6);
INSERT INTO public.planet VALUES (10, 'Proxima b', 'Earth-sized exoplanet around Proxima Centauri', false, true, 4850, 'terrestrial', 'Milky Way', 4, NULL, 2);
INSERT INTO public.planet VALUES (11, 'HD 209458b', 'Hot Jupiter with evaporating atmosphere', false, true, 5000, 'hot Jupiter', 'Milky Way', 150, NULL, 3);
INSERT INTO public.planet VALUES (12, 'Barnard''s Star b', 'Super-Earth around Barnard''s Star', false, true, 10000, 'super-Earth', 'Milky Way', 6, NULL, 7);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'The star at the center of our solar system', true, true, 4600, 'terrestrial, gas giant', 'Milky Way', 0, 1.41, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Closest known star to the Sun, part of the Alpha Centauri system', false, true, 4850, 'rocky exoplanet (Proxima b)', 'Milky Way', 4, NULL, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 'Binary star system (Sirius A and B), brightest in Earth''s night sky', false, true, 242, 'none known', 'Milky Way', 9, NULL, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'Red supergiant in Orion, expected to go supernova', false, true, 10, 'none', 'Milky Way', 640, 0.000012, 1);
INSERT INTO public.star VALUES (5, 'Polaris', 'The North Star, a Cepheid variable', false, true, 70, 'none known', 'Milky Way', 433, 0.0016, 1);
INSERT INTO public.star VALUES (6, 'Vega', 'Brightest star in Lyra, used as reference star', false, true, 455, 'possibly orbiting planets', 'Milky Way', 25, 0.97, 1);
INSERT INTO public.star VALUES (7, 'Barnard''s Star', 'Red dwarf, second closest star system', false, true, 10000, 'super-Earth candidate', 'Milky Way', 6, NULL, 1);


--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 3, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: constellation constellation_abbreviation_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_abbreviation_key UNIQUE (abbreviation);


--
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_unique UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unique UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon fk_moon_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: planet planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

