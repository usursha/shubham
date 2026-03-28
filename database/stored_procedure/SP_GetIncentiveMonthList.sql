    
--EXEC SP_GetIncentiveMonthList    
CREATE PROCEDURE SP_GetIncentiveMonthList    
AS    
BEGIN    
    SET NOCOUNT ON;    
    
    SELECT     
        ROW_NUMBER() OVER (ORDER BY sort_month) AS srno,    
        display_month    
    FROM (    
        SELECT DISTINCT     
            FORMAT([month], 'MMM yyyy') AS display_month,    
            [month] AS sort_month    
        FROM     
            ref_atmceo_monthly_incentive    
        WHERE     
            [month] IS NOT NULL    
    ) AS MonthList    
    ORDER BY sort_month;    
END 