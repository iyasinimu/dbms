CREATE DATABASE EXAMPLE4;
USE EXAMPLE4;

CREATE TABLE employee (
    employee_name VARCHAR(100) PRIMARY KEY,
    street VARCHAR(30),
    city VARCHAR(30)
);
INSERT INTO employee  VALUES
('Arif', '51 upashahar', 'Rajshahi'),
('Sumon', '52 east', 'Moynamati'),
('Sagor', 'Neemgachhi', 'Sirajgong'),
('Abdul', 'Binodpur', 'Rajshahi'),
('Himesh', 'Nazrul avenue', 'Dhaka'),
('Amirul', 'Chawk bazar', 'Sylhet'),
('Sajib', '99 north', 'Chittagong');

CREATE TABLE company(
	company_name VARCHAR(30) PRIMARY KEY ,
	city VARCHAR(30)
	
);
INSERT INTO company VALUES 
('Agrani','Rajshahi'),
('Sonali','Sylhet'),
('Janata','Dhaka');

CREATE TABLE works (
 employee_name VARCHAR(30),
 company_name VARCHAR(30),
 salary INT,
 FOREIGN KEY (employee_name) REFERENCES employee(employee_name),
 FOREIGN KEY (company_name) REFERENCES company(company_name)
);

INSERT INTO works  VALUES
('Sumon', 'Agrani', 12000),
('Abdul', 'Sonali', 13000),
('Himesh', 'Agrani', 6000),
('Amirul', 'Sonali', 20000),
('Sagor', 'Sonali', 8000),
('Arif', 'Janata', 13000),
('Sajib', 'Janata', 9000);

CREATE TABLE manages (
 employee_name VARCHAR(30),
 manager_name VARCHAR(30),
 FOREIGN KEY (employee_name) REFERENCES employee(employee_name)
);

INSERT INTO manages VALUES
('Amirul', 'Amirul'),
('Abdul', 'Amirul'),
('Sagor', 'Amirul'),
('Sumon', 'Sumon'),
('Himesh', 'Sumon'),
('Arif', 'Arif'),
('Sajib', 'Arif');

-- queries

SELECT e.employee_name, e.street, e.city FROM employee e
JOIN works w ON w.employee_name = e.employee_name
WHERE w.company_name = 'Agrani';

SELECT e.employee_name, e.street, e.city FROM employee e
JOIN works w ON w.employee_name = e.employee_name
WHERE w.company_name = 'Sonali' AND salary>(120000/12);

SELECT e.employee_name FROM employee e
JOIN works w ON w.employee_name = e.employee_name
JOIN company c ON c.company_name = w.company_name
WHERE e.city = c.city;

SELECT e.employee_name FROM manages m
JOIN employee e on m.employee_name = e.employee_name
JOIN employee mng ON m.manager_name = mng.employee_name
WHERE mng.street = e.street AND mng.city = e.city;

SELECT e.employee_name
FROM manages m
JOIN employee e ON m.employee_name = e.employee_name
JOIN employee mng ON m.manager_name = mng.employee_name
WHERE e.street = mng.street AND e.city = mng.city;

SELECT  w.employee_name FROM works w
WHERE w.company_name != 'Sonali';

SELECT  w.employee_name FROM works w
WHERE w.salary > (
 SELECT max(salary) FROM works 
	WHERE company_name = 'Janata'
) ;
-- i)	Find all employees who earn more than the average salary of all employees of their companies.
SELECT  w.employee_name FROM works w
WHERE w.salary > (
 SELECT avg(ws.salary) FROM works ws
	WHERE ws.company_name = w.company_name
) ;

-- j)	Find the company that has the most employees.
SELECT w.company_name FROM works w
GROUP BY w.company_name
ORDER BY count(w.employee_name) DESC 
LIMIT 1;
-- k)	Find the company that has the smallest payroll.
SELECT w.company_name FROM works w 
WHERE w.salary = (
SELECT MIN(salary) FROM works );

-- l)	Find those companies whose employees earn a higher salary, 
-- on average, than the average salary at “Agrani” Bank.
SELECT w.company_name FROM works w 
GROUP BY w.company_name
having AVG(w.salary)>(
SELECT AVG(w1.salary) FROM works w1
WHERE w1.company_name='Agrani'
);

-- m)	Modify the database so that “Arif” now lives in Natore.
UPDATE employee e
SET e.city = 'Natore'
WHERE e.employee_name = 'Arif';
SELECT * FROM employee;

-- n)	Give all employees of “Agrani” Bank 1 10 percent raise.
UPDATE works w 
SET w.salary = w.salary + w.salary*0.1
WHERE w.company_name = 'Agrani';
SELECT * FROM works;

-- o)	Give all managers of “Agrani” Bank a 10 percent salary raise.
UPDATE works w
SET w.salary = w.salary + w.salary*0.1
WHERE w.employee_name IN(
	SELECT DISTINCT manager_name FROM manages)
	AND company_name = 'Agrani';
	
-- p)	Give all managers a 10 percent salary raise unless salary becomes greater than 19,000; 
-- in such cases, give only a 3 percent salary raise.
UPDATE works w
SET w.salary = 
	case
		when w.salary*1.1>19000 then  salary*1.03
		ELSE salary*1.1
	end
	WHERE w.employee_name IN(
		SELECT DISTINCT manager_name FROM manages);
		
		
-- q)	Delete all tuples in the works relation for employees of “Janata” Bank.
DELETE FROM works 
WHERE works.company_name = 'Janata';

-- r)	Define a view consisting of manager-name and average salary of all employees who work for that manager.
-- Now try to modify that view.
 CREATE VIEW man_avg AS 
 SELECT m.manager_name, AVG(w.salary) AS avg_salary FROM works w 
 JOIN manages m ON m.employee_name = w.employee_name
 GROUP BY m.manager_name;
 
 SELECT * FROM man_avg;
 
 
