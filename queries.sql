SELECT * FROM Products;
SELECT * FROM Customers;
SELECT p.product_name, c.category_name, p.price
FROM Products p
JOIN Categories c
ON p.category_id = c.category_id;
SELECT p.product_name, s.supplier_name, p.stock
FROM Products p
JOIN Suppliers s
ON p.supplier_id = s.supplier_id;
SELECT o.order_id,
       CONCAT(c.first_name, ' ', c.last_name) AS Customer,
       o.total_amount,
       o.status
FROM Orders o
JOIN Customers c
ON o.customer_id = c.customer_id;
SELECT * FROM Products
WHERE price > 5000;
SELECT COUNT(*) AS Total_Customers
FROM Customers;
SELECT AVG(price) AS Average_Price
FROM Products;
SELECT *
FROM Products
ORDER BY price DESC
LIMIT 1;
SELECT customer_id,
       COUNT(order_id) AS Total_Orders
FROM Orders
GROUP BY customer_id;
SELECT SUM(total_amount) AS Total_Revenue
FROM Orders;
SELECT *
FROM Orders
WHERE status = 'Pending';
SELECT *
FROM Payments
WHERE payment_method = 'UPI';
SELECT *
FROM Products
WHERE stock < 20;
SELECT *
FROM Customers
WHERE city = 'Kolkata';