USE SupplyChainAnalytics;
GO

ALTER VIEW dbo.vw_clean_supply_chain AS
SELECT DISTINCT
    Order_Item_Id,
    Order_Id,
    Customer_Id,
    Customer_Segment,
    [Type] AS Payment_Method,
    Market,
    Order_Region,
    Order_Country,
    Order_City,
    Department_Name,
    Category_Name,
    TRIM(Product_Name) AS Product_Name,
    TRY_CONVERT(DATETIME2, order_date_DateOrders, 101) AS Order_Date,
    TRY_CONVERT(DATETIME2, shipping_date_DateOrders, 101) AS Shipping_Date,
    Shipping_Mode,
    Delivery_Status,
    CAST(Late_delivery_risk AS INT) AS Is_Late_Delivery,
    CAST(Days_for_shipping_real AS INT) AS Actual_Shipping_Days,
    CAST(Days_for_shipment_scheduled AS INT) AS Scheduled_Shipping_Days,
    
    -- FIXED: Cast both to INT before subtracting so negative numbers (early deliveries) work!
    (CAST(Days_for_shipping_real AS INT) - CAST(Days_for_shipment_scheduled AS INT)) AS Shipping_Variance_Days,
    
    Order_Item_Quantity AS Quantity,
    ROUND(Sales, 2) AS Gross_Sales,
    ROUND(Order_Item_Discount, 2) AS Discount_Amount,
    ROUND(Order_Item_Discount_Rate, 4) AS Discount_Rate,
    ROUND(Order_Profit_Per_Order, 2) AS Net_Profit,
    Order_Status,
    CASE 
        WHEN Order_Status IN ('CANCELED', 'SUSPECTED_FRAUD') THEN 1 
        ELSE 0 
    END AS Is_Revenue_Leakage
FROM dbo.CoSupplyChainDataset
WHERE Order_Item_Id IS NOT NULL;
GO
