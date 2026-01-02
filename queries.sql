-- Grocery Sales SQL Analysis (SQLite)

SELECT
  product,
  SUM(units_sold) AS total_units,
  SUM(revenue) AS total_revenue
FROM sales
GROUP BY product
ORDER BY total_revenue DESC;

SELECT
  product,
  ROUND(
    SUM(revenue) * 100.0 / (SELECT SUM(revenue) FROM sales),
    1
  ) AS revenue_share_percent
FROM sales
GROUP BY product
ORDER BY revenue_share_percent DESC;

SELECT
  product,
  ROUND(SUM(revenue) * 1.0 / SUM(units_sold), 2) AS revenue_per_unit
FROM sales
GROUP BY product
ORDER BY revenue_per_unit DESC;