-- PART 1: BUILD AND EXPLORE THE TABLE
 CREATE TABLE IF NOT EXISTS zoo_animal (
    animal_id INTEGER NOT NULL,
    name      TEXT NOT NULL,
    species   TEXT NOT NULL,
    age_years  TEXT NOT NULL,
    weight_kg REAL NOT NULL
 );

INSERT INTO zoo_animal VALUES

(1, 'Lion', 'Big Cat', 5, 190.0),

(2, 'Tiger', 'Big Cat', 3, 220.0),

(3, 'Elephant', 'Pachyderm', 12, 4500.0),

(4, 'Giraffe', 'Ungulate', 7, 800.0),

(5, 'Penguin', 'Bird', 2, 5.0),

(6, 'Panda', 'Bear', 6, 95.0),

(7, 'Cheetah', 'Big Cat', 4, 55.0),

(8, 'Rhino', 'Pachyderm', 9, 2300.0);

SELECT * FROM zoo_animal;

-- PART 2 : SELECT DISTINCT

--ALL SPECIES VALUES INCLUDING DUPLICATES
SELECT species FROM zoo_animal;

-- only unique species
SELECT DISTINCT species FROM zoo_animal;

-- count how may unique species
SELECT COUNT(DISTINCT species) AS unique_species FROM zoo_animal;

-- PART 3: COUNT

-- TOTAL NUMBER OF ANIMALS
SELECT COUNT(animal_id) AS total_animals FROM zoo_animal;

-- animals older than 5 years
SELECT COUNT(animal_id) AS older_than_5 FROM zoo_animal WHERE age_years > 5;

-- PART 4 : SUM AND AVG

-- TOTAL WEIGHT OF ALL ANIMALS 
SELECT SUM(weight_kg) AS total_weight_kg FROM zoo_animal;

-- average age of all animals
SELECT AVG(age_years) AS avg_age_years FROM zoo_animal;

-- PART 5: COMBINING AGGREGATE FUNCTIONS --

SELECT
    COUNT(animal_id)    AS total_id,
    COUNT(DISTINCT species)     AS unique_species,
    SUM(weight_kg)  AS total_weight_kg,
    AVG(age_years)  AS avg_age_years
FROM zoo_animal;