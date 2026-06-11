WITH customer_last_purchase_date AS(
	SELECT
		cohort_year,
		customerkey,
		cleaned_name,
		orderdate,
		first_purchase_year,
		row_number() OVER(PARTITION BY customerkey ORDER BY orderdate DESC ) AS rn
		
	FROM
		cohort_analysis 
), churned_customers AS(
 
		SELECT 
			customerkey,
			cleaned_name,
			orderdate AS last_purchase_date,
			CASE 
				WHEN orderdate < (SELECT MAX(orderdate) FROM sales )- INTERVAL '6 months' THEN 'churned'
				ELSE 'Active'
			END
			 AS customers_status,
			cohort_year 
		FROM customer_last_purchase_date
		WHERE rn = 1 
				AND first_purchase_year < (SELECT MAX(orderdate) FROM sales) - INTERVAL '6 months'
)
SELECT
	cohort_year,
	customers_status,
	COUNT(customerkey) AS customer_count,
	SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year) AS total_customers,
	ROUND(COUNT(customerkey) / SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year), 2) AS percentange
FROM churned_customers
GROUP BY cohort_year, customers_status
		
    