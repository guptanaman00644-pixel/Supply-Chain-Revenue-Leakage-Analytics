CREATE VIEW vw_clean_web_logs AS
SELECT
	TRIM(Product) AS Product_Name,
	TRIM(Department) as Department_Name,
	[Month] AS Log_Month,
	[Hour] AS Log_Hour,
	COUNT(*) AS Total_Page_Views,
	SUM(CASE WHEN url LIKE '%/add_to_cart%' THEN 1 ELSE 0 END) AS Add_To_Cart_Clicks,
	ROUND(
		SUM(CASE WHEN url LIKE '%/add_to_cart%' THEN 1.0 ELSE 0 END) / NULLIF(COUNT(*), 0) * 100,2
	) AS Cart_Conversion_Rate_Pct
	FROM tokenized_products
	WHERE Product IS NOT NULL
	GROUP BY TRIM(Product), TRIM(Department), [Month], [Hour];
