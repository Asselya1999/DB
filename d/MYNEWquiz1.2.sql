CREATE TABLE manufacturers(
    code INT PRIMARY KEY,
    name varchar(255)
);

DROP TABLE manufacturers;
DROP TABLE products;

CREATE TABLE products(
    code INT PRIMARY KEY,
    name varchar(255),
    price numeric,
    manufacturer int
);
INSERT INTO products(code,name,price,manufacturer) VALUES
    (1,'Hard drive',240,5),
    (2,'Memory',120,6),
    (3,'ZIP drive',150,4),
    (4,'Floppy disk',5,6),
    (5,'Monitor',240,1),
    (6,'DVD drive',180,2),
    (7,'CD drive',90,2),
    (8,'Printer',270,3),
    (9,'Toner cartridge',66,3),
    (10,'DVD burner',180,2);

INSERT INTO manufacturers(code,name) VALUES
    (1,'Sony'),
    (2,'Creative Labs'),
    (3,'Hewlett-Packard'),
    (4,'Iomega'),
    (5,'Fujitsu'),
    (6,'Winchester');

SELECT DISTINCT ON(manufacturer) name as "Product name" FROM products;

SELECT code, manufacturer FROM products
ORDER BY code, manufacturer LIMIT 3 OFFSET 2;

SELECT name, price FROM products
WHERE price>=200;

SELECT * FROM products
WHERE manufacturer=(
    SELECT code FROM manufacturers
    WHERE name='Fujitsu'
    );

SELECT name, price FROM products
WHERE price<=110
ORDER BY price ASC, manufacturer DESC;

SELECT manufacturer, count(manufacturer) FROM products
GROUP BY manufacturer
ORDER BY manufacturer ASC;

DELETE FROM products
WHERE manufacturer=(
    SELECT manufacturer FROM products
    GROUP BY manufacturer
    HAVING count(manufacturer)<1)
RETURNING *;

UPDATE products SET price=price+10
WHERE price=(
    SELECT price FROM products
    ORDER BY price DESC
    LIMIT 1 OFFSET 2)
RETURNING name,price;

ALTER TABLE products
ALTER COLUMN price SET DEFAULT 0;

INSERT INTO products VALUES(11, 'Loudspeakers', DEFAULT, 2)
RETURNING *;

UPDATE products SET price=price*0.8 WHERE manufacturer=(
    SELECT code FROM manufacturers
    WHERE name='Fujitsu');

UPDATE products SET price=price*0.9 WHERE price BETWEEN 50 AND 200
RETURNING *;

