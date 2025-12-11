--- 1. SELECT + вкладений запит (поля order_details + customer_id з orders)
SELECT
    od.*,  -- всі колонки з order_details
    (
        SELECT o.customer_id
        FROM orders AS o
        WHERE o.id = od.order_id
    ) AS customer_id
FROM order_details AS od;

-- 2. SELECT + вкладений запит (всі поля order_details для замовлень з shipper_id = 3)
SELECT
    od.*
FROM order_details AS od
WHERE od.order_id IN (
    SELECT o.id
    FROM orders AS o
    WHERE o.shipper_id = 3
);

--- 3. SELECT + вкладений запит у FROM (середня кількість товару для замовлень з quantity > 10)
SELECT
    t.order_id,
    AVG(t.quantity) AS avg_quantity
FROM (
    SELECT
        order_id,
        quantity
    FROM order_details
    WHERE quantity > 10
) AS t
GROUP BY t.order_id;

-- 4. SELECT + CTE (середня кількість товару для замовлень з quantity > 10)
WITH temp AS (
    SELECT
        order_id,
        quantity
    FROM order_details
    WHERE quantity > 10
)
SELECT
    order_id,
    AVG(quantity) AS avg_quantity
FROM temp
GROUP BY order_id;


---- 5. Функція, яка ділить одне число на інше, + застосування до quantity

DELIMITER $$

DROP FUNCTION IF EXISTS divide_float $$

CREATE FUNCTION divide_float(p_num FLOAT, p_den FLOAT)
RETURNS FLOAT
DETERMINISTIC
BEGIN
    IF p_den = 0 THEN
        -- щоб не ловити ділення на нуль
        RETURN NULL;
    END IF;

    RETURN p_num / p_den;
END $$

DELIMITER ;


SELECT
    od.*,
    divide_float(od.quantity, 2.0) AS quantity_divided_by_2
FROM order_details AS od;
