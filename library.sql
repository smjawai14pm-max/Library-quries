CREATE DATABASE librarydb;
USE librarydb;
CREATE TABLE Members (
    MemberID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    JoinDate DATE
);
CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY,
    Name VARCHAR(100),
    Nationality VARCHAR(50)
);
CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(200),
    AuthorID INT,
    Genre VARCHAR(50),
    PublishedYear INT,
    CopiesAvailable INT,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);
CREATE TABLE Borrowings (
    BorrowID INT PRIMARY KEY,
    MemberID INT,
    BookID INT,
    BorrowDate DATE,
    DueDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);
CREATE TABLE Reviews (
    ReviewID INT PRIMARY KEY,
    MemberID INT,
    BookID INT,
    Rating FLOAT,
    Comments TEXT,
    ReviewDate DATE,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

INSERT INTO Members VALUES
(1, 'Arun Kumar', 'arun@example.com', '2023-01-12'),
(2, 'Priya Sharma', 'priya@example.com', '2023-02-18'),
(3, 'Rahul Verma', 'rahul@example.com', '2023-03-05');

INSERT INTO Authors VALUES
(101, 'Chetan Bhagat', 'Indian'),
(102, 'J.K. Rowling', 'British'),
(103, 'George Orwell', 'British');

INSERT INTO Books VALUES
(201, '2 States', 101, 'Fiction', 2009, 5),
(202, 'Harry Potter', 102, 'Fantasy', 1997, 3),
(203, '1984', 103, 'Dystopian', 1949, 4);

INSERT INTO Borrowings VALUES
(301, 1, 201, '2024-08-01', '2024-08-15', '2024-08-12'),
(302, 2, 202, '2024-08-05', '2024-08-20', NULL),
(303, 3, 203, '2024-08-07', '2024-08-21', '2024-08-19');

INSERT INTO Reviews VALUES
(401, 1, 201, 4.5, 'Very engaging!', '2024-08-12'),
(402, 2, 202, 5.0, 'Magical story!', '2024-08-15'),
(403, 3, 203, 4.0, 'Thought-provoking', '2024-08-19');

SELECT 
    m.MemberID, m.Name, COUNT(*) AS TotalBorrowed
FROM
    Members m
        JOIN
    Borrowings b ON m.MemberID = b.MemberID
GROUP BY m.MemberID , m.Name
ORDER BY TotalBorrowed DESC;

SELECT 
    bk.Title, COUNT(*) AS TimesBorrowed
FROM
    Books bk
        JOIN
    Borrowings br ON bk.BookID = br.BookID
GROUP BY bk.Title
ORDER BY TimesBorrowed DESC;

SELECT 
    m.Name, bk.Title, br.DueDate
FROM
    Borrowings br
        JOIN
    Members m ON br.MemberID = m.MemberID
        JOIN
    Books bk ON br.BookID = bk.BookID
WHERE
    br.ReturnDate IS NULL
        AND br.DueDate < CURDATE();

SELECT 
    bk.Title, AVG(r.Rating) AS AvgRating
FROM
    Books bk
        JOIN
    Reviews r ON bk.BookID = r.BookID
GROUP BY bk.Title
ORDER BY AvgRating DESC;

SELECT 
    a.Name AS Author, COUNT(*) AS TotalBorrows
FROM
    Authors a
        JOIN
    Books bk ON a.AuthorID = bk.AuthorID
        JOIN
    Borrowings br ON bk.BookID = br.BookID
GROUP BY a.Name
ORDER BY TotalBorrows DESC;

SELECT 
    DATE_FORMAT(BorrowDate, '%Y-%m') AS Month,
    COUNT(*) AS TotalBorrows
FROM
    Borrowings
GROUP BY DATE_FORMAT(BorrowDate, '%Y-%m')
ORDER BY Month;