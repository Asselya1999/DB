CREATE TABLE customers(
    customer_id int primary key,
    cust_name varchar(255),
    city varchar(255),
    grade int,
    salesman_id int
);
insert into customers values(3002, 'Nick Rimando', 'New York', 100, 5001),
                            (3005, 'Graham Zusi', 'California', 200, 5002);
insert into customers(customer_id, cust_name, city, salesman_id)
values (3001, 'Brad Guzan', 'London', 5005);

insert into customers values(3004, 'Fabian Johns', 'Paris', 300, 5006),
                            (3007, 'Brad Davis', 'New York', 200, 5001),
                            (3009, 'Geoff Camero', 'Berlin', 100, 5003),
                            (3008, 'Julian Green', 'London', 300, 5002);

SELECT * FROM customers WHERE grade>100;

SELECT * FROM customers WHERE city='New York' AND grade>100;

SELECT * FROM customers WHERE city='New York' OR grade>100;

SELECT * FROM customers WHERE city='Paris' OR city='Rome';

SELECT * FROM customers WHERE cust_name LIKE'B%';

CREATE TABLE orders(
    order_id SERIAL PRIMARY KEY,
    customer_id int,
    description text,
    purch_amt int
);

insert into orders values(7, 3007, 'ok', 45);
insert into orders values(6, 3002, 'norm', 51);

SELECT * FROM orders WHERE customer_id IN (
    SELECT customer_id
    FROM customers
    WHERE city='New York');

SELECT * FROM customers WHERE customer_id IN (
    SELECT customer_id FROM orders
    WHERE purch_amt>10
    );

SELECT sum(purch_amt) FROM orders;

SELECT avg(purch_amt) FROM orders;

SELECT * FROM customers WHERE EXISTS(SELECT cust_name FROM customers);
select * from customers where cust_name NOTNULL;

SELECT max(purch_amt) FROM orders;