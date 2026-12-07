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

SELECT title FROM movies WHERE genre IN(
    SELECT DISTINCT ON(genre) * FROM movies);

SELECT DISTINCT ON(genre) * FROM movies;

SELECT * FROM movies
ORDER BY rating DESC NULLS LAST
LIMIT 3 OFFSET 0;

SELECT * FROM theaters
ORDER BY size DESC NULLS LAST
LIMIT 1 OFFSET 2;

SELECT * FROM movies
ORDER BY rating ISNULL;

SELECT * FROM theaters
WHERE(city='Almaty' OR city='Shymkent') AND size>7;
