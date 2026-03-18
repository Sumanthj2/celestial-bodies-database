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
-- Name: country; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.country (
    country_id integer NOT NULL,
    name character varying(200) NOT NULL,
    population_in_million numeric(4,1)
);


ALTER TABLE public.country OWNER TO freecodecamp;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    name character varying(100) NOT NULL,
    age_in_million_of_years integer NOT NULL,
    disatnce_from_earth integer NOT NULL,
    rotation_speed numeric(4,1) NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean,
    galaxy_id integer NOT NULL,
    description text NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    age_in_miilions_of_years integer NOT NULL,
    disatnce_from_earth integer NOT NULL,
    rotation_speed numeric(4,1) NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    description text NOT NULL,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth integer NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean,
    description text NOT NULL,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth integer NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean,
    description text NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Data for Name: country; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.country VALUES (1, 'India', 950.0);
INSERT INTO public.country VALUES (2, 'USA', 331.0);
INSERT INTO public.country VALUES (3, 'China', 980.0);
INSERT INTO public.country VALUES (4, 'Brazil', 214.0);
INSERT INTO public.country VALUES (5, 'Germany', 83.0);
INSERT INTO public.country VALUES (6, 'Japan', 125.0);
INSERT INTO public.country VALUES (7, 'Canada', 40.0);
INSERT INTO public.country VALUES (8, 'Australia', 26.0);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('Milky Way', 13600, 0, 250.5, true, true, 1, 'Our home galaxy');
INSERT INTO public.galaxy VALUES ('Andromeda', 10000, 2537000, 225.3, false, true, 2, 'Nearest large galaxy');
INSERT INTO public.galaxy VALUES ('Triangulum', 12000, 3000000, 190.2, false, true, 3, 'Local group spiral galaxy');
INSERT INTO public.galaxy VALUES ('Whirlpool', 11000, 23000000, 210.6, false, true, 4, 'Interacting spiral galaxy');
INSERT INTO public.galaxy VALUES ('Sombrero', 13000, 29000000, 240.8, false, true, 5, 'Bright galaxy');
INSERT INTO public.galaxy VALUES ('Pinwheel', 14000, 21000000, 200.4, false, true, 6, 'Face on spiral galaxy');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'MoonA', 4500, 384000, 27.3, false, true, 'Natural satellite', 3);
INSERT INTO public.moon VALUES (2, 'MoonB', 4200, 300000, 10.5, false, true, 'Rocky moon', 3);
INSERT INTO public.moon VALUES (3, 'MoonC', 4100, 250000, 15.2, false, true, 'Small moon', 4);
INSERT INTO public.moon VALUES (4, 'MoonD', 3900, 200000, 12.1, false, true, 'Dusty moon', 4);
INSERT INTO public.moon VALUES (5, 'MoonE', 3800, 500000, 20.4, false, true, 'Ice moon', 5);
INSERT INTO public.moon VALUES (6, 'MoonF', 3700, 600000, 18.3, false, true, 'Cold moon', 5);
INSERT INTO public.moon VALUES (7, 'MoonG', 3600, 700000, 14.7, false, true, 'Gas giant moon', 6);
INSERT INTO public.moon VALUES (8, 'MoonH', 3500, 800000, 22.5, false, true, 'Orbiting moon', 6);
INSERT INTO public.moon VALUES (9, 'MoonI', 3400, 900000, 11.6, false, true, 'Rock moon', 7);
INSERT INTO public.moon VALUES (10, 'MoonJ', 3300, 1000000, 19.2, false, true, 'Frozen moon', 7);
INSERT INTO public.moon VALUES (11, 'MoonK', 3200, 1100000, 9.8, false, true, 'Dust moon', 8);
INSERT INTO public.moon VALUES (12, 'MoonL', 3100, 1200000, 16.4, false, true, 'Gray moon', 8);
INSERT INTO public.moon VALUES (13, 'MoonM', 3000, 1300000, 21.1, false, true, 'Large moon', 9);
INSERT INTO public.moon VALUES (14, 'MoonN', 2900, 1400000, 17.5, false, true, 'Bright moon', 9);
INSERT INTO public.moon VALUES (15, 'MoonO', 2800, 1500000, 13.6, false, true, 'Orbit moon', 10);
INSERT INTO public.moon VALUES (16, 'MoonP', 2700, 1600000, 8.4, false, true, 'Rocky satellite', 10);
INSERT INTO public.moon VALUES (17, 'MoonQ', 2600, 1700000, 12.9, false, true, 'Cold satellite', 11);
INSERT INTO public.moon VALUES (18, 'MoonR', 2500, 1800000, 14.3, false, true, 'Ice satellite', 11);
INSERT INTO public.moon VALUES (19, 'MoonS', 2400, 1900000, 10.7, false, true, 'Dust satellite', 12);
INSERT INTO public.moon VALUES (20, 'MoonT', 2300, 2000000, 15.0, false, true, 'Small natural satellite', 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 4500, 77000000, false, true, 'Small rocky planet', 1);
INSERT INTO public.planet VALUES (2, 'Venus', 4500, 41000000, false, true, 'Hottest planet', 1);
INSERT INTO public.planet VALUES (3, 'Earth', 4500, 0, true, true, 'Supports life', 1);
INSERT INTO public.planet VALUES (4, 'Mars', 4500, 78000000, false, true, 'Red planet', 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 4500, 628000000, false, true, 'Largest planet', 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 4500, 1200000000, false, true, 'Planet with rings', 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 4500, 1500000000, false, true, 'Ice giant planet', 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 4500, 2000000000, false, true, 'Blue gas planet', 1);
INSERT INTO public.planet VALUES (9, 'Kepler22b', 4000, 600000000, false, true, 'Exoplanet', 2);
INSERT INTO public.planet VALUES (10, 'ProximaB', 4800, 4000000, false, true, 'Planet near Proxima Centauri', 5);
INSERT INTO public.planet VALUES (11, 'Gliese581g', 6000, 20000000, false, true, 'Possible habitable planet', 3);
INSERT INTO public.planet VALUES (12, 'HD209458b', 5000, 150000000, false, true, 'Gas giant exoplanet', 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 4600, 0, false, true, 'Star of our solar system', 1);
INSERT INTO public.star VALUES (2, 'Sirius', 242, 8600000, false, true, 'Brightest star in night sky', 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 10000, 642500000, false, true, 'Red supergiant star', 2);
INSERT INTO public.star VALUES (4, 'Rigel', 8000, 860000000, false, true, 'Blue supergiant star', 2);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 4500, 4010000, false, true, 'Closest star to Earth after Sun', 3);
INSERT INTO public.star VALUES (6, 'Vega', 455, 25000000, false, true, 'Bright star in Lyra constellation', 4);


--
-- Name: country country_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.country
    ADD CONSTRAINT country_name_key UNIQUE (name);


--
-- Name: country country_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.country
    ADD CONSTRAINT country_pkey PRIMARY KEY (country_id);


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

