create database POWER_BI_Practice;
use POWER_BI_Practice;
Select count(*) as coun from sales;
Select Version();
create view Temp_Table as
select * from sales where customer_id<10;
select Sales_ID,Unit_Price,Discount_Rate,Gross_Sales,
Dense_rank()over(order by Gross_Sales Desc) as SalesRank
from Temp_Table;
select Sales_ID, Gross_Sales,Sales_Region from (select Sales_ID,Gross_Sales,sales_region, 
dense_rank()Over(partition by Sales_region order by Gross_Sales) as TREWN from Temp_Table) as df
 where trewn= 1;
select Order_Status,Total_Cost,Rank_no from (select Order_Status,Total_Cost,dense_rank()over(partition by order_status order by Total_Cost) as Rank_no from temp_table) as Temp where Rank_no =1;

select Order_Status,Total_Cost,rnk from (select Order_Status,Total_Cost, dense_rank()over(partition by Order_Status order by Total_Cost) as rnk from temp_table) as pf where rnk =1;

SELECT order_date,gross_sales,dense_rank()over(order by gross_sales) as rnk, SUM(gross_sales) OVER (ORDER BY gross_sales) AS running_total FROM sales order by rnk;
select order_date, gross_sales, sum(gross_sales) over(order by order_date) as running from Sales;