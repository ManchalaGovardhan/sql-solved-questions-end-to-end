-- solvig 3
-- Find out top 10 countries' which have maximum A and D values.
select * from country_ab as t join country_cd as d  on t.Country=d.Country order by t.A desc,d.D desc limit 10 ;
-- Find out highest CL value for 2020 for every region. Also sort the result in descending order. Also display the CL values in descending order.
select country_ab.region,max(country_cl.cl),country_cl.Edition from country_cl join country_ab on country_cl.Edition=country_ab.Edition 
where country_cl.Edition=2020 group by country_ab.Region  order by max(country_cl.cl) desc ,country_ab.Region desc;
 -- Find top-5 most sold products.
 select P.ProductID,SUM(O.Quantity) from nw_Products as p join nw_order_details as o   on p.ProductID=o.productID group
 by p.ProductID order by SUM(o.Quantity) DESC LIMIT 10;
-- Q-4: Find sales man who sold most no of products.
select e.EmployeeID,sum(od.Quantity) from nw_employees as  e  join nw_orders as o on e.EmployeeID=o.EmployeeID 
join nw_order_details as od on o.orderID=od.OrderID group by e.EmployeeID order by sum(od.Quantity) desc limit 1; 
-- Q-5: Sales man name who has most no of unique customer.
 select e.EmployeeID,count(distinct od.CustomerID) from nw_employees as  e  join nw_orders as od on e.EmployeeID=od.EmployeeID
 group by e.EmployeeId order by count(distinct od.CustomerID)  desc limit 1;
-- Q-6: Sales man who has generated most revenue. Show top 5.
select e.EmployeeId,sum(od.Quantity*od.UnitPrice) as price from nw_employees as  e  join nw_orders as o on e.EmployeeID=o.EmployeeID
 join nw_order_details as od on o.orderID=od.OrderID group by e.EmployeeID order BY sum(od.Quantity*od.UnitPrice) DESC LIMIT 5  ;
-- Q-7: List all customers who have made more than 10 purchases.
select CustomerID  , count(orderID) from nw_orders group by customerID having count(orderID )>10;
-- Q-8 : List all salespeople who have made sales to more than 5 customers.
 select e.EmployeeID,count(distinct od.CustomerID) from nw_employees as  e  join nw_orders as od on e.EmployeeID=od.EmployeeID group by e.EmployeeId
 Having count(Distinct od.customerId) >5 order by count(distinct od.CustomerID)  ;
-- Q-9: List all pairs of customers who have made purchases with the same salesperson.
 SELECT DISTINCT o1.EmployeeID, o1.CustomerID AS Customer_1, o2.CustomerID AS Customer_2 FROM nw_orders AS o1 JOIN nw_orders AS o2 
 ON o1.EmployeeID = o2.EmployeeID AND o1.CustomerID < o2.CustomerID ORDER BY o1.EmployeeID;