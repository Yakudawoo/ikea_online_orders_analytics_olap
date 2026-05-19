
/*-- 8 Simplicité des requêtes

-- Un bon modèle Kimball permet de répondre aux questions analytiques avec des requêtes simples utilisant des jointures directes entre la table de faits et les dimensions, sans logique complexe.*/


/*Query 1: Calculate total net revenue and order count by country and quarter for 2024. Sort results by country and quarter.*/
SELECT 
    g.Country,
    d.Quarter,
    SUM(f.NetOrderAmount) AS TotalRevenue,
    COUNT(*) AS OrderCount
FROM ikea.FactOnlineOrder f
JOIN ikea.DimGeography g ON f.GeographyKey = g.GeographyKey
JOIN ikea.DimDate d ON f.DateKey = d.DateKey
WHERE d.Year = 2024
GROUP BY g.Country, d.Quarter
ORDER BY g.Country, d.Quarter;

/*Query 2: Find the top 5 product categories by total gross order amount. Include the average discount percentage for each category.*/

SELECT 
    p.Category,
    SUM(f.GrossOrderAmount) AS TotalGrossRevenue,
    SUM(f.DiscountAmount) / SUM(f.GrossOrderAmount) * 100 AS AvgDiscountPercent
FROM ikea.FactOnlineOrder f
JOIN ikea.DimProduct p ON f.ProductKey = p.ProductKey
GROUP BY p.Category
ORDER BY TotalGrossRevenue DESC
LIMIT 5;

/*Query 3: Compare average order value across delivery methods for IKEA Family members versus non-members.*/
SELECT 
    del.DeliveryMethod,
    c.MembershipStatus,
    AVG(f.NetOrderAmount) AS AvgOrderValue,
    COUNT(*) AS OrderCount
FROM ikea.FactOnlineOrder f
JOIN ikea.DimDelivery del ON f.DeliveryKey = del.DeliveryKey
JOIN ikea.DimCustomer c ON f.CustomerKey = c.CustomerKey
GROUP BY del.DeliveryMethod, c.MembershipStatus
ORDER BY del.DeliveryMethod, c.MembershipStatus;

/*Query 4: Identify which promotional periods generated the highest order volume and revenue. Compare promotional versus non-promotional days.*/
SELECT 
    CASE 
        WHEN d.IsPromotionalPeriod = TRUE THEN 'Promotional'
        ELSE 'Non-Promotional'
    END AS PeriodType,
    COUNT(*) AS TotalOrders,
    SUM(f.NetOrderAmount) AS TotalRevenue,
    
    AVG(f.NetOrderAmount) AS AvgOrderValue,
    SUM(f.DiscountAmount) AS TotalDiscounts
FROM ikea.FactOnlineOrder f
JOIN ikea.DimDate d ON f.DateKey = d.DateKey
GROUP BY d.IsPromotionalPeriod
ORDER BY PeriodType;


/**/