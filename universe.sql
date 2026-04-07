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
    name character varying(40) NOT NULL,
    galaxy_type_id integer NOT NULL,
    description text,
    discovered_by text,
    discovered_year integer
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
-- Name: galaxy_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_type (
    galaxy_type_id integer NOT NULL,
    name character varying(60) NOT NULL,
    description text,
    discoverd_by text,
    discovered_year integer
);


ALTER TABLE public.galaxy_type OWNER TO freecodecamp;

--
-- Name: galaxy_types_galaxy_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_types_galaxy_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_types_galaxy_type_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_types_galaxy_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_types_galaxy_type_id_seq OWNED BY public.galaxy_type.galaxy_type_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(60) NOT NULL,
    description text,
    planet_id integer NOT NULL,
    discovered_by text,
    discovered_year integer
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
    name character varying(60) NOT NULL,
    planet_type_id integer,
    known_to_have_water boolean,
    description text,
    number_of_moons integer,
    orbital_distance_in_au numeric,
    is_dwarf boolean,
    discovered_by text,
    discovered_year integer,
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
-- Name: planet_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_type (
    planet_type_id integer NOT NULL,
    name character varying(60) NOT NULL,
    description text,
    discoverd_by text,
    discovered_year integer
);


ALTER TABLE public.planet_type OWNER TO freecodecamp;

--
-- Name: planet_types_planet_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_types_planet_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_types_planet_type_id_seq OWNER TO freecodecamp;

--
-- Name: planet_types_planet_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_types_planet_type_id_seq OWNED BY public.planet_type.planet_type_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    star_type_id integer NOT NULL,
    age_in_millions_of_years integer,
    description text,
    discovered_by text,
    discovered_year integer,
    galaxy_id integer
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
-- Name: star_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star_type (
    star_type_id integer NOT NULL,
    name character varying(60) NOT NULL,
    description text,
    discoverd_by text,
    discovered_year integer
);


ALTER TABLE public.star_type OWNER TO freecodecamp;

--
-- Name: star_types_star_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_types_star_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_types_star_type_id_seq OWNER TO freecodecamp;

