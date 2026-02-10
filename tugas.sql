SELECT 
  c.name AS name,
  c.city AS city,
  o.course AS book_title,
  o.price AS price,
  o.order_Date AS order_date
FROM customers c JOIN orders o ON c.id = o.customer_id WHERE c.city IN ('Bandung', 'Jakarta') AND o.price >= 180000
ORDER BY o.price DESC;

SELECT 
  c.city AS city,
  SUM(o.price) AS total_spent
FROM customers c JOIN orders o ON c.id = o.customer_id
GROUP BY c.city HAVING SUM(o.price) > 3000000;

SELECT 
    c.name AS name,
    c.city AS city,
    o.course AS book_title,
    o.price AS price,
    o.order_date AS order_date
FROM customers c JOIN orders o ON c.id = o.customer_id
WHERE o.order_date BETWEEN '2024-02-01' AND '2024-03-31' AND (o.course ILIKE '%SQL%' OR o.course ILIKE '%PostgreSQL%')
ORDER BY o.order_date DESC;

SELECT 
    c.name AS name,
    c.city AS city,
    COUNT(o.id) AS total_books,
    SUM(o.price) AS total_spent,
    ROUND(AVG(o.price), 2) AS avg_price
FROM customers c JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.name, c.city HAVING COUNT(o.id) >= 4
ORDER BY total_spent DESC;