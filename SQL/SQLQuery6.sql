CREATE VIEW vw_master_supply_chain_demand AS
WITH product_web_demand AS (
    -- First aggregate web logs to the Product level so rows don't multiply during JOIN
    SELECT 
        Product_Name,
        SUM(Total_Page_Views) AS Total_Page_Views,
        SUM(Add_To_Cart_Clicks) AS Add_To_Cart_Clicks,
        ROUND(
            SUM(CAST(Add_To_Cart_Clicks AS FLOAT)) / NULLIF(SUM(Total_Page_Views), 0) * 100, 2
        ) AS Cart_Conversion_Rate_Pct
    FROM vw_clean_web_logs
    GROUP BY Product_Name
)
SELECT 
    o.*,
    ISNULL(w.Total_Page_Views, 0) AS Total_Page_Views,
    ISNULL(w.Add_To_Cart_Clicks, 0) AS Add_To_Cart_Clicks,
    ISNULL(w.Cart_Conversion_Rate_Pct, 0) AS Cart_Conversion_Rate_Pct
FROM vw_clean_supply_chain o
LEFT JOIN product_web_demand w
    ON o.Product_Name = w.Product_Name;
