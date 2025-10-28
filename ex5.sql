CREATE DATABASE EXAMPLE5;
USE EXAMPLE5;

CREATE TABLE publisher (
    name VARCHAR(100) PRIMARY key,
    address VARCHAR(255),
    phone VARCHAR(20)
);

CREATE TABLE library_branch (
    branchid INT PRIMARY KEY,
    branchname VARCHAR(100),
    address VARCHAR(255)
);

CREATE TABLE borrower (
    cardno INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    phone VARCHAR(20)
);
CREATE TABLE books (
	bookid VARCHAR(20) PRIMARY KEY,
	title VARCHAR(100),
	publishername VARCHAR(100),
	FOREIGN KEY (publishername) REFERENCES publisher(name)
);
CREATE TABLE book_authors(
	bookid VARCHAR(20),
	authorname VARCHAR(100) ,
	PRIMARY KEY (bookid,authorname),
	FOREIGN KEY (bookid) REFERENCES books(bookid)
);
CREATE TABLE book_copies(
	bookid VARCHAR(20),
	branchid INT,
	no_of_copies int,
	PRIMARY KEY(bookid, branchid),
	FOREIGN KEY (bookid) REFERENCES books(bookid),
	FOREIGN KEY (branchid) REFERENCES library_branch(branchid)
	
);

CREATE TABLE book_loan(
	bookid VARCHAR(20),
	branchid INT,
	cardno INT,
	dateout DATE,
	duedate DATE,
	PRIMARY KEY (bookid, branchid, cardno),
	FOREIGN KEY (bookid) REFERENCES books(bookid),
	FOREIGN KEY (branchid) REFERENCES library_branch(branchid),
	FOREIGN KEY (cardno) REFERENCES borrower(cardno)
);

INSERT INTO publisher VALUES
('PHI', '20 Delhi Super Market', '01715-454678'),
('Tata', 'North Kolkata', '0156-2345445'),
('Galgotia', 'Mumbai', '0192-203490');

INSERT INTO books  VALUES
('100.001cn', 'Computer Network', 'PHI'),
('100.002dsc', 'Database System', 'Tata'),
('100.003ds', 'Digital System', 'PHI'),
('100.004db', 'DBMS', 'PHI'),
('100.005ora', 'Oracle 2000', 'Galgotia');

INSERT INTO borrower  VALUES
(10001, 'Saidur', 'CSE', '01714-400567'),
(10002, 'Rafiq', 'PHYSICS', '0194-300456'),
(10003, 'Masud', 'CSE', '0156-345678'),
(10004, 'Nobir', 'ICT', '01199-203456');

INSERT INTO book_authors  VALUES
('100.001cn', 'A S Tanenbaum'),
('100.002dsc', 'Silberschatz'),
('100.003ds', 'Ronald J Tocci'),
('100.004db', 'Ivan Bayross'),
('100.005ora', 'Ivan Bayross');

INSERT INTO library_branch  VALUES
(1001, 'CSE Seminar Library', 'Rajshahi'),
(1002, 'RU Central Library', 'Rajshahi'),
(1003, 'DU Central Library', 'Dhaka');

-- Assuming the Book_Copies table exists with columns: BookId, BranchId, No_Of_Copies

INSERT INTO book_copies VALUES
('100.001cn', 1001, 2),
('100.001cn', 1002, 5),
('100.002dsc', 1001, 3),
('100.002dsc', 1002, 4),
('100.003ds', 1001, 3),
('100.003ds', 1003, 5),
('100.004db', 1001, 2),
('100.004db', 1002, 5),
('100.005ora', 1001, 2),
('100.005ora', 1002, 7);


