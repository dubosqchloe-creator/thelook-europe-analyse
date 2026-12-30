# Cette requête sert à rassembler les 4 tables de la base BigQuery dans un périmètre défini par les 3 filtres utilisés à savoir le pays, le rayon et les années 2023 et 2024.
# Sans jointures, il manquerait les données de l'acheteur et du produit.

SELECT
  o.order_id AS order_id,
  oi.id AS order_item_id,
  oi.product_id AS product_id,
  oi.created_at AS item_created_at,
  oi.status AS item_status,
  oi.sale_price AS sale_price,
  p.cost AS cost,
  p.category AS category,
  p.department AS department,
  p.brand AS brand,
  p.name AS product_name,
  o.status AS order_status,
  o.created_at AS order_created_at,
  o.shipped_at AS shipped_at,
  o.delivered_at AS delivered_at,
  o.user_id AS user_id,
  o.gender AS gender,
  u.country AS country,
  u.state AS state,
  u.city AS city
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
JOIN `bigquery-public-data.thelook_ecommerce.products` AS p ON oi.product_id = p.id
JOIN `bigquery-public-data.thelook_ecommerce.users` AS u ON oi.user_id = u.id
JOIN `bigquery-public-data.thelook_ecommerce.orders` AS o ON oi.order_id = o.order_id
WHERE u.country = 'France' AND p.department = 'Women' AND EXTRACT(YEAR FROM oi.created_at) IN (2023,2024)

ORDER BY oi.created_at, o.order_id, oi.id
