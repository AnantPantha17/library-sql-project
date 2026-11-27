-- =====================================================
-- LIBRARY DATABASE - 30 SQL QUERIES (MySQL 8)
-- =====================================================

-- Creating DATABASE

Create Database Library;
Use Library;

Create Table Members (
MemberId Int Primary Key,
Membername Varchar(100) Not Null,
Gender Varchar(10),
City Varchar(50),
Joindate date
);

Create Table Authors (
AuthorId Int Primary Key,
AuthorName Varchar(100),
Country Varchar(50)
);

Create Table Books(
BookID Int Primary Key,
Bookname Varchar(50),
AuthorId Int,
Category Varchar(50),
Price Decimal(10,2),
AvailableCopies Int,
Constraint fk_author foreign key (AuthorId) References Authors(AuthorId)
);

Create Table Borrows (
BorrowId Int Primary Key,
MemberId Int,
BookID Int,
BorrowDate Date,
ReturnDate Date,
Constraint fk_member foreign key (MemberId) references Members(MemberId),
Constraint fk_book foreign key (BookId) references Books(BookId)
);

INSERT INTO Members VALUES
(1,'Robert Smith','Male','London','2025-07-17'),
(2,'Samuel Clark','Male','London','2025-08-27'),
(3,'Andrew Cooper','Male','Manchester','2025-03-15'),
(4,'Sheila Johnson','Female','Birmingham','2025-04-20'),
(5,'Ryan Taylor','Male','Liverpool','2025-05-05');

INSERT INTO Authors VALUES
(101,'John Green','United States'),
(102,'J.K. Rowling','United Kingdom'),
(103,'Dan Brown','United States'),
(104,'James Clear','United States'),
(105,'Paulo Coelho','Brazil');

INSERT INTO Books VALUES
(201,'The Fault in Our Stars',101,'Novel',350,5),
(202,'Harry Potter',102,'Fantasy',650,8),
(203,'The Da Vinci Code',103,'Thriller',550,4),
(204,'Atomic Habits',104,'Self Help',400,6),
(205,'The Alchemist',105,'Fiction',300,10);

INSERT INTO Borrows VALUES
(1,1,202,'2026-01-10','2026-01-20'),
(2,2,205,'2026-01-12','2026-01-18'),
(3,3,203,'2026-02-05','2026-02-15'),
(4,1,204,'2026-03-01',NULL),
(5,4,201,'2026-03-05','2026-03-18'),
(6,5,202,'2026-03-20',NULL),
(7,2,204,'2026-04-01',NULL);

select * from Members;
select * from Books;
select * from Authors;
select * from borrows;


-- =====================================================
-- LIBRARY DATABASE - QUESTIONS AND CORRECTED ANSWERS (MySQL)
-- =====================================================
-- Note: Q5 (update) and Q6 (delete) change the data, so run in order.

USE Library;

-- Q1 - Write an SQL query to retrieve all the information from the
-- Books, Borrows, Members, Authors tables.

SELECT *
FROM Borrows
JOIN Members ON Borrows.MemberId = Members.MemberId
JOIN Books   ON Borrows.BookID   = Books.BookID
JOIN Authors ON Books.AuthorId   = Authors.AuthorId;

-- Q2 - Write an SQL query to retrieve only the Title and Price columns from the Books table.
SELECT Bookname AS Title, Price
FROM Books;

-- Q3 - Write an SQL query to retrieve all the records
-- from the Books table where the Price is greater than 400.

SELECT *
FROM Books
WHERE Price > 400;

-- Q4 - Write an SQL query to retrieve all records from the Books table
-- and display them in descending order based on the Price column.

SELECT *
FROM Books
ORDER BY Price DESC;

-- Q5 - Write an SQL query to update the Price of the book
-- with BookID = 201 to 550 in the Books table.

UPDATE Books
SET Price = 550
WHERE BookID = 201;

-- Q6 - Write an SQL query to delete
-- the record with BorrowID = 2 from the Borrows table.

DELETE FROM Borrows
WHERE BorrowId = 2;

-- Q7 - Write an SQL query to count the total number of records
-- in the Books table and display the result with the alias TotalBooks.

SELECT COUNT(*) AS TotalBooks
FROM Books;

