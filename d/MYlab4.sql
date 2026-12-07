CREATE TABLE Warehouses(
    code int primary key,
    location varchar(255),
    capacity int
);

CREATE TABLE Boxes(
    code char(4),
    contents varchar(255),
    value real,
    warehouse int references Warehouses(code)
);

INSERT INTO Warehouses(Code,Location,Capacity) VALUES(1,'Chicago',3);
 INSERT INTO Warehouses(Code,Location,Capacity) VALUES(2,'Chicago',4);
 INSERT INTO Warehouses(Code,Location,Capacity) VALUES(3,'New York',7);
 INSERT INTO Warehouses(Code,Location,Capacity) VALUES(4,'Los Angeles',2);
 INSERT INTO Warehouses(Code,Location,Capacity) VALUES(5,'San Francisco',8);

 INSERT INTO Boxes(Code,Contents,Value,Warehouse) VALUES('0MN7','Rocks',180,3);
 INSERT INTO Boxes(Code,Contents,Value,Warehouse) VALUES('4H8P','Rocks',250,1);
 INSERT INTO Boxes(Code,Contents,Value,Warehouse) VALUES('4RT3','Scissors',190,4);
 INSERT INTO Boxes(Code,Contents,Value,Warehouse) VALUES('7G3H','Rocks',200,1);
 INSERT INTO Boxes(Code,Contents,Value,Warehouse) VALUES('8JN6','Papers',75,1);
 INSERT INTO Boxes(Code,Contents,Value,Warehouse) VALUES('8Y6U','Papers',50,3);
 INSERT INTO Boxes(Code,Contents,Value,Warehouse) VALUES('9J6F','Papers',175,2);
 INSERT INTO Boxes(Code,Contents,Value,Warehouse) VALUES('LL08','Rocks',140,4);
 INSERT INTO Boxes(Code,Contents,Value,Warehouse) VALUES('P0H6','Scissors',125,1);
 INSERT INTO Boxes(Code,Contents,Value,Warehouse) VALUES('P2T6','Scissors',150,2);
 INSERT INTO Boxes(Code,Contents,Value,Warehouse) VALUES('TU55','Papers',90,5);

SELECT * FROM Warehouses;

SELECT * FROM Boxes;

SELECT * FROM Boxes
WHERE value>50 AND value<150;

SELECT distinct on(warehouse) * FROM Boxes;

select warehouse, count(contents) from Boxes group by warehouse;

SELECT warehouse, count(*) FROM Boxes WHERE contents='Papers' GROUP BY warehouse;

INSERT INTO Warehouses(Code,Location,Capacity) VALUES(6,'New York',3);

INSERT INTO Boxes(Code,Contents,Value,Warehouse) VALUES('H5RT','Papers',200,2);

UPDATE Boxes SET value=value*1.2 WHERE value=(
    SELECT value FROM Boxes
    ORDER BY value ASC
    LIMIT 1 OFFSET 2);

DELETE FROM Boxes WHERE value<150
RETURNING *;

-- DELETE FROM Boxes WHERE warehouse=(
--     SELECT code FROM Warehouses
--     WHERE location='New York')
-- RETURNING code, warehouse;

DELETE FROM Boxes WHERE warehouse IN(
    SELECT code FROM Warehouses
    WHERE location='New York')
RETURNING code, warehouse;
