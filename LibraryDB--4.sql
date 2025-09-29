CREATE TABLE Books (
    BookID INT primary key,
    Title VARCHAR(100),
    Author VARCHAR(50),
    Genre VARCHAR(30),
    YearPublished INT
);


INSERT INTO Books VALUES
(1, 'The Alchemist', 'Paulo Coelho', 'Fiction', 1988),
(2, '1984', 'George Orwell', 'Dystopian', 1949),
(3, 'To Kill a Mockingbird', 'Harper Lee', 'Classic', 1960),
(4, 'Sapiens', 'Yuval Noah Harari', 'History', 2011),
(5, 'The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 1937),
(6, 'Pride and Prejudice', 'Jane Austen', 'Romance', 1813),
(7, 'The Great Gatsby', 'F. Scott Fitzgerald', 'Classic', 1925),
(8, 'Atomic Habits', 'James Clear', 'Self-help', 2018),
(9, 'The Catcher in the Rye', 'J.D. Salinger', 'Classic', 1951),
(10, 'Harry Potter', 'J.K. Rowling', 'Fantasy', 1997);
select * from Books

CREATE TABLE Members (
    MemberID INT primary key,
    Name VARCHAR(50),
    Age INT,
    MembershipType VARCHAR(20),
    JoinDate DATE,
	BookID int,
foreign key (BookID) references Books(BookID)
);

INSERT INTO Members VALUES
(1, 'Ravi', 25, 'Gold', '2025-01-10'),
(2, 'Meena', 30, 'Silver', '2025-02-15'),
(3, 'Ali', 22, 'Bronze', '2025-03-20'),
(4, 'Sara', 28, 'Gold', '2025-04-05'),
(5, 'John', 35, 'Silver', '2025-05-12'),
(6, 'Priya', 27, 'Bronze', '2025-06-18'),
(7, 'Tom', 40, 'Gold', '2025-07-25'),
(8, 'Raj', 33, 'Silver', '2025-08-30'),
(9, 'Nina', 29, 'Bronze', '2025-09-10'),
(10, 'Amit', 31, 'Gold', '2025-09-20');
select * from Members

select * from Books
join Members
on Books.BookID = Members.MemberID