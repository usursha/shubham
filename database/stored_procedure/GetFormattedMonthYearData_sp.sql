CREATE PROCEDURE GetFormattedMonthYearData  
AS  
BEGIN  
    -- Return the first (lowest ID) row per unique formatted month  
    SELECT  
        MIN(atmceo_monthly_incentive_id) AS atmceo_monthly_incentive_id,  
        FORMAT(month, 'MMM yyyy') AS monthyear  
    FROM  
        ref_atmceo_monthly_incentive  
    WHERE  
        month IS NOT NULL  
    GROUP BY  
        FORMAT(month, 'MMM yyyy')  
    ORDER BY  
        MIN(month) desc; -- Optional: ensures chronological ordering  
END;