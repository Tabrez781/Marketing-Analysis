use PortfolioProject_MarketingAnalytics;

/*select * from dbo.customer_journey;*/

--select * from products;

--query to categorize based on there prices
SELECT
	productID,  -- used to select ProductID
	ProductName,  --used to select ProductName
	Price,      --used to select price of each product 

	CASE --Case when then will help us to categories each product on basis of price on Low,medium and High
		WHEN Price<50 THEN 'Low' 
		WHEN Price between 50 and 200 THEN 'Medium'
		ELSE 'High'
	END AS Price_Category --this will give us the heading of our category
	
FROM products;