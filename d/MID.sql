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
SELECT id AS ModieID, format('The genre of %s is %s', title, genre) AS MovieInfo FROM movies;

--8
CREATE TABLE movietheaters(
    theater_id SERIAL REFERENCES theaters(id),
    movie_id SERIAL REFERENCES movies(id),
    rating int,
    PRIMARY KEY (theater_id,movie_id)
);
--9

SELECT * FROM theaters WHERE id NOT IN(SELECT theater_id FROM movietheaters);
--10
SELECT rating,
       CASE WHEN rating BETWEEN 0 AND 3 THEN 'LOW RATING'
            WHEN rating BETWEEN 4 AND 7 THEN 'MEDIUM RATING'
            WHEN rating BETWEEN 8 AND 10 THEN 'HIGH RATING'
            ELSE 'NO RATING'
       END
    FROM movies;
--11
UPDATE movies SET rating=1 WHERE rating is null
returning *;
--12
DELETE FROM movies WHERE id NOT IN(SELECT movie_id FROM movietheaters)
returning *;
--13
SELECT * FROM movies WHERE title LIKE 'T_E%N';
--14
SELECT genre, avg(rating) FROM movies GROUP BY genre;
--15
SELECT name FROM theaters WHERE id IN (SELECT theater_id FROM movietheaters)
GROUP BY id HAVING count(*)>1;