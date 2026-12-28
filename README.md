SQL Exploratory Data Analysis Project:

Project Overview:

This project demonstrates the use of SQL to perform exploratory data analysis on a sales database, examining customer behaviour, product performance, revenue trends and business metrics.

This analysis starts with database exploration and descriptive statistics, and then progresses to more advanced techniques like window functions, customer segmentation, and reusable reporting views.

The aim of this analysis was to transform sales data into structured information and insights that support the monitoring of business performance and decision-making.

Business Objectives:
- Explore the database structure, dimensions, and measures.
- Analyse sales performance across products, customers, and location.
- Identify top-performing and underperforming products and customers.
- Analyse monthly and yearly revenue trends.
- Evaluate cumulative sales growth and year-on-year product performance.
- Segment customers and products using revenue and behavioural metrics
- Develop reusable SQL reporting views containing business KPIs

Key Insights and Findings:
1. Product Performance:
The Bikes Category generated 96.46% of total revenue, making it the clear-cut largest contributor to overall sales. This highlights the overwhelming reliance on this category to the sales performance and makes the business highly one-dimensional.

2. Customer Performance:
Despite VIPs making up only 8.95% of the customer base compared to the 79.15% of New Customers, VIPs generate 36.7% of revenue, 4.1 times their share of the customer base and only 1.07 percentage points behind new customers.

3. Sales Performance:
Annual revenue increased from 5.84 million in 2012 to 16.34 million in 2013, a 179.8% year-on-year growth. This followed a 17.4% decline in revenue in 2012, highlighting a massive recovery in sales performance.

Tools and SQL Techniques:
Database: Microsoft SQL Server

SQL techniques:
- Joins and Common Table Expressions (CTEs)
- Aggregate Functions: SUM(), AVG(), COUNT(), MIN(), MAX()
- Window Functions: RANK(), LAG(), SUM() OVER(), AVG() OVER()
- Date Functions: DATETRUNC(), DATEDIFF(), GETDATE()
- Conditional logic using CASE WHEN
- GROUP BY, ORDER BY, DISTINCT and UNION ALL
- Customer and product segmentation
- SQL Views for reusable analytical reporting

Database Structure:
The analysis uses a sales data model containing three main tables:
- gold.fact_sales - sales transactions, orders, quantities, and revenue
- gold.dim_customers - customer information and demographic
- gold.dim_products - product details, categories, subcategories, and costs

Exploratory Analysis:
1. Database and Dimension Exploration
- Examined database tables and column metadata using INFORMATION_SCHEMA.
- Explored customer countries, product categories, subcategories and product names.
- Investigated available date ranges and customer birthdates.
2. Business Measure Analysis
Calculated core performance indicators, including:
- Total sales revenue
- Total quantity sold
- Average selling price
- Distinct orders
- Total products and customers
- Customers who placed orders
3. Magnitude and Ranking Analysis
- Compared revenue across product categories and customers
- Analysed customer counts by country and gender.
- Evaluated product counts and average costs by category.
- Ranked the highest and lowest revenue-generating products.
- Identified top revenue-generating customers and customers with the fewest orders.
4. Time-Series and Performance Analysis
- Analysed monthly revenue, customer activity and quantity sold.
- Worked out annual sales and cumulative running totals.
- Evaluated cumulative average-price measures
- Compared yearly product revenue with historical averages and previous-year performance using LAG().
- Labelled performance as above average, below average, improvement or decline.
5. Part-to-Whole Analysis
- Calculated each product category's percentage contribution to total revenue.
- Ranked categories by sales contribution

Customer Segmentation:
Customers are grouped by their purchase history and total spending.
- VIP: At least 12 months of purchase history and spending above 5,000
- Regular: At least 12 months of purchase history and spending of 5,000 or less
- New: Less than 12 months of purchase history
Customer lifespan is measured between the first and last recorded order dates.

Product Segmentation:
Products are classified using total revenue:
- High-Performer: Above 225,000
- Mid-Range: Above 150,000 and up to 225,000
- Low-Performer: 150,000 or below
Segments provide a consistent framework for comparing product performance.

Analytical Reporting Views:

Customer Report: gold.report_customers
A reusable SQL view consolidating customer-level metrics.
Key measures:
- Total orders and sales
- Total quantity and distinct products purchased
- Customer lifespan and recency
- Average order value
- Average monthly spend
- Age group and customer segment
Product Report: gold.report_products
A reusable SQL view consolidating product-level performance.
Key measures:
- Revenue and total orders
- Quantity sold
- Unique purchasing customers
- Product lifespan and recency
- Average order revenue
- Average monthly revenue
- Product performance segment
Both reports use CTEs to separate source data, aggregation logic, and calculated business metrics.

Repository Contents:
Database Exploration.sql - Database structure and metadata
Dimensions Exploration.sql - Customer and product dimensions
Date Exploration.sql - Sales date ranges and customer ages
Measure Exploration.sql - Business KPIs
Magnitude Analysis.sql Grouped customer and product comparisons
Ranking Analysis.sql - Top and bottom performers
Change Over Time Analysis.sql - Monthly sales and customer trends
Cumulative Analysis.sql - Running totals and cumulative averages
Performance Analysis.sql - Year-on-year product comparisons
Part-to-Whole Analysis.sql - Revenue contribution by category
Data Segmentation Analysis.sql - Customer spending and lifespan segments
Customer Report.sql - Customer-level reporting view
Product Report.sql - Product-level reporting view

How to Use:
1. Open the SQL scripts in Microsoft SQL Server Management Studio or another SQL Server client.
2. Connect to the DataWarehouseAnalytics database
3. Run the exploratory scripts to investigate the data and calculate business metrics.
4. Run the customer and product reporting scripts to create the analytical views.
5. Query gold.report_customers and gold.report_products to explore the consolidated metrics.
The SQL scripts reference an existing gold-layer data model. The underlying dataset and databse setup must be available before running the queries.

Project Outcome:
This project demonstrates an end-to-end SQL analytical workflow, from database exploration to reusable business reporting.
The analysis showcases the ability to:
- Explore relational data and calculate business KPIs.
- Use joins, CTES, and window functions to solve analytical problems.
- Analyse trends, rankings and revenue contributions.
- Apply rule-based customer and product segmentation.
- Develop structured SQL views for repeatable reporting.
The project provides a foundation for further BI reporting, dashboard development, and more advanced customer and product analysis.
