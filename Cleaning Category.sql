use PortfolioProject_MarketingAnalytics;


--Removing White Spaces from customer_reviews table
Select 
ReviewID,
CustomerID,
ProductID,
ReviewDate,
Rating,
Replace(ReviewText,' ','') as ReviewText--here Replace will replace all the white spaces between the Characters
--Why not trim? --Because trim will only remove white spaces from starting and ending of characters not from middle
from dbo.customer_reviews;