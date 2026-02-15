use PortfolioProject_MarketingAnalytics;
select * from dbo.customers;
--select * from dbo.geography;

-- SQl Statment to join and get enriched data from Dim_Customer and Dim_Geography

Select 
	c.CustomerID, 
	c.CustomerName,
	c.Email,
	c.Age,
	c.gender,
	g.Country,
	g.City
from
	dbo.customers as c --here c is used as Alias name for Customers table
	left join        --left join will give all values from customers table and common column  from geography table
	dbo.geography as g -- here g is used as Alias name for Geography table
on
	c.GeographyID = g.GeographyID ;-- here i am using Geography ID to join the table as it is common in both tables