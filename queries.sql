-- ЗАВДАННЯ 1: Вкладений запит у SELECT для отримання customer_id
USE hw3;

SELECT 
    *, 
    (SELECT customer_id FROM orders WHERE orders.id = order_details.order_id) AS customer_id
FROM order_details;


-- ЗАВДАННЯ 2: Вкладений запит у WHERE для фільтрації за shipper_id = 3
SELECT * FROM order_details 
WHERE order_id IN (
    SELECT id 
    FROM orders 
    WHERE shipper_id = 3
);


-- ЗАВДАННЯ 3: Вкладений запит у FROM для фільтрації та подальшого групування
SELECT 
    order_id, 
    AVG(quantity) AS avg_quantity
FROM (
    SELECT * FROM order_details 
    WHERE quantity > 10
) AS temp_table
GROUP BY order_id;


-- ЗАВДАННЯ 4: Використання оператора WITH (CTE) для аналогічного результату
WITH temp_table AS (
    SELECT * FROM order_details 
    WHERE quantity > 10
)
SELECT 
    order_id, 
    AVG(quantity) AS avg_quantity
FROM temp_table
GROUP BY order_id;


-- ЗАВДАННЯ 5: Створення та застосування користувацької функції ділення
DELIMITER //

DROP FUNCTION IF EXISTS Division //

CREATE FUNCTION Division(parameter1 FLOAT, parameter2 FLOAT) 
RETURNS FLOAT
DETERMINISTIC 
NO SQL
BEGIN
    DECLARE result FLOAT;
    SET result = parameter1 / parameter2;
    RETURN result;
END //

DELIMITER ;

-- Застосування функції (ділимо quantity на довільне число, наприклад, 2.0)
SELECT 
    id, 
    quantity, 
    Division(quantity, 2.0) AS divided_quantity
FROM order_details;