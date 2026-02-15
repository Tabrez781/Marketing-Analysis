use PortfolioProject_MarketingAnalytics;

--select * from dbo.engagement_data;

--Query to Noramlize Engagement_data

Select
	EngagementID,
	ContentID,
	ProductID,
	CampaignID,
	UPPER(REPLACE(ContentType,'Socialmedia','Social Media'))AS ContentType,
	/*in above line here first replace will replace the value and the all characters will be converted into upper case*/
	LEFT(ViewsClicksCombined,CHARINDEX('-',ViewsClicksCombined) - 1) AS Views,
	/* here Charindex fill find '-' number and then left will work and will give only values before "-"*/
	Right(ViewsClicksCombined,LEN(ViewsClicksCombined) - CHARINDEX('-',ViewsClicksCombined))AS Clicks,
	/*here we will find the number where "-" is there and we are subtracting it from full lenght of char so we can get right side values after "-"*/
	Likes,

	FORMAT(CONVERT(DATE,EngagementDate),'dd.MM.yyyy') AS EngagmentDate
	-- Here first we are converting the date and then we are Formatting in 'dd.MM.yyyy' format
FROM
dbo.engagement_data
where ContentType != 'Newsletter';--this will only show the Content Type which are not NEWSLETTER

