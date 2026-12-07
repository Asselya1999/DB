CREATE TABLE movies(
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL UNIQUE,
    rating INT,
    genre VARCHAR(50) NOT NULL
);

CREATE TABLE theaters(
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    size INT NOT NULL,
    city VARCHAR(50) NOT NULL
);

INSERT INTO movies(title,rating,genre) VALUES ('Citizen Kane',5,'Drama'),
                                              ('Singing in the Rain',7,'Comedy'),
                                              ('The Wizard of Oz', 7, 'Fantasy'),
                                              ('The Quiet Man', null,'Comedy'),
                                              ('North by Northwest', null,'Thriller'),
                                              ('The last Tango in Paris',9,'Drama')
                                              ;

INSERT INTO theaters(name,size,city) VALUES('Kinopark ESENTAI', 15, 'ALMATY'),
                                            ('STAR CINEMA MEGA',7,'ALMATY'),
                                            ('KINOPARK 8',9,'SHYMKENT'),
                                            ('STAR CINEMA 15',11,'ASTANA');

--2
SELECT DISTINCT ON(genre) * FROM movies;
--3
SELECT * FROM movies
ORDER BY rating DESC NULLS LAST
LIMIT 3 OFFSET 0;
--4
SELECT * FROM theaters
ORDER BY size DESC NULLS LAST
LIMIT 1 OFFSET 2;
--5
SELECT * FROM movies WHERE rating is null;
--6
SELECT * FROM theaters
WHERE (city='ALMATY' OR city='SHYMKENT') AND size>7;
--7


