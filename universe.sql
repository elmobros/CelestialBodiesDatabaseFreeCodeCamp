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
    galaxy_age_in_millions_of_years integer,
    galaxy_number_of_species integer NOT NULL,
    galaxy_distance_from_earth numeric(3,1),
    galaxy_is_spherical boolean,
    name character varying(30) NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    moon_age_in_millions_of_years integer,
    moon_number_of_species integer,
    moon_distance_from_earth numeric(3,1),
    moon_is_spherical boolean,
    name character varying(30) NOT NULL,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: more_info; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.more_info (
    more_info_id integer NOT NULL,
    name character varying(30) NOT NULL,
    color text,
    season text
);


ALTER TABLE public.more_info OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    planet_age_in_millions_of_years integer,
    planet_number_of_species integer,
    planet_distance_from_earth numeric(3,1),
    planet_is_spherical boolean,
    name character varying(30) NOT NULL,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    star_age_in_millions_of_years integer,
    star_number_of_species integer,
    star_distance_from_earth numeric(3,1),
    star_is_spherical boolean,
    name character varying(30) NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 40, 5, 12.1, true, 'Alpha');
INSERT INTO public.galaxy VALUES (2, 26, 7, 19.7, false, 'Beta');
INSERT INTO public.galaxy VALUES (3, 16, 107, 10.7, true, 'Gamma');
INSERT INTO public.galaxy VALUES (4, 30, 17, 20.7, true, 'Delta');
INSERT INTO public.galaxy VALUES (5, 5, 7, 30.0, true, 'Epsilon');
INSERT INTO public.galaxy VALUES (6, 55, 38, 9.0, true, 'Zeta');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 2, 0, 5.0, true, 'Pikachu', 5);
INSERT INTO public.moon VALUES (2, 3, 0, 10.0, true, 'Raichu', 5);
INSERT INTO public.moon VALUES (3, 4, 0, 20.0, true, 'Charmander', 4);
INSERT INTO public.moon VALUES (4, 5, 0, 30.0, true, 'Squirtle', 3);
INSERT INTO public.moon VALUES (5, 6, 0, 40.0, true, 'Bulbasaur', 2);
INSERT INTO public.moon VALUES (6, 7, 0, 50.0, true, 'Rattata', 1);
INSERT INTO public.moon VALUES (7, 8, 0, 60.0, true, 'Abra', 6);
INSERT INTO public.moon VALUES (8, 9, 0, 70.0, true, 'Kadabra', 7);
INSERT INTO public.moon VALUES (9, 10, 0, 80.0, true, 'Alakazaam', 8);
INSERT INTO public.moon VALUES (10, 12, 0, 25.0, true, 'Staryu', 9);
INSERT INTO public.moon VALUES (11, 13, 0, 26.0, true, 'Sagat', 9);
INSERT INTO public.moon VALUES (12, 17, 0, 27.0, true, 'Dhalsim', 10);
INSERT INTO public.moon VALUES (13, 19, 0, 28.0, true, 'Mai', 10);
INSERT INTO public.moon VALUES (14, 21, 0, 31.0, true, 'Balrog', 9);
INSERT INTO public.moon VALUES (15, 22, 0, 41.0, true, 'Ryu', 11);
INSERT INTO public.moon VALUES (16, 26, 0, 44.0, true, 'Akuma', 12);
INSERT INTO public.moon VALUES (17, 27, 0, 47.0, true, 'Ed', 12);
INSERT INTO public.moon VALUES (18, 29, 0, 49.0, true, 'Guile', 12);
INSERT INTO public.moon VALUES (19, 31, 0, 52.0, true, 'Lily', 6);
INSERT INTO public.moon VALUES (20, 38, 0, 62.0, false, 'Zangeif', 9);


--
-- Data for Name: more_info; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.more_info VALUES (1, 'Hexen', 'Black', 'Fall');
INSERT INTO public.more_info VALUES (2, 'DOOM', 'Red', 'Summer');
INSERT INTO public.more_info VALUES (3, 'Quake', 'Green', 'Spring');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 5, 2, 10.0, true, 'Mercury', 1);
INSERT INTO public.planet VALUES (2, 10, 2, 20.0, true, 'Venus', 6);
INSERT INTO public.planet VALUES (3, 20, 5, 30.0, true, 'Earth', 5);
INSERT INTO public.planet VALUES (4, 30, 0, 40.0, true, 'Mars', 5);
INSERT INTO public.planet VALUES (5, 40, 1, 50.0, true, 'Jupiter', 6);
INSERT INTO public.planet VALUES (6, 50, 2, 60.0, true, 'Neptune', 1);
INSERT INTO public.planet VALUES (7, 55, 2, 65.0, true, 'Saturn', 2);
INSERT INTO public.planet VALUES (8, 60, 1, 70.0, true, 'Uranus', 2);
INSERT INTO public.planet VALUES (9, 70, 4, 90.0, true, 'Pluto', 4);
INSERT INTO public.planet VALUES (10, 90, 1, 99.9, true, 'Planet X', 4);
INSERT INTO public.planet VALUES (11, 91, 3, 89.9, true, 'Kepler', 3);
INSERT INTO public.planet VALUES (12, 110, 1, 79.9, true, 'Ptolemy', 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 100, 38, 9.1, false, 'Athena', 1);
INSERT INTO public.star VALUES (2, 10, 3, 13.5, false, 'Osirus', 2);
INSERT INTO public.star VALUES (3, 39, 8, 18.7, true, 'Poseidon', 4);
INSERT INTO public.star VALUES (4, 101, 2, 98.7, true, 'Hades', 3);
INSERT INTO public.star VALUES (6, 19, 6, 89.1, false, 'Hercules', 5);
INSERT INTO public.star VALUES (5, 13, 7, 88.1, true, 'Zeus', 6);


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
-- Name: more_info more_info_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.more_info
    ADD CONSTRAINT more_info_name_key UNIQUE (name);


--
-- Name: more_info more_info_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.more_info
    ADD CONSTRAINT more_info_pkey PRIMARY KEY (more_info_id);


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
-- Name: star fk_galaxy_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_galaxy_id FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon fk_planet_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_planet_id FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_star_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_star_id FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

