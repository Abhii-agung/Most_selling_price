WITH price_frequency AS (
  SELECT 
    LOWER(TRIM(CONCAT(i.name))) AS menu,
    i.selling_price AS price,
    COUNT(*) AS times_used,
    SUM(i.quantity) AS total_sold
  FROM `sgl_publicpublic.salesorder_items` i
  LEFT JOIN `sgl_publicpublic.salesorder_brands` sb 
    ON sb.id = i.salesorder_brand_id
  WHERE DATE(sb.ordered_at, 'Asia/Jakarta') 
        BETWEEN '2025-02-01' AND CURRENT_DATE()
  GROUP BY 1, 2
)
SELECT *
FROM (
  SELECT 
    menu,
    price,
    times_used,
    total_sold,
    ROW_NUMBER() OVER (PARTITION BY menu ORDER BY times_used DESC, total_sold DESC) AS rn
  FROM price_frequency
)
WHERE rn = 1
ORDER BY total_sold DESC;
