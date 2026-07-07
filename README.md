# Sales Trend Analysis Using SQL Aggregations

## Overview
This project focuses on analyzing sales trends using SQL aggregate functions on the Brazilian Olist E-commerce dataset. The objective is to derive meaningful business insights by examining monthly revenue, order volume, average order value, and yearly sales performance through data aggregation and grouping techniques.

## Objective
- Analyze monthly revenue and order volume.
- Identify high-performing sales periods.
- Calculate average order value across different months.
- Evaluate yearly sales performance.
- Strengthen SQL skills in aggregation, grouping, sorting, and filtering.

## Dataset
**Dataset:** Brazilian Olist E-commerce Dataset

**Tables Used:**
- `orders`
- `order_items`

## Tools & Technologies
- MySQL Workbench
- MySQL

## SQL Concepts Applied
- INNER JOIN
- Aggregate Functions (`SUM()`, `AVG()`, `COUNT(DISTINCT)`)
- `GROUP BY`
- `ORDER BY`
- `LIMIT`
- Date Functions (`YEAR()`, `MONTH()`)
- `STR_TO_DATE()`

## Analysis Performed

### 1. Monthly Revenue and Order Volume
Calculated the total monthly revenue and the number of unique orders to understand sales trends over time.

### 2. Monthly Revenue for 2018
Filtered sales data for the year 2018 to analyze monthly business performance.

### 3. Top 3 Months by Revenue
Identified the three highest revenue-generating months.

### 4. Average Order Value Per Month
Computed the average order value for each month to evaluate customer purchasing behavior.

### 5. Total Revenue by Year
Calculated yearly revenue and total order volume to compare annual performance.

### 6. Top 5 Revenue-Generating Months
Ranked the five months with the highest sales revenue using SQL aggregation and sorting.

## Key SQL Features Demonstrated
- Data aggregation using `SUM()`, `AVG()`, and `COUNT()`
- Grouping data by month and year
- Joining multiple tables using `INNER JOIN`
- Sorting results with `ORDER BY`
- Filtering records with `WHERE`
- Limiting output using `LIMIT`
- Converting text-based timestamps using `STR_TO_DATE()`

## Learning Outcomes
This project strengthened my understanding of SQL aggregation techniques and their application in business analytics. By analyzing sales trends across different time periods, I gained practical experience in transforming raw transactional data into actionable insights using SQL.
---
*This project was completed as part of the Data Analyst Internship Program to demonstrate proficiency in SQL-based sales trend analysis using aggregate functions.*
