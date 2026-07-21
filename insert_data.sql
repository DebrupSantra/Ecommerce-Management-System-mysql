USE ecommerce_db;

INSERT INTO Categories (category_name) VALUES
('Electronics'),
('Clothing'),
('Books'),
('Home & Kitchen'),
('Sports');
INSERT INTO Suppliers (supplier_name, phone, email) VALUES
('Tech World', '9876543210', 'techworld@gmail.com'),
('Fashion Hub', '9876543211', 'fashionhub@gmail.com'),
('Book Haven', '9876543212', 'bookhaven@gmail.com'),
('Home Essentials', '9876543213', 'homeessentials@gmail.com'),
('Sports Zone', '9876543214', 'sportszone@gmail.com');
INSERT INTO Products (product_name, category_id, supplier_id, price, stock) VALUES
('Laptop', 1, 1, 65000.00, 15),
('Smartphone', 1, 1, 25000.00, 30),
('T-Shirt', 2, 2, 799.00, 50),
('Jeans', 2, 2, 1499.00, 40),
('Novel', 3, 3, 499.00, 25),
('Cookbook', 3, 3, 699.00, 20),
('Mixer Grinder', 4, 4, 3499.00, 10),
('Dining Set', 4, 4, 8999.00, 5),
('Football', 5, 5, 999.00, 18),
('Cricket Bat', 5, 5, 2499.00, 12);
SELECT * FROM Products;
INSERT INTO Customers (first_name, last_name, email, phone, city) VALUES
('Rahul', 'Sharma', 'rahul@gmail.com', '9123456780', 'Kolkata'),
('Priya', 'Das', 'priya@gmail.com', '9123456781', 'Howrah'),
('Amit', 'Roy', 'amit@gmail.com', '9123456782', 'Durgapur'),
('Sneha', 'Paul', 'sneha@gmail.com', '9123456783', 'Siliguri'),
('Arjun', 'Sen', 'arjun@gmail.com', '9123456784', 'Asansol'),
('Riya', 'Ghosh', 'riya@gmail.com', '9123456785', 'Kolkata'),
('Karan', 'Bose', 'karan@gmail.com', '9123456786', 'Kharagpur'),
('Ananya', 'Dutta', 'ananya@gmail.com', '9123456787', 'Bardhaman');
INSERT INTO Orders (customer_id, order_date, total_amount, status) VALUES
(1, '2026-07-01', 65000.00, 'Delivered'),
(2, '2026-07-02', 25000.00, 'Shipped'),
(3, '2026-07-03', 2298.00, 'Delivered'),
(4, '2026-07-04', 499.00, 'Pending'),
(5, '2026-07-05', 3499.00, 'Delivered'),
(6, '2026-07-06', 999.00, 'Shipped'),
(7, '2026-07-07', 2499.00, 'Pending'),
(8, '2026-07-08', 8999.00, 'Delivered'),
(1, '2026-07-09', 1499.00, 'Delivered'),
(3, '2026-07-10', 699.00, 'Pending');
INSERT INTO Order_Items (order_id, product_id, quantity, price) VALUES
(1,1,1,65000.00),
(2,2,1,25000.00),
(3,3,1,799.00),
(3,4,1,1499.00),
(4,5,1,499.00),
(5,7,1,3499.00),
(6,9,1,999.00),
(7,10,1,2499.00),
(8,8,1,8999.00),
(9,4,1,1499.00),
(10,6,1,699.00),
(2,3,2,1598.00),
(5,5,2,998.00),
(6,10,1,2499.00),
(8,7,1,3499.00);
INSERT INTO Payments (order_id, payment_date, payment_method, payment_status) VALUES
(1,'2026-07-01','UPI','Paid'),
(2,'2026-07-02','Credit Card','Paid'),
(3,'2026-07-03','Cash on Delivery','Paid'),
(4,'2026-07-04','UPI','Pending'),
(5,'2026-07-05','Debit Card','Paid'),
(6,'2026-07-06','UPI','Paid'),
(7,'2026-07-07','Cash on Delivery','Pending'),
(8,'2026-07-08','Credit Card','Paid'),
(9,'2026-07-09','UPI','Paid'),
(10,'2026-07-10','Debit Card','Pending');
INSERT INTO Shipping (order_id, shipping_date, delivery_date, shipping_status) VALUES
(1,'2026-07-02','2026-07-05','Delivered'),
(2,'2026-07-03',NULL,'Shipped'),
(3,'2026-07-04','2026-07-06','Delivered'),
(4,NULL,NULL,'Pending'),
(5,'2026-07-06','2026-07-08','Delivered'),
(6,'2026-07-07',NULL,'Shipped'),
(7,NULL,NULL,'Pending'),
(8,'2026-07-09','2026-07-11','Delivered'),
(9,'2026-07-10','2026-07-12','Delivered'),
(10,NULL,NULL,'Pending');
SELECT COUNT(*) FROM Categories;
SELECT COUNT(*) FROM Suppliers;
SELECT COUNT(*) FROM Products;
SELECT COUNT(*) FROM Customers;
SELECT COUNT(*) FROM Orders;
SELECT COUNT(*) FROM Order_Items;
SELECT COUNT(*) FROM Payments;
SELECT COUNT(*) FROM Shipping;