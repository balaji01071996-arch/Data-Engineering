use power_bi_practice;
select Customer_Name, count(*) as cnt from power_bi_practice.customers group by Customer_Name having count(*) > 1;
select sales_id, gross_sales from sales where gross_sales = (select max(Gross_Sales) from Sales where Gross_Sales < (select max(Gross_Sales) from sales));
select max(gross_sales) from Sales;
select Sales_ID, Gross_Sales, rnk from (select sales_id, gross_sales, dense_rank() over(order by gross_sales DESC) as rnk from sales) t where rnk = 2;
select Sales_ID, Sales_Region,Gross_Sales, rnk from (select sales_id,sales_region, gross_sales,dense_rank() over(order by gross_sales desc) as rnk from sales) ws where rnk = 2;
select Sales_ID, gross_sales, Sales_region, rnk from (select sales_id, gross_sales, sales_region, dense_rank() over(partition by sales_region order by gross_sales desc) as rnk from sales) we where rnk =1;