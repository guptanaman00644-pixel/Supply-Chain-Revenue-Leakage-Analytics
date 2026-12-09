CREATE VIEW vw_clean_supply_chain AS
SELECT DISTINCT
    Order_Item_Id,
    Order_Id,
    Customer_Id,
    Customer_Segment,
    [Type] AS Payment_Method,
    
    -- Geography (Cleaned)
    Market,
    Order_Region,
    Order_Country,
    Order_City,
    
    -- Product Hierarchy
    Department_Name,
    Category_Name,
    TRIM(Product_Name) AS Product_Name,
    
    -- Standardized Dates
    TRY_CONVERT(DATETIME2, order_date_DateOrders, 101) AS Order_Date,
    TRY_CONVERT(DATETIME2, shipping_date_DateOrders, 101) AS Shipping_Date,
    
    -- Logistics & Delivery KPIs
    Shipping_Mode,
    Delivery_Status,
    CAST(Late_delivery_risk AS INT) AS Is_Late_Delivery,
    Days_for_shipping_real AS Actual_Shipping_Days,
    Days_for_shipment_scheduled AS Scheduled_Shipping_Days,
    (Days_for_shipping_real - Days_for_shipment_scheduled) AS Shipping_Variance_Days,
    
    -- Financial & Risk KPIs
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

FROM CoSupplyChainDataset
WHERE Order_Item_Id IS NOT NULL;
