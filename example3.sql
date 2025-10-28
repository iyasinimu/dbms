CREATE DATABASE EXAMPLE3;
USE EXAMPLE3;

CREATE TABLE person(
	nid INT PRIMARY KEY,
	NAME VARCHAR(20),
	address VARCHAR(20)
);

INSERT INTO person VALUES
(123451, 'Arif', 'Rajshahi'),
(123452, 'Sumon', 'Moynamati'),
(123453, 'Sagor', 'Sirajgang'),
(123454, 'Abdul', 'Rajshahi'),
(123455, 'Himesh', 'Dhaka'),
(123456, 'Amirul', 'Sylhet'),
(123457, 'Sajib', 'Chittagang');

SELECT * FROM person;

CREATE TABLE car(
	license VARCHAR(10) PRIMARY KEY,
	YEAR SMALLINT,
	model VARCHAR(20)
);

INSERT INTO car VALUES
('12-3000', 2012, 'Axio'),
('11-3000', 2008, 'Corolla'),
('12-4000', 2013, 'Axio'),
('12-5000', 2013, 'Premio'),
('11-5000', 2010, 'Nano'),
('11-6000', 2011, 'Alto'),
('12-6000', 2015, 'Nano Twist');

CREATE TABLE accident (
	date DATE,
	driver VARCHAR(50),
   d_amount INT,
   PRIMARY KEY (date, driver)
);


INSERT INTO accident (date, driver, d_amount) VALUES
('2013-01-12', 'Arif', 10000),
('2015-09-25', 'Komol', 12000),
('2014-06-20', 'Bahadur', 11000),
('2011-12-20', 'Abdul', 8000),
('2015-09-19', 'Akter', 7000),
('2013-05-15', 'Arif', 20000),
('2014-08-20', 'Arif', 15000);
CREATE TABLE owns (
nid INT ,
license VARCHAR(10),
FOREIGN KEY (nid) REFERENCEs person(nid), 
 FOREIGN KEY (license)  REFERENCEs  car(license) 
);
INSERT INTO owns VALUES
(123451, '11-3000'),
(123452, '12-4000'),
(123453, '12-5000'),
(123454, '11-5000'),
(123455, '11-6000'),
(123456, '12-6000'),
(123457, '12-3000');
DROP TABLE log;
CREATE TABLE log (
 license VARCHAR(10),
 date DATE,
 driver VARCHAR(50),
 FOREIGN KEY (license) REFERENCES car(license),
 FOREIGN KEY (date, driver) REFERENCES accident(date, driver)
);
INSERT INTO log VALUES
('11-3000', '2013-01-12', 'Arif'),
('12-4000', '2015-09-25', 'Komol'),
('11-6000', '2014-06-20', 'Bahadur'),
('11-5000', '2011-12-20', 'Abdul'),
('12-6000', '2015-09-19', 'Akter'),
('11-3000', '2013-05-15', 'Arif'),
('11-3000', '2014-08-20', 'Arif');

SELECT * FROM log;

--  queries 
SELECT NAME FROM person p 
WHERE p.address = 'Rajshahi';

SELECT model FROM car 
WHERE YEAR = 2013;

SELECT driver FROM accident ac
WHERE ac.d_amount  BETWEEN 10000 AND 15000;

SELECT owns.nid FROM owns 
JOIN car ON car.license = owns.license 
WHERE car.model = 'Axio';

SELECT NAME, address FROM person p
JOIN owns o ON o.nid = p.nid
JOIN car c ON c.license = o.license 
WHERE c.model = 'Alto';

SELECT driver from log
WHERE DATE = '2011-12-20';

SELECT NAME from person p 
JOIN owns o ON  p.nid =o.nid
WHERE o.license = '12-4000';

 SELECT DISTINCT NAME from person p 
JOIN owns o ON  p.nid =o.nid
JOIN log l ON l.license = o.license
WHERE l.driver = 'Arif';


SELECT model FROM car c
JOIN log l ON l.license = c.license
WHERE l.date = '2015-09-19';
UPDATE
SELECT COUNT(driver) AS involvement FROM accident a
WHERE a.driver = 'Arif';

UPDATE person p 
set p.address = 'Nato'
WHERE p.`NAME` = 'Arif';


