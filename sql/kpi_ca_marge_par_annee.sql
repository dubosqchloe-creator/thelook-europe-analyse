# Ca et marge par année

SELECT  EXTRACT(YEAR FROM oi.created_at) as annee,
ROUND(SUM(sale_price),2) as ca,ROUND(SUM(sale_price - cost),2) AS marge
FROM `bigquery-public-data.thelook_ecommerce.order_items` as oi
JOIN `bigquery-public-data.thelook_ecommerce.products` as p ON oi.product_id = p.id
JOIN `bigquery-public-data.thelook_ecommerce.users` as u ON oi.user_id = u.id
 
WHERE country = 'France' AND department = "Women" AND status = 'Complete' AND EXTRACT (YEAR FROM oi.created_at) IN (2023,2024)
GROUP BY EXTRACT(YEAR FROM oi.created_at) 
