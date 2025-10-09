select * from blinkit_cleaned

SELECT
    item_type,
    outlet_type,
    SUM(item_outlet_sales) AS total_sales,
    AVG(item_mrp) AS avg_item_mrp,
    COUNT(item_identifier) AS total_items_sold
FROM
    blinkit_cleaned
GROUP BY
    item_type,
    outlet_type
ORDER BY
    total_sales DESC;

SELECT
    outlet_establishment_year AS year_established,
    COUNT(DISTINCT outlet_identifier) AS number_of_active_outlets,
    SUM(item_outlet_sales) AS total_annual_sales
FROM
    blinkit_cleaned
GROUP BY
    outlet_establishment_year
ORDER BY
    year_established ASC;

SELECT
    CASE
        WHEN item_visibility < 0.05 THEN 'A_Rendah (Kurang dari 0.05)'
        WHEN item_visibility >= 0.20 THEN 'C_Tinggi (Lebih dari 0.20)'
        ELSE 'B_Menengah'
    END AS visibility_category,
    SUM(item_outlet_sales) AS total_sales,
    AVG(item_mrp) AS avg_item_mrp,
    COUNT(item_identifier) AS total_items
FROM
    blinkit_cleaned
GROUP BY
    visibility_category
ORDER BY
    total_sales DESC;