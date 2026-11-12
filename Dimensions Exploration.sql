-- Explore all countries our customers come from

SELECT DISTINCT	country
FROM gold.[gold.dim_customers];

-- Explore all categories 'The Major Divisions'
SELECT DISTINCT category, subcategory,product_name
FROM gold.[gold.dim_products]
ORDER BY 1,2,3;