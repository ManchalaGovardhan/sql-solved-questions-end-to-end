-- Q1. Rank employees by revenue generated. Show EmployeeID, FirstName, Revenue and Rank.
WITH t AS (SELECT e.EmployeeID,e.FirstName,SUM(od.UnitPrice*od.Quantity) Revenue FROM nw_employees e JOIN nw_orders o 
ON e.EmployeeID=o.EmployeeID JOIN nw_order_details od ON o.OrderID=od.OrderID GROUP BY e.EmployeeID,e.FirstName)
SELECT *,RANK() OVER(ORDER BY Revenue DESC) AS Employee_Rank FROM t;
-- Q2. Show all products' cumulative sum of units sold each month.
WITH t AS (SELECT p.ProductID,p.ProductName,MONTH(o.OrderDate) Month,SUM(od.Quantity) Units FROM
 nw_products p JOIN nw_order_details od ON p.ProductID=od.ProductID JOIN nw_orders o ON od.OrderID=o.OrderID
 GROUP BY p.ProductID,p.ProductName,MONTH(o.OrderDate)) SELECT *,SUM(Units) OVER(PARTITION BY ProductID ORDER BY Month) Cumulative_Units FROM t;
-- Q3. Show percentage of total revenue by each supplier.
WITH t AS (SELECT p.SupplierID,SUM(od.Quantity*od.UnitPrice) Revenue FROM nw_products p 
JOIN nw_order_details od ON p.ProductID=od.ProductID GROUP BY p.SupplierID)
SELECT *,ROUND(Revenue/SUM(Revenue) OVER()*100,2) Revenue_Percentage FROM t;
-- Q4. Show percentage of total orders by each supplier.
WITH t AS (SELECT p.SupplierID,COUNT(DISTINCT od.OrderID) Total_Orders FROM nw_products p 
JOIN nw_order_details od ON p.ProductID=od.ProductID GROUP BY p.SupplierID)
SELECT *,ROUND(Total_Orders/SUM(Total_Orders) OVER()*100,2) Order_Percentage FROM t;
-- Q5. Show all products' yearly quantity sold and percentage change from last year.
WITH t AS (SELECT p.ProductID,p.ProductName,YEAR(o.OrderDate) Sales_Year,SUM(od.Quantity) Units FROM nw_products p JOIN nw_order_details od ON 
p.ProductID=od.ProductID JOIN nw_orders o ON od.OrderID=o.OrderID GROUP BY p.ProductID,p.ProductName,YEAR(o.OrderDate)),s AS (SELECT *,LAG(Units)
OVER(PARTITION BY ProductID ORDER BY Sales_Year) Previous_Year FROM t) SELECT *,ROUND((Units-Previous_Year)/NULLIF(Previous_Year,0)*100,2) 
Percentage_Change FROM s;