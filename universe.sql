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
    diameter_km integer NOT NULL,
    orbital_period_days integer NOT NULL
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    has_life boolean NOT NULL,
    description text,
    galaxy_types character varying(20) NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    has_life boolean NOT NULL,
    description text,
    distance_from_earth numeric,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    has_life boolean NOT NULL,
    description text,
    planet_types character varying(20) NOT NULL,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    has_life boolean NOT NULL,
    description text,
    star_type character varying(50) NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 940, 1682);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 525, 1325);
INSERT INTO public.asteroid VALUES (3, 'Eros', 17, 643);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', true, 'A barred spiral galaxy containing our solar system, billions of stars, and the only known life in the universe.', 'Barred Spiral');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', false, 'The nearest large galaxy to the Milky Way, currently on a collision course with us in about 4.5 billion years.', 'Spiral');
INSERT INTO public.galaxy VALUES (3, 'Messier 87', false, 'A massive elliptical galaxy in the Virgo cluster, famous for hosting the first supermassive black hole ever imaged by humans.', 'Elliptical');
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', false, 'A chaotic, faint satellite galaxy that orbits the Milky Way, rich in gas and active star-forming regions.', 'Irregular');
INSERT INTO public.galaxy VALUES (5, 'Kepler-Prime', true, 'A highly dense ancient galaxy where older stars have allowed advanced micro-biological life forms to evolve across multiple sectors.', 'Lenticular');
INSERT INTO public.galaxy VALUES (6, 'The Void Ring', false, 'An extremely isolated, ring-shaped galaxy located deep within a cosmic void, featuring almost no active star formation.', 'Ring');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', false, 'Earth''s only natural satellite, heavily cratered and responsible for driving our ocean tides.', 384400.00, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', false, 'The larger and closer of the two Martian moons, shaped like a potato and slowly spiraling inward.', 227900000.00, 2);
INSERT INTO public.moon VALUES (3, 'Deimos', false, 'The smaller, outermost moon of Mars, with a highly smooth appearance due to a thick layer of dust.', 227940000.00, 2);
INSERT INTO public.moon VALUES (4, 'Io', false, 'The most volcanically active body in the solar system, covered in yellow-orange sulfur blazes.', 778500000.00, 3);
INSERT INTO public.moon VALUES (5, 'Europa', true, 'A frozen world hosting a vast sub-surface liquid water ocean under its ice shell, hinting at microbial life.', 778540000.00, 3);
INSERT INTO public.moon VALUES (6, 'Ganymede', false, 'The largest moon in our solar system, even bigger than the planet Mercury, with its own magnetic field.', 778580000.00, 3);
INSERT INTO public.moon VALUES (7, 'Callisto', false, 'An ancient, heavily cratered ice-and-rock world with little to no current geological activity.', 778620000.00, 3);
INSERT INTO public.moon VALUES (8, 'Titan', true, 'A massive moon wrapped in a thick nitrogen atmosphere, featuring lakes of liquid methane and ethane.', 1433000000.00, 4);
INSERT INTO public.moon VALUES (9, 'Enceladus', true, 'A tiny, icy moon that shoots massive plumes of water vapor into space from global subsurface oceans.', 1433200000.00, 4);
INSERT INTO public.moon VALUES (10, 'Mimas', false, 'A small ice moon dominated by a giant impact crater, making it look strikingly like the Death Star.', 1433400000.00, 4);
INSERT INTO public.moon VALUES (11, 'Iapetus', false, 'A unique, two-toned moon with one starkly dark hemisphere and one brilliantly bright snow hemisphere.', 1433600000.00, 4);
INSERT INTO public.moon VALUES (12, 'Rhea', false, 'Saturn''s second-largest moon, a highly cratered ice body with a very tenuous oxygen-carbon dioxide atmosphere.', 1433800000.00, 4);
INSERT INTO public.moon VALUES (13, 'V-Alpha', false, 'A scorched chunk of obsidian rock constantly bombarded by intense solar wind flares.', 2400000000000.00, 5);
INSERT INTO public.moon VALUES (14, 'V-Beta', false, 'An iron-dense remnant fragment orbiting erratically in its planet''s gravity well.', 2400050000000.00, 5);
INSERT INTO public.moon VALUES (15, 'Zephyr', false, 'A gaseous micro-satellite captured by the planet''s overwhelming gravity pull.', 2410000000000.00, 6);
INSERT INTO public.moon VALUES (16, 'Smaragd', true, 'An emerald-tinted moon holding dense fungal bio-spores interacting with the planet''s atmosphere.', 45000000000000.00, 9);
INSERT INTO public.moon VALUES (17, 'Jade', false, 'A calm, reflective crystal-silicate moon providing steady tidal rhythms to the world below.', 45000100000000.00, 9);
INSERT INTO public.moon VALUES (18, 'Naiad-Prime', true, 'An icy aqua-satellite whose melting glaciated runoff feeds the ocean world below during solar shifts.', 45200000000000.00, 10);
INSERT INTO public.moon VALUES (19, 'Pyre', false, 'A hellish satellite constantly superheated by the magma fields of its parent planet.', 99000000000000.00, 11);
INSERT INTO public.moon VALUES (20, 'Slag', false, 'A cold, burnt-out cinder chunk floating through heavy volcanic ash clouds.', 99000200000000.00, 11);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', true, 'Our home planet, the only known celestial body supporting a massive biosphere and liquid water oceans.', 'Terrestrial', 1);
INSERT INTO public.planet VALUES (2, 'Mars', false, 'The Red Planet, a cold, desert world with a thin atmosphere and signs of ancient liquid water.', 'Terrestrial', 1);
INSERT INTO public.planet VALUES (3, 'Jupiter', false, 'The largest planet in our solar system, a massive gas giant famous for its Great Red Spot storm.', 'Gas Giant', 1);
INSERT INTO public.planet VALUES (4, 'Saturn', false, 'A spectacular gas giant known for its extensive, bright, and complex ring system made of ice and rock.', 'Gas Giant', 1);
INSERT INTO public.planet VALUES (5, 'Vega-Prime', false, 'A scorched, rocky world orbiting dangerously close to its fast-spinning host star.', 'Terrestrial', 2);
INSERT INTO public.planet VALUES (6, 'Aeolus', false, 'A turbulent gas giant with ultra-high-speed atmospheric winds due to intense stellar radiation.', 'Gas Giant', 2);
INSERT INTO public.planet VALUES (7, 'Mirphak-B', false, 'A dense, iron-rich planet with a highly reflective, metallic atmosphere.', 'Terrestrial', 3);
INSERT INTO public.planet VALUES (8, 'Chronos', false, 'A massive super-Jupiter exoplanet slowly being stripped of its atmosphere by its violent parent star.', 'Gas Giant', 4);
INSERT INTO public.planet VALUES (9, 'Verdant', true, 'A tidally locked planet where complex plant and insect life thrives in a permanent twilight zone.', 'Terrestrial', 5);
INSERT INTO public.planet VALUES (10, 'Siren', true, 'A global ocean world covered entirely by deep water, home to diverse aquatic micro-organisms.', 'Ocean World', 5);
INSERT INTO public.planet VALUES (11, 'Obsidian', false, 'A dark, volcanic world covered in active basaltic lava flows and cooling magma oceans.', 'Volcanic', 6);
INSERT INTO public.planet VALUES (12, 'Cinder', false, 'A desolate, airless chunk of rock slowly breaking apart under intense gravitational tides.', 'Terrestrial', 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', true, 'Our home star, a yellow dwarf that sustains life on Earth and sits in the Orion Arm of the Milky Way.', 'Yellow Dwarf', 1);
INSERT INTO public.star VALUES (2, 'Vega', false, 'A bright, blue-tinted star in the northern sky that rotates so rapidly it has flattened into an oval shape.', 'Main Sequence A-type', 1);
INSERT INTO public.star VALUES (3, 'Alpheratz', false, 'The brightest star in the Andromeda constellation, chemically peculiar with high levels of mercury and manganese.', 'Blue Subgiant', 2);
INSERT INTO public.star VALUES (4, 'P1', false, 'A hyper-luminous supergiant star discovered near the central core of the Messier 87 galaxy.', 'Blue Supergiant', 3);
INSERT INTO public.star VALUES (5, 'Aurelia', true, 'A stable, long-lived red dwarf star hosting a complex system of tidally locked, life-bearing planets.', 'Red Dwarf', 5);
INSERT INTO public.star VALUES (6, 'Xenon-Alpha', false, 'A highly unstable, pulsating star on the verge of collapsing into a supernova, located in a remote cosmic ring.', 'Wolf-Rayet Star', 6);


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
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key1 UNIQUE (name);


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
-- Name: moon moon_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key1 UNIQUE (name);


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
-- Name: planet planet_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key1 UNIQUE (name);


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
-- Name: star star_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key1 UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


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

