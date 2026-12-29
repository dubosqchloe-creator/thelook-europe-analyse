# Calcul panier moyen par année

SELECT EXTRACT(YEAR FROM oi.created_at) AS annee,
ROUND(SUM(sale_price),2) AS ca,
COUNT(DISTINCT order_id) AS nb_cde,
ROUND(SUM(sale_price) / COUNT(DISTINCT order_id),2) AS panier_moyen
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
JOIN `bigquery-public-data.thelook_ecommerce.products` AS p ON oi.product_id = p.id
JOIN `bigquery-public-data.thelook_ecommerce.users` AS u ON oi.user_id = u.id
WHERE country = 'France' AND department = 'Women' AND status = 'Complete' AND EXTRACT (YEAR FROM oi.created_at) IN (2023,2024)
GROUP BY EXTRACT(YEAR FROM oi.created_at)
