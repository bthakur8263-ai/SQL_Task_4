CREATE TABLE Products (
    ProductID INT primary key,
    Name VARCHAR(50),
    Category VARCHAR(30),
    Price DECIMAL(10,2),
    Stock INT);


INSERT INTO Products VALUES
(1, 'Laptop', 'Electronics', 55000.00, 20),
(2, 'Phone', 'Electronics', 30000.00, 50),
(3, 'Shoes', 'Apparel', 2500.00, 100),
(4, 'Watch', 'Accessories', 4000.00, 30),
(5, 'Bag', 'Apparel', 1500.00, 80),
(6, 'Headphones', 'Electronics', 2000.00, 60),
(7, 'T-shirt', 'Apparel', 500.00, 200),
(8, 'Tablet', 'Electronics', 22000.00, 25),
(9, 'Sunglasses', 'Accessories', 1200.00, 40),
(10, 'Charger', 'Electronics', 800.00, 90);
select * from products

CREATE TABLE Orders (
    OrderID INT primary key,
    CustomerName VARCHAR(50),
    ProductID INT,
    Quantity INT,
    OrderDate DATE,
FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Orders VALUES
(1, 'Ravi', 1, 1, '2025-09-01'),
(2, 'Meena', 3, 2, '2025-09-02'),
(3, 'Ali', 2, 1, '2025-09-03'),
(4, 'Sara', 5, 3, '2025-09-04'),
(5, 'John', 4, 1, '2025-09-05'),
(6, 'Priya', 6, 2, '2025-09-06'),
(7, 'Tom', 7, 4, '2025-09-07'),
(8, 'Raj', 8, 1, '2025-09-08'),
(9, 'Nina', 9, 2, '2025-09-09'),
(10, 'Amit', 10, 3, '2025-09-10');
select * from Orders

select * from Products
join Orders
on Products.productID = Orders.orderID