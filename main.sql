CREATE TABLE Users (
  id INT PRIMARY KEY,
  name VARCHAR(255),
  email VARCHAR(255)
);

CREATE TABLE Orders (
  id INT PRIMARY KEY,
  user_id INT,
  order_date DATE,
  total DECIMAL(10, 2),
  FOREIGN KEY (user_id) REFERENCES Users(id)
);

CREATE TABLE Products (
  id INT PRIMARY KEY,
  name VARCHAR(255),
  price DECIMAL(10, 2)
);

CREATE TABLE OrderItems (
  id INT PRIMARY KEY,
  order_id INT,
  product_id INT,
  quantity INT,
  FOREIGN KEY (order_id) REFERENCES Orders(id),
  FOREIGN KEY (product_id) REFERENCES Products(id)
);

INSERT INTO Users (id, name, email) VALUES
  (1, 'John Doe', 'john.doe@example.com'),
  (2, 'Jane Doe', 'jane.doe@example.com'),
  (3, 'Bob Smith', 'bob.smith@example.com');

INSERT INTO Orders (id, user_id, order_date, total) VALUES
  (1, 1, '2022-01-01', 100.00),
  (2, 1, '2022-01-15', 200.00),
  (3, 2, '2022-02-01', 50.00),
  (4, 3, '2022-03-01', 150.00);

INSERT INTO Products (id, name, price) VALUES
  (1, 'Product A', 10.00),
  (2, 'Product B', 20.00),
  (3, 'Product C', 30.00);

INSERT INTO OrderItems (id, order_id, product_id, quantity) VALUES
  (1, 1, 1, 2),
  (2, 1, 2, 1),
  (3, 2, 3, 3),
  (4, 3, 1, 1),
  (5, 4, 2, 2);

BACKUP DATABASE mydb TO DISK = 'C:\backup\mydb.bak';

RESTORE DATABASE mydb FROM DISK = 'C:\backup\mydb.bak' WITH REPLACE;

CREATE TABLE BackupHistory (
  id INT PRIMARY KEY,
  backup_date DATE,
  backup_file VARCHAR(255)
);

INSERT INTO BackupHistory (id, backup_date, backup_file) VALUES
  (1, '2022-01-01', 'C:\backup\mydb_20220101.bak'),
  (2, '2022-02-01', 'C:\backup\mydb_20220201.bak'),
  (3, '2022-03-01', 'C:\backup\mydb_20220301.bak');

SELECT * FROM BackupHistory;

SELECT * FROM Users;
SELECT * FROM Orders;
SELECT * FROM Products;
SELECT * FROM OrderItems;