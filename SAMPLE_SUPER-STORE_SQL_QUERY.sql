Create database Sample_super_store

select * from Orders

--Q.1 All the details from table for California states
select * from Orders where state='California'


--Q.2 All the Profit from table for Texas States
select Profit from Orders where State='Texas'


--Q.3 All the product from California State
select [Product Name] from Orders where state='California'


--Q.4 All the sales from table more than 2000
select sales from Orders where Sales>2000

--Q 5. Want to see unique order Id Count
select distinct [Order ID] FROM Orders


--Q 6. Want to see unique count of Customers
SELECT COUNT(DISTINCT [Customer ID]) AS UniqueCustomerCount
FROM Orders;



--Q 7. Want to see Sales, Total Customer, Total Product
SELECT count(DISTINCT [Customer ID]) AS TOTAL_CUSTOEMRS , count(DISTINCT [Product ID]) AS TOTAL_PRODUCTS , sum(Sales)
From Orders


--Q 8. Want to See total sales, total profit, total quantity for Caliornia state
select sum(Sales)as total_sales , sum(Profit) as total_profit , sum(Quantity) as total_quantity from Orders where state='California'


--Q 9. Want to see those category wise sales where Sales is More than 3000 or Profit More than 2000
SELECT Category, Sales, Profit
FROM Orders
WHERE Sales > 3000 OR Profit > 2000;



--Q 10. Want to see total number of cities and also total number of unique cities Count
select  count(city) as total_number_of_city , count(distinct City) as total_unique_count_of_city 
from Orders 

--Q11. Want to see Unique count of Subcategory items?
SELECT COUNT(DISTINCT [Sub-Category]) AS Unique_SubCategories
FROM Orders

--Q12. Want to see Region wise Total Profit?
select region , sum(profit) from orders group by region 


--Q13. Max Profit in which Region and how much?
select region , max(profit) from orders group by region


--Q14. Year wise Total Profit and Sales?
select Year([Order date]) as Year , sum(profit) as total_profit , sum(sales) as total_sales from Orders group by year([order date])

--Q15. Who is the best Customer?
SELECT top 1 [Customer ID], 
       [Customer Name], 
       SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY [Customer ID], [Customer Name]
ORDER BY Total_Sales DESC


--Q16. Highest Selling Day?
select  top 1 DAY([order date]) as highest_selling_day ,sum(sales)  as highest_sales 
from orders
group by Day([order date]) 
order by highest_sales  desc


--Q17. Total Sales for those Customers Id started with DP?
select [customer id] , [customer name] , SUM(SALES) AS TOTAL_SALES 
from orders 
where [customer ID] like 'DP%' 
GROUP BY [customer id] , [customer name]


--Q18. Count Subcategory items available in each Category?
SELECT CATEGORY , COUNT(DISTINCT [SUB-CATEGORY]) AS TOTAL_SUB_CAT FROM ORDERS GROUP BY CATEGORY


--Q19. Last Selling Day?
SELECT TOP 1 
       DAY([Order Date]) AS Last_Selling_Day,
       [Order Date],
       YEAR([Order Date]) AS Order_Year
FROM Orders
ORDER BY [Order Date] DESC;



--Q20. Which Segment is giving us Max Profit?
SELECT TOP 1 SEGMENT , MAX(PROFIT) AS MAX_PROFIT FROM ORDERS GROUP BY SEGMENT
ORDER BY MAX_PROFIT DESC
