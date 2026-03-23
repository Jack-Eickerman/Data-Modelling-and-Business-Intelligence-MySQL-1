#1 - CREATE database to create the database

DROP DATABASE IF EXISTS cinema;
CREATE DATABASE IF NOT EXISTS cinema;
USE cinema;

#2 - CREATE table to create the table

DROP TABLE IF EXISTS movies;
CREATE TABLE IF NOT EXISTS movies (
	title VARCHAR(25),
    director VARCHAR(10),
    studio VARCHAR(10),
    box_office INT,
    release_date DATE
    );

#3 - INSERT INTO to populate the table with the information below
    
INSERT INTO movies (title, director, studio, box_office, release_date)
VALUES ("Star Wars", "Lucas", "Fox", 776, str_to_date("25051977", '%d%m%Y'));
INSERT INTO movies (title, director, studio, box_office, release_date)
VALUES ("Raiders of the Lost Ark", "Spielberg", "Paramount", 390, str_to_date("12061981", '%d%m%Y')); 
INSERT INTO movies (title, director, studio, box_office, release_date)
VALUES ("The Dark Knight", "Nolan", "WB", 1006, str_to_date("14072008", '%d%m%Y')); 
INSERT INTO movies (title, director, studio, box_office, release_date)
VALUES ("The Princess Bride", "Reiner", "Fox", 31, str_to_date("25091987", '%d%m%Y')); 
INSERT INTO movies (title, director, studio, box_office, release_date)
VALUES ("Point Break", "Bigelow", "WB", 104, str_to_date("12071991", '%d%m%Y')); 
INSERT INTO movies (title, director, studio, box_office, release_date)
VALUES ("The Godfather", "Coppola", "Paramount", 270, str_to_date("24031972", '%d%m%Y')); 

#4 -  ALTER the values in the release_date column to show just the year only

UPDATE movies SET release_date = YEAR(release_date);

#5 - DELETE the record for “The Godfather”

DELETE FROM movies WHERE title = "The Godfather"