-- Insert records into book_loan table with proper date formatting
INSERT INTO book_loan  VALUES
('100.001cn', 1001, 10001, STR_TO_DATE('15-Jan-15', '%d-%b-%y'), STR_TO_DATE('15-Feb-15', '%d-%b-%y')),
('100.001cn', 1002, 10002, STR_TO_DATE('25-Jan-15', '%d-%b-%y'), STR_TO_DATE('25-Feb-15', '%d-%b-%y')),
('100.002dsc', 1001, 10003, STR_TO_DATE('20-Feb-15', '%d-%b-%y'), STR_TO_DATE('20-Mar-15', '%d-%b-%y')),
('100.002dsc', 1002, 10004, STR_TO_DATE('15-Mar-15', '%d-%b-%y'), STR_TO_DATE('15-Apr-15', '%d-%b-%y')),
('100.003ds', 1001, 10001, STR_TO_DATE('07-Jun-15', '%d-%b-%y'), STR_TO_DATE('07-Jul-15', '%d-%b-%y')),
('100.003ds', 1003, 10002, STR_TO_DATE('15-Oct-15', '%d-%b-%y'), STR_TO_DATE('15-Nov-15', '%d-%b-%y')),
('100.004db', 1001, 10003, STR_TO_DATE('25-Oct-15', '%d-%b-%y'), STR_TO_DATE('25-Nov-15', '%d-%b-%y')),
('100.004db', 1002, 10004, STR_TO_DATE('15-Nov-15', '%d-%b-%y'), STR_TO_DATE('15-Dec-15', '%d-%b-%y')),
('100.005ora', 1001, 10003, STR_TO_DATE('22-Dec-15', '%d-%b-%y'), STR_TO_DATE('22-Jan-16', '%d-%b-%y')),
('100.005ora', 1002, 10001, STR_TO_DATE('25-Dec-15', '%d-%b-%y'), STR_TO_DATE('25-Jan-16', '%d-%b-%y'));


-- 1.	How many copies of the book titled DBMS are owned 
-- by the library branch whose name is “CSE Seminar library”?
SELECT bc.no_of_copies from book_copies bc
JOIN books b ON b.bookid = bc.bookid
JOIN library_branch lb ON lb.branchid = bc.branchid
WHERE b.title = 'DBMS' AND lb.branchname = 'CSE Seminar Library';

-- 2.	How many copies of the book titled DBMS are owned by each library branch?
SELECT lb.branchname, bc.no_of_copies FROM library_branch lb 
JOIN book_copies bc ON bc.branchid = lb.branchid
JOIN books b ON b.bookid = bc.bookid
WHERE b.title = "DBMS";

-- 3.	Retrieve the names of all borrowers who do not have any books checked out?
SELECT br.`name`, br.address, br.phone, COUNT(bl.bookid) AS total  FROM borrower br
JOIN book_loan bl ON bl.cardno = br.cardno
GROUP BY br.cardno
HAVING COUNT(bl.bookid) = 0;
-- 4.	For each book that is loaned out from the “CSE seminar library” branch and
-- whose DueDate is today, retrieve the book title, the borrower’s name, and the borrower’s address. 
SELECT br.`name`, br.address,b.title FROM borrower br
JOIN book_loan bl ON bl.cardno = br.cardno
JOIN library_branch lb on lb.branchid = bl.branchid
JOIN books b ON b.bookid = bl.bookid
WHERE lb.branchname = 'CSE Seminar Library' AND bl.duedate = CURDATE();

-- 5.	For each library branch, retrieve the branch name 
-- and the total number of books loaned out from that branch.
SELECT lb.branchname, COUNT(bl.bookid) AS total FROM book_loan bl
JOIN library_branch lb ON lb.branchid = bl.branchid
GROUP BY lb.branchname;

-- 6.	Retrieve the names, addresses, and number of books checked 
-- out for all borrowers who have more than two books checked out.  
SELECT br.`name`, br.address, br.phone, COUNT(bl.bookid) AS total  FROM borrower br
JOIN book_loan bl ON bl.cardno = br.cardno
GROUP BY br.cardno
HAVING COUNT(bl.bookid)>2;

-- 7.	For each book authored by “Ivan BayRoss”, 
-- retrieve the title and the no. of copies owned by the library branch whose name is “RU central library”.
SELECT b.title, bc.no_of_copies FROM library_branch lb 
JOIN book_copies bc ON bc.branchid = lb.branchid
JOIN books b ON b.bookid = bc.bookid
JOIN book_authors ba ON ba.bookid = b.bookid
WHERE ba.authorname = 'Ivan Bayross' AND lb.branchname = 'RU Central Library';