-- Q8 - Write an SQL query to calculate the average price of all books
-- in the Books table and display the result with the alias AveragePrice.

SELECT ROUND(AVG(Price), 2) AS AveragePrice
FROM Books;

-- Q9 - Write an SQL query to find the maximum price value from the Books table.

SELECT MAX(Price) AS MaxPrice
FROM Books;

-- Q10 - Write an SQL query to find the minimum price value from the Books table.

SELECT MIN(Price) AS MinPrice
FROM Books;

-- Q11 - Write an SQL query to calculate the total stock quantity of all books from the Books table.

SELECT SUM(AvailableCopies) AS TotalStock
FROM Books;

-- Q12 - Write an SQL query to count the number of books in each category
-- from the Books table and display the result with the column name TotalBooks.

SELECT Category, COUNT(*) AS TotalBooks
FROM Books
GROUP BY Category;

-- Q13 - Write an SQL query to find the average price of books in each category from the Books table
-- and display only those categories whose average price is greater than 350.
-- Rename the average price column as AvgPrice.

SELECT Category, AVG(Price) AS AvgPrice
FROM Books
GROUP BY Category
HAVING AVG(Price) > 350;

-- Q14 - Write an SQL query to retrieve the book title and author name
-- by joining the Books and Authors tables using the matching AuthorID values.

SELECT Books.Bookname AS Title, Authors.AuthorName
FROM Books
JOIN Authors ON Books.AuthorId = Authors.AuthorId;

-- Q15 - Write an SQL query to retrieve the member name and book ID by performing
-- a LEFT JOIN between the Members and Borrows tables using the matching MemberID values.

SELECT Members.Membername, Borrows.BookID
FROM Members
LEFT JOIN Borrows ON Members.MemberId = Borrows.MemberId;

-- Q16 - Write an SQL query to retrieve the member name and book ID by performing a RIGHT JOIN between
-- the Members and Borrows tables using the matching MemberID values.

SELECT Members.Membername, Borrows.BookID
FROM Members
RIGHT JOIN Borrows ON Members.MemberId = Borrows.MemberId;

-- Q17 - Write an SQL query using a subquery to retrieve the titles of books from the Books table
-- whose price is greater than the average price of all books.

SELECT Bookname AS Title, Price
FROM Books
WHERE Price > (SELECT AVG(Price) FROM Books);

-- Q18 - Write an SQL query to create a view named BookDetails that displays the Title,
-- AuthorName, and Price of books by joining the Books and Authors tables. Then write
-- a query to retrieve all records from the BookDetails view.

CREATE VIEW BookDetails AS
SELECT Books.Bookname AS Title, Authors.AuthorName, Books.Price
FROM Books
JOIN Authors ON Books.AuthorId = Authors.AuthorId;

SELECT * FROM BookDetails;

-- Q19 - The manager wants to classify books based on their price:
-- Price greater than 500 -> Expensive
-- Price greater than 300 but less than or equal to 500 -> Medium
-- Otherwise -> Cheap
-- Write an SQL query to display the Title, Price, and a new column
-- called PriceCategory using the above conditions.

SELECT Bookname AS Title, Price,
       CASE
           WHEN Price > 500 THEN 'Expensive'
           WHEN Price > 300 THEN 'Medium'
           ELSE 'Cheap'
       END AS PriceCategory
FROM Books;

-- Q20 - Which books are checked out right now? Show book title, member name, borrow date

SELECT Books.Bookname AS Title, Members.Membername, Borrows.BorrowDate
FROM Borrows
JOIN Members ON Borrows.MemberId = Members.MemberId
JOIN Books   ON Borrows.BookID   = Books.BookID
WHERE Borrows.ReturnDate IS NULL;

-- Q21 - How many days did each returned loan last?

SELECT Books.Bookname AS Title, Members.Membername,
       DATEDIFF(Borrows.ReturnDate, Borrows.BorrowDate) AS LoanDays
FROM Borrows
JOIN Members ON Borrows.MemberId = Members.MemberId
JOIN Books   ON Borrows.BookID   = Books.BookID
WHERE Borrows.ReturnDate IS NOT NULL;

-- Q22 - Average loan length per book category.

