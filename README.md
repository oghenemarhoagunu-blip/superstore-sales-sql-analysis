# Superstore Sales Analysis Using SQL

## Project Overview

This project analyzes Superstore sales data using SQL to uncover business insights around sales performance, profitability, customer behavior, product categories, regional performance, discounts, and monthly trends.

The goal of this project is to demonstrate how SQL can be used to answer business questions, identify performance drivers, detect profit risks, and support data-driven decision-making.

## Dataset

The dataset contains Superstore sales records with information such as:

- Order ID
- Order Date
- Ship Date
- Ship Mode
- Customer Name
- Customer Segment
- Country, State, City, and Region
- Product Category and Sub-Category
- Product Name
- Sales
- Quantity
- Discount
- Profit

## Tools Used

- PostgreSQL
- pgAdmin
- SQL
- Excel / CSV dataset
- GitHub

## SQL Skills Used

- SELECT statements
- Aggregation: SUM, COUNT, ROUND
- DISTINCT counts
- GROUP BY
- ORDER BY
- LIMIT
- Date formatting using TO_CHAR
- Business analysis using SQL queries

## Business Questions Answered

1. What are the total sales, total profit, total orders, and total customers?
2. What is the average order value?
3. Which region generated the highest sales and profit?
4. Which customer segment performed best?
5. Which product category generated the highest sales and profit?
6. Which sub-categories were the most and least profitable?
7. Which products generated the highest sales?
8. How did discounts affect profitability?
9. Which months recorded the highest sales and profit?
10. Which states generated the highest and lowest profit?
11. Which customers generated the highest sales and profit?
12. Are the highest-sales customers always the most profitable?

## Key Insights

- Total sales were approximately **2.30M**, with total profit of **286.40K** across **5,009 orders** and **793 customers**.
- The average order value was approximately **458.61**.
- The **West** region generated the highest sales and profit, while the **Central** region had the lowest profit.
- The **Consumer** segment generated the highest sales compared to Corporate and Home Office.
- **Technology** was the top-performing category by both sales and profit.
- **Office Supplies** had the highest quantity sold, showing strong volume but not the highest sales value.
- **Copiers** were the most profitable sub-category, while **Tables**, **Bookcases**, and **Supplies** generated losses.
- High discount levels had a strong negative impact on profitability. Orders with no discount generated the highest profit, while discounts from **30% and above** were mostly linked to losses.
- **California** and **New York** were the strongest states by profit, while **Texas**, **Ohio**, and **Pennsylvania** generated the largest losses.
- **November 2017** recorded the highest monthly sales, while **December 2016** recorded the highest monthly profit.
- The highest-sales customer was not the most profitable customer, showing that revenue and profit must be analyzed together.

## Recommendations

- Review the discount strategy, especially discounts of **30% and above**, as they are strongly linked to profit losses.
- Investigate loss-making sub-categories such as **Tables**, **Bookcases**, and **Supplies** to understand whether pricing, shipping, discounting, or product cost is affecting profitability.
- Focus growth efforts on profitable regions and states such as the **West region**, **California**, and **New York**.
- Monitor high-sales but low-profit customers to avoid revenue growth that does not translate into profit.
- Use category and sub-category insights to support better product strategy, inventory planning, pricing decisions, and profitability improvement.

## Files Included
- `superstore_sales_analysis.sql` — SQL queries used for data exploration, KPI analysis, business insights, and screenshot outputs.
- `README.md` — project documentation, key insights, and recommendations.
- `Superstore dataset file.csv` — dataset used for the analysis.
- `screenshots/` — selected query result screenshots used to support the analysis.

## Screenshots Included

The screenshots folder contains selected SQL result outputs for:

- KPI summary
- Category performance
- Discount impact on profit
- State profit analysis
- Customer profit comparison
- Top monthly sales trend

## Conclusion

This project helped strengthen my SQL skills by using business questions to guide the analysis. It also showed how SQL can be used beyond basic querying to uncover trends, profitability issues, customer behavior, and actionable business recommendations.