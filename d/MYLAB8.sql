CREATE TABLE salesmen(
	salesman_id INTEGER PRIMARY KEY,
	name VARCHAR(255),
	city VARCHAR(255),
	commission NUMERIC
);

CREATE TABLE customers(
	customer_id INTEGER PRIMARY KEY,
	cust_name VARCHAR(255),
	city VARCHAR(255),
	grade INTEGER,
	salesman_id INTEGER REFERENCES salesmen(salesman_id)
);

CREATE TABLE orders(
	ord_no INTEGER PRIMARY KEY,
	purch_amt NUMERIC,
	ord_date DATE,
	customer_id INTEGER REFERENCES customers(customer_id),
	salesman_id INTEGER REFERENCES salesmen(salesman_id)
);

--inserts

INSERT INTO salesmen (salesman_id, name, city, commission)
VALUES	(5001, 'James Hoog', 'New York', 0.15),
	    (5002, 'Neil Knite', 'Paris', 0.13),
	    (5005, 'Pit Alex', 'London', 0.11),
	    (5006, 'Mc Lyon', 'Paris', 0.14),
	    (5003, 'Lauson Hen', DEFAULT , 0.12),
	    (5007, 'Paul Adam', 'Rome', 0.13);

INSERT INTO customers (customer_id, cust_name, city, grade, salesman_id)
VALUES  (3002, 'Nick Rimando', 'New York', 100, 5001),
	    (3005, 'Graham Zusi', 'California', 200, 5002),
	    (3001, 'Brad Guzan', 'London', DEFAULT , 5005),
	    (3004, 'Fabian Johns', 'Paris', 300, 5006),
	    (3007, 'Brad Davis', 'New York', 200, 5001),
	    (3009, 'Geoff Camero', 'Berlin', 100, 5003),
	    (3008, 'Julian Green', 'London', 300, 5002);

INSERT INTO orders (ord_no, purch_amt, ord_date, customer_id, salesman_id)
VALUES  (70001, 150.5, TO_DATE('2012-10-05', 'YYYY/MM/DD'), 3005, 5002),
		(70009, 270.65, TO_DATE('2012-09-10', 'YYYY/MM/DD'), 3001, 5005),
		(70002, 65.26, TO_DATE('2012-10-05', 'YYYY/MM/DD'), 3002, 5001),
		(70004, 110.5, TO_DATE('2012-08-17', 'YYYY/MM/DD'), 3009, 5003),
		(70007, 948.5, TO_DATE('2012-09-10', 'YYYY/MM/DD'), 3005, 5002),
		(70005, 2400.6, TO_DATE('2012-07-27', 'YYYY/MM/DD'), 3007, 5001),
		(70008, 5760, TO_DATE('2012-09-10', 'YYYY/MM/DD'), 3002, 5001);
--1.3
CREATE ROLE junior_dev LOGIN;
GRANT LOGIN, PASSWORD ON salesmen, customers, orders TO junior_dev;
--1.4
CREATE VIEW avg_total AS
    SELECT name, avg(purch_amt), sum(purch_amt) FROM salesmen as s
        JOIN orders as o ON(s.salesman_id=o.salesman_id)
            GROUP BY s.name;

--1.5
CREATE VIEW n_orders AS
    SELECT count(ord_no), city FROM orders as o
        JOIN customers as c ON(c.customer_id=o.customer_id)
            GROUP BY city;

SELECT * FROM n_orders;

GRANT ALL PRIVILEGES ON n_orders TO junior_dev;
--1.6
CREATE VIEW customers_l_g AS
    SELECT * FROM customers
        ORDER BY grade LIMIT 2;

SELECT * FROM customers_l_g;

GRANT SELECT ON customers_l_g TO junior_dev;

--1.7
CREATE VIEW n_s_g AS
    SELECT grade, count(salesman_id) FROM customers
        GROUP BY grade;
SELECT * FROM n_s_g;

--1.8
create view show_sals as
	select name from salesmen as s
		join orders as o on(s.salesman_id=o.salesman_id)
			group by s.salesman_id
				having count(o.salesman_id)>1;

SELECT * FROM show_sals;

--1.9
CREATE ROLE intern;
REASSIGN OWNED BY junior_dev TO intern;