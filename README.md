# goit-rdb-hw-05

Домашнє завдання з вкладених запитів, CTE (`WITH`) і функцій у MySQL.

## Виконані завдання

1. **SELECT + вкладений SELECT**  
   Показати всі колонки з `order_details` та відповідний `customer_id` з `orders` через вкладений підзапит у `SELECT`.

2. **WHERE + вкладений SELECT**  
   Показати `order_details`, де пов’язане замовлення з `orders` має `shipper_id = 3` (підзапит у `WHERE`).

3. **FROM + вкладений SELECT**  
   Внутрішній підзапит у `FROM`, який фільтрує `order_details` з `quantity > 10`, далі `AVG(quantity)` по `order_id`.

4. **WITH (CTE)**  
   Те саме, що в п.3, але через `WITH temp AS (...)` та подальший `SELECT` із `temp`.

5. **Функція `divide_values`**  
   `DROP FUNCTION IF EXISTS`, створення функції `divide_values(a FLOAT, b FLOA_