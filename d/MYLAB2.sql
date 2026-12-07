CREATE TABLE countriess(
    country_id SERIAL PRIMARY KEY,
    coutry_name varchar(50),
    region_id int,
    population int
);

INSERT INTO countriess VALUES(DEFAULT,'KZ',02,100)
RETURNING *;

INSERT INTO countriess(country_id, coutry_name)
VALUES(DEFAULT,'S.KOREA')
RETURNING *;


INSERT INTO countriess(region_id)
VALUES(NULL);

SELECT * FROM countriess;

INSERT INTO countriess VALUES(DEFAULT, 'RUSSIA', 3, 500),
                              (DEFAULT, 'SWITZERLAND', 4, 600),
                              (DEFAULT, 'JAPAN', 5, 600)
                              RETURNING *;


-- UPDATE countriess SET coutry_name =DEFAULT
-- WHERE coutry_name='LOVE'
-- RETURNING *;
--
ALTER TABLE countriess
ALTER COLUMN coutry_name SET DEFAULT 'KAZAKHSTAN';

INSERT INTO countriess (coutry_name) VALUES (DEFAULT)
RETURNING *;

INSERT INTO countriess DEFAULT VALUES
RETURNING *;

CREATE TABLE country_new(LIKE countriess);

INSERT INTO country_new
SELECT * FROM countriess;

SELECT * FROM country_new;

UPDATE country_new SET region_id =1
WHERE region_id IS NULL
RETURNING *;

UPDATE country_new SET population=population*1.1
RETURNING coutry_name, population as new_population;

DELETE FROM countriess
WHERE population<100000
RETURNING *;

DELETE FROM country_new
USING countriess
WHERE country_new.country_id=countriess.country_id
RETURNING *;

DELETE FROM countriess
RETURNING *; 