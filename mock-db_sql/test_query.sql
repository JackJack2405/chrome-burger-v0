select * from menuitems
where category = 'Burger';

SELECT * from menuitems
ORDER BY price DESC;

SELECT * FROM menuitems
ORDER BY price ASC 
LIMIT 3;

SELECT * FROM menuitems
ORDER BY price DESC 
LIMIT 3;



SELECT Ingredients.name
FROM Ingredients
JOIN Suppliers 
  ON Ingredients.supplier_id = Suppliers.supplier_id
WHERE Suppliers.name = 'Patty''s Premium Meats';

SELECT *
FROM orders
WHERE staff_id = 1;

SELECT 
  staff.first_name,
  staff.last_name,
  COUNT(orders.order_id) AS total_orders
FROM staff

JOIN orders ON staff.staff_id = orders.staff_id
GROUP BY staff.first_name, staff.last_name;


SELECT 
  s.first_name,
  s.last_name,
  COUNT(o.order_id) AS total_orders
FROM staff s
JOIN orders o ON s.staff_id = o.staff_id
GROUP BY s.first_name, s.last_name;

SELECT 
    DATE(order_date) AS sales_day,
    SUM(total_price) AS daily_revenue
FROM Orders
GROUP BY sales_day; 

SELECT
    mi.name,
    SUM(oi.quantity) AS total_sold
FROM OrderItems oi
JOIN MenuItems mi ON oi.item_id = mi.item_id
GROUP BY mi.name
ORDER BY total_sold DESC
LIMIT 1;


SELECT
    i.name,
    ri.quantity_needed,
    i.unit
FROM recipeitems ri
JOIN menuitems mi ON ri.item_id = mi.item_id
JOIN ingredients i ON ri.ingredient_id = i.ingredient_id
WHERE mi.name = 'Bacon Cheeseburger';





  
