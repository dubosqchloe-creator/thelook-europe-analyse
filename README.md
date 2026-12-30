# Analyse e-commerce 2023 vs 2024 - TheLook Europe

## Contexte

Dans le cadre d'un projet de fin de formation Data Analyst Datagong, j'analyse la performance de l’activité de TheLook Europe, une entreprise fictive de vente de vêtements en ligne selon un périmètre précis afin de comprendre les dynamiques de chiffre d’affaires, marge, retours et comportement clients.

J'effectue cette analyse selon 3 étapes :
- Analyse exploratoire Python
- Vérification des KPI en SQL sur BigQuery
- Restitution d'un tableau de bord sur Power BI

## Objectif

L'objectif est de comprendre ce qui a fait évoluer l'activité entre 2023 et 2024 et de restituer les résultats via un tableau de bord.

## Périmètre

Le périmètre d'analyse vise les ventes de 2023-2024 effectuées pour le rayon Women en France.

- Filtres :
  - pays = France
  - rayon = Women
  - articles créés entre le 01/01/2023 et le 31/12/2024
- Source : le jeu public BigQuery `bigquery-public-data.thelook_ecommerce`
- Fichier : `data/thelook_fr_women_2023_2024.csv`
- Tables : orders, order_items, products, users
- Clés de jointure :
  - users.id = orders.user_id
  - orders.order_id = order_items.order_id
  - products.id = order_items.product_id

## Installation et execution

- Le notebook s'exécute dans VS Code avec Python. 
- Il utilise pandas et matplotlib, à installer avec `pip install pandas matplotlib`.
- Le notebook lit directement le fichier `data/thelook_fr_women_2023_2024.csv` du dépôt via le lien GitHub.
- Pour lancer : Ouvrir `notebooks/01_EDA_python.ipynb`, puis exécuter toutes les cellules dans l'ordre.

## Reproduire les résultats

1. Exécuter le notebook `notebooks/01_EDA_python.ipynb`
2. Exécuter les requêtes SQL du dossier `sql/` 
3. Ouvrir le tableau de bord du dossier `powerbi/`

## Power BI et principaux enseignements

## Comparaison Python / SQL

Avant de comparer les montants, j'ai vérifié si j'avais le même nombre de lignes des deux côtés, avec les mêmes filtres (France, Women, articles créés en 2023 et 2024).

- CSV (Python) = 1 679 lignes
- BigQuery (SQL), le 28/12/2026 = 1 011 lignes

Pour comprendre cet écart, j'ai cherché deux commandes du CSV dans BigQuery :

| Commande | Dans le CSV | Dans BigQuery |
| 4710 | cliente 3853, 03/01/2023 | cliente 3698, 09/02/2026 |
| 19425 | cliente 15644, 29/12/2022 | cliente 15451, 21/09/2026 |


1 002 lignes, le 30/12/2026.

Les mêmes numéros correspondent à d'autres clientes et à d'autres dates. Les données de BigQuery ont donc changé depuis la création du CSV.

Les montants Python et SQL ne peuvent donc pas être identiques. Je compare surtout la méthode de calcul et les tendances entre 2023 et 2024.
  
