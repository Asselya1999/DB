CREATE TABLE manufacturers(
    code SERIAL PRIMARY KEY,
    name varchar(255)
);

CREATE TABLE products(
    code SERIAL PRIMARY KEY,
    name varchar(255),
    price numeric,
    manufacturer int
);

SELECT name FROM products;

SELECT name, price FROM products;

SELECT name FROM products WHERE price<=200;

SELECT * FROM products WHERE price BETWEEN 60 AND 120;

SELECT name, price FROM products
WHERE price>=180
ORDER BY price DESC, name ASC;

SELECT avg(price), manufacturer FROM products
GROUP BY manufacturer;

SELECT manufacturer, avg(price) FROM products
GROUP BY manufacturer
HAVING avg(price)>=150;

SELECT name, price FROM products
ORDER BY price
LIMIT 1 OFFSET 0;

INSERT INTO products VALUES(DEFAULT,'Loudspeakers', 70,2)
returning *;

UPDATE products SET name='Laser Printer' WHERE code=8;

UPDATE products SET price=price*0.9;

UPDATE products SET price=price*0.9 WHERE price>=120;



