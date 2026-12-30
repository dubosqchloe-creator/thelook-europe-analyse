# Calcul du taux de ré-achat par année

WITH clientes AS (
  SELECT
    EXTRACT(YEAR FROM oi.created_at) AS annee,
    u.id AS user_id,
    COUNT(DISTINCT o.order_id) AS nb_cde_par_cliente
  FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
  JOIN `bigquery-public-data.thelook_ecommerce.products` AS p ON oi.product_id = p.id
  JOIN `bigquery-public-data.thelook_ecommerce.users` AS u ON oi.user_id = u.id
  JOIN `bigquery-public-data.thelook_ecommerce.orders` AS o ON oi.order_id = o.order_id
  WHERE u.country = 'France'
    AND p.department = 'Women'
    AND EXTRACT(YEAR FROM oi.created_at) IN (2023, 2024)
    AND oi.status = 'Complete'
  GROUP BY user_id, annee
)
SELECT annee,
COUNT(user_id) AS nb_clientes,
COUNTIF(nb_cde_par_cliente >=2) AS nb_reachat,
ROUND(COUNTIF(nb_cde_par_cliente >=2)/COUNT(user_id),4) AS taux_reachat,
FROM clientes
GROUP BY annee
ORDER BY annee


