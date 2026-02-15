use PortfolioProject_MarketingAnalytics;
--select * from dbo.customer_journey;


-- CTE For Checking Duplicate Records
With DuplicateRecords AS (
	Select 
		JourneyID,
		CustomerID,
		ProductID,
		VisitDate,
		Stage,
		Action,
		Duration,
		--windows function
		ROW_NUMBER() --This Will Assign rownumbers to each record
		OVER(
		PARTITION BY CustomerID,ProductID,VisitDate,Stage,Action-- Partition by helps by to group rows on basis of select columns
		ORDER BY JourneyID) AS ROW_NUM from dbo.customer_journey)-- Order by arrange the data based on JOURNEYID in ASC order

select * from DuplicateRecords
where row_num>1     -- will help to Check the duplicate records
order by JourneyID;




-- using Subquery to get only unique records and assigning avg values in null
select JourneyID,
	   CustomerID,
	   ProductID,
	   VisitDate,
	   Stage,
	   Action,
	   COALESCE(Duration,Avg_Duration) As Duration --Coalesce will replace the null value with avg duration
FROM
(
select JourneyID,
	   CustomerID,
	   ProductID,
	   VisitDate,
	   UPPER(Stage) AS Stage,
	   Action,
	   Duration,
	   AVG(Duration) OVER(PARTITION BY VisitDate)as Avg_Duration,
	   ROW_NUMBER() OVER(
	   PARTITION BY CustomerID,ProductID,VisitDate,UPPER(Stage),Action
	   ORDER BY JourneyID)AS ROW_NUM

from dbo.customer_journey) AS SUBQUERY
Where 

ROW_NUM=1 
ORDER BY JourneyID;