--
-- Name: star_types_star_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_types_star_type_id_seq OWNED BY public.star_type.star_type_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: galaxy_type galaxy_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type ALTER COLUMN galaxy_type_id SET DEFAULT nextval('public.galaxy_types_galaxy_type_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: planet_type planet_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type ALTER COLUMN planet_type_id SET DEFAULT nextval('public.planet_types_planet_type_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Name: star_type star_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_type ALTER COLUMN star_type_id SET DEFAULT nextval('public.star_types_star_type_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 5, 'The Milk way is about 100,000 - 120,000 light-years across, containing hundreds of billions of stars. It has bright central bulge with a supermassive black hole.', NULL, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 5, 'The closest large galaxy to the Milky Way, containing roughly a trillion stars and on course to merge with us in about 4.5 billion years.', NULL, NULL);
INSERT INTO public.galaxy VALUES (3, 'Centaurus A', 2, 'A massive elliptical galaxy famous for its strong radio emissions and a distinctive dust lane caused by a past merger.', NULL, NULL);
INSERT INTO public.galaxy VALUES (4, 'Cartwheel', 3, 'A striking ring-shaped galaxy formed by a high-speed collision that triggered intense star formation in its outer ring.', NULL, NULL);
INSERT INTO public.galaxy VALUES (5, 'Black Eye', 1, 'Known for its dark, obscuring dust band that gives it a "black eye" appearance; features counter-rotating gas layers.', NULL, NULL);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 4, 'A nearby satalilite galaxy of the Milky Way with active star-forming regions, including the famous Tarantula Nebula.', NULL, NULL);


--
-- Data for Name: galaxy_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_type VALUES (1, 'Spiral', NULL, NULL, NULL);
INSERT INTO public.galaxy_type VALUES (2, 'Elliptical', NULL, NULL, NULL);
INSERT INTO public.galaxy_type VALUES (3, 'Lenticular', NULL, NULL, NULL);
INSERT INTO public.galaxy_type VALUES (4, 'Irregular', NULL, NULL, NULL);
INSERT INTO public.galaxy_type VALUES (5, 'Barred Spiral', NULL, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Lunar', 'Earth''s only natural satellite; stabilizes earth''s tilt and drives tides.', 3, NULL, NULL);
INSERT INTO public.moon VALUES (2, 'Phobos', 'A small, irregular moon slowly spiralling inward; may break apart in the future.', 4, NULL, NULL);
INSERT INTO public.moon VALUES (3, 'Deimons', 'Tiny and distant; smoother and more stable than Phobos', 4, NULL, NULL);
INSERT INTO public.moon VALUES (4, 'Io', 'The most volcanically active body in the Solar System', 5, NULL, NULL);
INSERT INTO public.moon VALUES (5, 'Europa', 'Icy surface with a likely subsurface ocean; major target for life-search missions.', 5, NULL, NULL);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in the Solar System; even bigger than Mercury.', 5, NULL, NULL);
INSERT INTO public.moon VALUES (7, 'Titan', 'Thick atmosphere and methane lakes; the only moon with stable surface liquids.', 6, NULL, NULL);
INSERT INTO public.moon VALUES (8, 'Enceladus', 'Geysers eject water from a subsurface ocean; extremely promising for life..', 6, NULL, NULL);
INSERT INTO public.moon VALUES (9, 'Mimas', 'Known for its giant crater that makes it resemble the "Death Star".', 6, NULL, NULL);
INSERT INTO public.moon VALUES (10, 'Tethys', 'Bright, Icy moon with a huge canyon system.', 6, NULL, NULL);
INSERT INTO public.moon VALUES (11, 'Dione', 'Icy surface with bright streaks and possible internal activity.', 6, NULL, NULL);
INSERT INTO public.moon VALUES (12, 'Rhea', 'Second-largest Saturnian moon; may have a thin ring system.', 6, NULL, NULL);
INSERT INTO public.moon VALUES (13, 'Lapetus', 'Famous for its two-tone coloration: one side dark, one side bright.', 6, NULL, NULL);
INSERT INTO public.moon VALUES (14, 'Miranda', 'Chaotic terrain with cliffs and fractures; looks like it was reassembled.', 7, NULL, NULL);
INSERT INTO public.moon VALUES (15, 'Ariel', 'Bright, icy moon with canyons and signs of past resurfacing.', 7, NULL, NULL);
INSERT INTO public.moon VALUES (16, 'Umbriel', 'Dark and heavily cratered; one of the least reflective moons.', 7, NULL, NULL);
INSERT INTO public.moon VALUES (17, 'Titania', 'Largest Uranian moon; features long canyons and tectonic faults.', 7, NULL, NULL);
INSERT INTO public.moon VALUES (18, 'Oberon', 'Dark, icy moon with many impact craters and bright ejecta.', 7, NULL, NULL);
INSERT INTO public.moon VALUES (19, 'Triton', 'Retrograde orbit suggests it was captured; has nitrogen geysers and a young surface.', 8, NULL, NULL);
INSERT INTO public.moon VALUES (20, 'Callisto', 'Heavily cratered and ancient; one of the oldest surfaces known.', 5, NULL, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, NULL, 'Smallest planet in our solar system, airless, cratered, and extremely hot on the day side and freezing at night.', NULL, 0.39, false, NULL, NULL, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 1, false, 'Thick CO2 atmosphere, runaway greenhouse effct, surface hot enough to melt lead.', NULL, 0.72, false, NULL, NULL, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 1, true, 'The only known world with life; balanced oceans, atmosphere, and geology.', NULL, 1.00, false, NULL, NULL, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 1, true, 'Cold desert world with polar ice caps, ancient riverbeds, and possbile subsurface brines.', NULL, 1.52, false, NULL, NULL, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 2, true, 'Largest planet in our solar system, massive storms (Including the Great Red Spot) and dozens of moons.', NULL, 5.20, false, NULL, NULL, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 2, true, 'Famous for its bright rings; low density; many moons including Titan and Enceladus.', NULL, 9.54, false, NULL, NULL, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 3, true, 'Tilted on its side; pale blue; cold upper atmosphere.', NULL, 19.22, false, NULL, NULL, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 3, true, 'Deep blue, extremely windy, with active storms and a dynamic atmosphere.', NULL, 30.06, false, NULL, NULL, 1);
INSERT INTO public.planet VALUES (9, 'Pluto', 4, true, 'Once considered the ninth planet, Pluto was reclassified as a dwarf planet in 2006 because it does not gravitationally dominate its orbit.', 5, 39.5, true, NULL, NULL, 1);
INSERT INTO public.planet VALUES (10, 'Eris', 4, true, 'One of five officially recognized dwarf planets; its discovery helped trigger the redefinition of "planet" and Pluto''s reclassification.', 1, 68.00, true, NULL, NULL, 1);
INSERT INTO public.planet VALUES (11, 'Haumea', 4, true, 'A fast-spinning dwarf planet with an elongated shape; one of the five officially recognised dwarf planets.', 2, 43.00, true, NULL, NULL, 1);
INSERT INTO public.planet VALUES (12, 'Makemake', 4, true, 'Another officially recognised dwarf planet located in the Kuiper Belt.', 1, 45.70, true, NULL, NULL, 1);


--
-- Data for Name: planet_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_type VALUES (1, 'Terrestial a.k.a Rocky', 'Solid, Rocky worlds with metal cores.', NULL, NULL);
INSERT INTO public.planet_type VALUES (2, 'Gas Giants', 'Huge planets made mostly of hydrogen and helium, with small rocky cores.', NULL, NULL);
INSERT INTO public.planet_type VALUES (3, 'Ice Giants', 'Large planets rich in water, methane, ammonia, and other "ices", with thick atmospheres.', NULL, NULL);
INSERT INTO public.planet_type VALUES (4, 'Dwarf', 'Small, round bodies that orbit the Sun but have not cleared their orbital neighborhood.', NULL, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sirius A', 2, 240, 'Sirius B - it''s white dwarf companion - is much older, but Sirius A itself is young and bright.', NULL, NULL, 1);
INSERT INTO public.star VALUES (2, 'Betelgeus', 3, 8, 'A massive, swollen star nearing the end of its life. Known for dramatic brightness changes and destined to explode as a supernova.', NULL, NULL, 1);
INSERT INTO public.star VALUES (3, 'Rigel', 7, 7, 'One of the most luminous stars visible to the naked eye. Burns fuel extremely fast and shines with intense blue-white light.', NULL, NULL, 1);
INSERT INTO public.star VALUES (4, 'Vega', 2, 450, 'Bright, nearby, and rapidly rotating. Historically used as the zero-point for the magnitude scale. Part of the Summer Triangle..', NULL, NULL, 1);
INSERT INTO public.star VALUES (5, 'Arcturus', 3, 7100, 'An older, evolved star moving unusually fast relative to the Milky Way''s disk. One of the brightest stars in the northern sky.', NULL, NULL, 1);
INSERT INTO public.star VALUES (6, 'Proxima Centauri', 1, 4800, 'The closest star to the Sun. Small, cool, and flare-active, with at least two known exoplanets.', NULL, NULL, 1);


--
-- Data for Name: star_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star_type VALUES (1, 'Red Dwarfs', NULL, NULL, NULL);
INSERT INTO public.star_type VALUES (2, 'Main Sequence Stars', NULL, NULL, NULL);
INSERT INTO public.star_type VALUES (3, 'Red Giants', NULL, NULL, NULL);
INSERT INTO public.star_type VALUES (4, 'White Dwarfs', NULL, NULL, NULL);
INSERT INTO public.star_type VALUES (5, 'Neutron Stars', NULL, NULL, NULL);
INSERT INTO public.star_type VALUES (6, 'Brown Dwarfs', NULL, NULL, NULL);
INSERT INTO public.star_type VALUES (7, 'Blue Giants', NULL, NULL, NULL);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: galaxy_types_galaxy_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_types_galaxy_type_id_seq', 5, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: planet_types_planet_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_types_planet_type_id_seq', 4, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: star_types_star_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_types_star_type_id_seq', 7, true);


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
-- Name: galaxy_type galaxy_types_galaxy_type_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_types_galaxy_type_key UNIQUE (name);


--
-- Name: galaxy_type galaxy_types_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_types_pkey PRIMARY KEY (galaxy_type_id);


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
-- Name: planet planet_orbital_distance_in_au_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_orbital_distance_in_au_key UNIQUE (orbital_distance_in_au);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet_type planet_types_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_types_name_key UNIQUE (name);


--
-- Name: planet_type planet_types_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_types_pkey PRIMARY KEY (planet_type_id);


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
-- Name: star_type star_types_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_type
    ADD CONSTRAINT star_types_name_key UNIQUE (name);


--
-- Name: star_type star_types_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_type
    ADD CONSTRAINT star_types_pkey PRIMARY KEY (star_type_id);


--
-- Name: galaxy galaxy_galaxy_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_type_id_fkey FOREIGN KEY (galaxy_type_id) REFERENCES public.galaxy_type(galaxy_type_id);


--
-- Name: moon moon_planet_it_orbits_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_it_orbits_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_planet_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_type_id_fkey FOREIGN KEY (planet_type_id) REFERENCES public.planet_type(planet_type_id);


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
-- Name: star star_star_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_type_id_fkey FOREIGN KEY (star_type_id) REFERENCES public.star_type(star_type_id);


--
-- PostgreSQL database dump complete
--

