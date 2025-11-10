SELECT * FROM superstore.superstore
WHERE Country = "UNITED STATES"
AND Category = "OFFICE supplies"
;
--   Which product generated the highest total sales?
SELECT Product_Name,
SUM(SALES)  Total_sales FROM  superstore
GROUP BY Product_Name
ORDER BY Total_sales
DESC;

-- Which product category contributed the most profit overall?
SELECT Category,
ROUND( SUM(Profit),2 ) Total_profit
 FROM  superstore
GROUP BY Category
ORDER BY Total_profit
DESC
;
-- What are the top 10 customers by total sales value?
SELECT category,
ROUND( SUM(Profit),2 ) Total_profit
 FROM  superstore
GROUP BY Category
ORDER BY Total_profit;




-- What are the top 10 customers by total sales value?
SELECT  Customer_Name,
 SUM(Sales) Total_sales FROM superstore
GROUP BY Customer_Name
ORDER BY Total_sales
;




-- Which customer segment generated the most revenue?
SELECT Segment, SUM(Sales)  AS Sum_sales FROM superstore
GROUP BY Segment
ORDER BY Sum_sales
DESC;



-- Which city recorded the highest total sales?
  SELECT City,SUM(SALES) sum_sales FROM superstore
  GROUP BY city
  ORDER BY sum_sales
  DESC;
  
  -- Which region generated the highest profit?
 SELECT Region,ROUND(SUM(profit),2) sum_profit FROM superstore
 GROUP BY Region
 ORDER BY sum_Profit
 DESC
 ;
 -- Which product sub-category had the largest number of orders
 SELECT Sub_Category,count(order_ID) AS count_id FROM superstore
 GROUP BY Sub_Category
 ORDER BY count_id
 DESC
 LIMIT 10;
 
 -- Which shipping mode was used most frequently?
 SELECT Ship_Mode,COUNT(order_id) AS count_id FROM superstore
 GROUP BY Ship_Mode
 ORDER BY count_id
 DESC
;

-- Which state had the highest average sales per order?
SELECT State,
AVG(Sales) AS avg_sales 
FROM superstore
GROUP BY State
ORDER BY avg_sales
DESC
LIMIT 1
;
 -- Which product had the lowest quantity sold overall?
 SELECT Product_Name,
 COUNT(Quantity) AS count_Q
 FROM superstore
 GROUP BY Product_Name
 HAVING count_Q = 1;
 -- fanncy
 SELECT Product_Name,
 COUNT(Quantity) AS count_Q
 FROM superstore
 GROUP BY Product_Name
 HAVING count_Q <> 1;
 
 --  Which order priority was most common among customers?
 SELECT Order_Priority,count(order_id) AS Count_O
 FROM superstore
 GROUP BY Order_Priority
 ORDER BY Count_O
 DESC ;
 
 --  Which products or categories had the lowest profitability?
 SELECT Category,ROUND(SUM(Profit),2) sum_P
 FROM superstore
 GROUP BY Category
 ORDER BY sum_P
 DESC;
 -- part 2
  SELECT Product_Name,ROUND(SUM(Profit),2) sum_P
 FROM superstore
 GROUP BY Product_Name
 ORDER BY sum_P
 DESC;

 --  How did discounts affect overall profitability?
 SELECT ROUND(SUM(profit),2) FROM superstore
 WHERE Discount = 1;
  SELECT ROUND(SUM(profit),2) FROM superstore
 WHERE Discount = 0
 -- giving discount affects the business negatively since
 -- the business records a loss of '411350.97' on the other hand 
 --  the business records a profit of '1875269'
 ;
 -- Which market (e.g., APAC, EU, US) generated the most sales?
 SELECT market,ROUND(SUM(sales),2) sum_P
 FROM superstore
 GROUP BY market
 ORDER BY sum_P
 DESC;
 -- Which customers benefited the most from discounts?
WITH CTE AS(
SELECT Customer_Name,count(Discount) AS count_D 
FROM superstore
GROUP BY Customer_Name
ORDER BY count_D
 )
 SELECT * FROM CTE
 WHERE count_id =(SELECT MAX(count_id) FROM CTE);
 
 