SELECT Books.Category,
       ROUND(AVG(DATEDIFF(Borrows.ReturnDate, Borrows.BorrowDate)), 2) AS AverageDays
FROM Borrows
JOIN Books ON Borrows.BookID = Books.BookID
WHERE Borrows.ReturnDate IS NOT NULL
GROUP BY Books.Category;

-- Q23 - Which members borrowed more than one book?

SELECT Members.Membername AS Name, COUNT(*) AS TotalTimes
FROM Borrows
JOIN Members ON Borrows.MemberId = Members.MemberId
GROUP BY Members.MemberId, Members.Membername
HAVING COUNT(*) > 1;

-- Q24 - How many times was each author's work borrowed? Include authors with zero borrows.

SELECT Authors.AuthorId,
       Authors.AuthorName,
       COUNT(Borrows.BorrowId) AS TimesBorrowed
FROM Authors
LEFT JOIN Books   ON Authors.AuthorId = Books.AuthorId
LEFT JOIN Borrows ON Books.BookID     = Borrows.BookID
GROUP BY Authors.AuthorId, Authors.AuthorName;

-- Q25 - Rank authors by number of borrows.

SELECT Authors.AuthorName,
       COUNT(Borrows.BorrowId) AS TimesBorrowed,
       RANK() OVER (ORDER BY COUNT(Borrows.BorrowId) DESC) AS BorrowRank
FROM Authors
LEFT JOIN Books   ON Authors.AuthorId = Books.AuthorId
LEFT JOIN Borrows ON Books.BookID     = Borrows.BookID
GROUP BY Authors.AuthorId, Authors.AuthorName
ORDER BY BorrowRank;

-- Q26 - Each member's first borrow, latest borrow and total borrows.

SELECT Members.Membername,
       MIN(Borrows.BorrowDate)  AS FirstBorrow,
       MAX(Borrows.BorrowDate)  AS LatestBorrow,
       COUNT(Borrows.BorrowId)  AS TotalBorrows
FROM Members
LEFT JOIN Borrows ON Members.MemberId = Borrows.MemberId
GROUP BY Members.MemberId, Members.Membername;

-- Q27 - Overdue loans: assume a 14-day loan and today = '2026-04-10'.

SELECT Books.Bookname AS Title,
       Members.Membername,
       Borrows.BorrowDate,
       DATE_ADD(Borrows.BorrowDate, INTERVAL 14 DAY) AS DueDate,
       DATEDIFF('2026-04-10', DATE_ADD(Borrows.BorrowDate, INTERVAL 14 DAY)) AS DaysOverdue
FROM Borrows
JOIN Books   ON Borrows.BookID   = Books.BookID
JOIN Members ON Borrows.MemberId = Members.MemberId
WHERE Borrows.ReturnDate IS NULL
  AND DATE_ADD(Borrows.BorrowDate, INTERVAL 14 DAY) < '2026-04-10';

-- Q28 - Total price of the books that are checked out right now.

SELECT SUM(Books.Price) AS TotalCheckedOutValue
FROM Borrows
JOIN Books ON Borrows.BookID = Books.BookID
WHERE Borrows.ReturnDate IS NULL;

-- Q29 - Borrows per month and the change from the previous month.

WITH monthly AS (
    SELECT DATE_FORMAT(BorrowDate, '%Y-%m') AS BorrowMonth,
           COUNT(*) AS TotalBorrows
    FROM Borrows
    GROUP BY DATE_FORMAT(BorrowDate, '%Y-%m')
)
SELECT BorrowMonth,
       TotalBorrows,
       TotalBorrows - LAG(TotalBorrows) OVER (ORDER BY BorrowMonth) AS ChangeFromPrevious
FROM monthly
ORDER BY BorrowMonth;

-- Q30 - Using a CTE, list books borrowed by members from London.

WITH LondonMembers AS (
    SELECT MemberId, Membername
    FROM Members
    WHERE City = 'London'
)
SELECT DISTINCT Books.Bookname AS Title,
       LondonMembers.Membername
FROM LondonMembers
JOIN Borrows ON LondonMembers.MemberId = Borrows.MemberId
JOIN Books   ON Borrows.BookID         = Books.BookID;