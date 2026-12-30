# Calcul du taux de retour par année

SELECT  EXTRACT(YEAR FROM oi.created_at) AS annee,
COUNTIF (oi.status = 'Returned')AS nb_articles_retournes,
COUNTIF (oi.status = 'Complete') AS nb_articles_vendus,
ROUND(COUNTIF (oi.status = 'Returned')/(COUNTIF (oi.status = 'Complete')+COUNTIF (oi.status = 'Returned')),4) AS taux_retour
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
JOIN `bigquery-public-data.thelook_ecommerce.products` AS p ON oi.product_id = p.id
JOIN `bigquery-public-data.thelook_ecommerce.users` AS u ON oi.user_id = u.id
JOIN `bigquery-public-data.thelook_ecommerce.orders` AS o ON oi.order_id = o.order_id
WHERE u.country = 'France' AND p.department = 'Women' AND EXTRACT(YEAR FROM oi.created_at) IN (2023,2024)
GROUP BY EXTRACT(YEAR FROM oi.created_at)
ORDER BY annee

