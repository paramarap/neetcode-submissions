-- Write your query below
SELECT
customer_id,
customer_name
FROM (
    SELECT
    c.customer_id,
    c.customer_name,
    SUM(CASE WHEN o.product_name = 'A' THEN 1 ELSE 0 END) AS a_flag,
    SUM(CASE WHEN o.product_name = 'B' THEN 1 ELSE 0 END) AS b_flag,
    SUM(CASE WHEN o.product_name = 'C' THEN 1 ELSE 0 END) AS c_flag
    FROM customers AS c
    LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
)t
WHERE a_flag >= 1 AND b_flag >= 1 AND c_flag = 0
ORDER BY customer_name ASC
