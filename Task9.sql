--Задание 1: Количество товаров по категориям
SELECT category, COUNT(product_id)
FROM products
GROUP BY category;

--Задание 2: Общая выручка
SELECT SUM(quantity*price_per_unit)
FROM Order_Items;

--Задание 3: Количество заказов на клиента
SELECT full_name, COUNT(Orders.order_id) AS order_total
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id
GROUP BY full_name;

--Задание 4: Средний чек
SELECT  AVG(order_total)
FROM (
    SELECT order_id, SUM(quantity*price_per_unit) AS order_total
    FROM Order_Items
    GROUP BY order_id 
) AS cheque;

--Задание 5: Статус заказов
SELECT COUNT(order_id), status
FROM Orders
GROUP BY status;

--Задание 6: "Крупные" категории (HAVING)
SELECT category, COUNT(product_id)
FROM Products
GROUP BY category
HAVING COUNT(product_id) > 1;

--Задание 7: "Лояльные" клиенты (HAVING)
SELECT full_name, COUNT(Orders.order_id) AS order_total
FROM Customers
LEFT JOIN Orders
ON  Customers.customer_id = Orders.customer_id
GROUP BY full_name
HAVING COUNT(Orders.order_id) >1;

--Задание 8 (со звездочкой): Самый продаваемый товар
SELECT Products.product_name , SUM(quantity)
FROM Products 
JOIN Order_Items
ON Products.product_id = Order_Items.product_id
GROUP BY Products.product_name
ORDER BY SUM(quantity) DESC
LIMIT 1;