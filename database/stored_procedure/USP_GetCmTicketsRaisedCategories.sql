
-- sp_helptext USP_GetCmTicketsRaisedCategories;
-- EXEC USP_GetCmTicketsRaisedCategories 'nitin.waghmare';

CREATE OR ALTER PROCEDURE [dbo].[USP_GetCmTicketsRaisedCategories]    
(                  
    @user_id VARCHAR(100)                  
)                  
AS                  
BEGIN                  
    SET NOCOUNT ON    
          
    DECLARE @sql NVARCHAR(MAX)    
    DECLARE @maxdate DATETIME    
    DECLARE @mindate DATETIME    
        
     
    SET @maxdate = GETDATE()    
    SET @mindate = DATEADD(MONTH, -6, @maxdate)    
        
    -- Alternative: Set to specific date if needed    
    -- SET @mindate = CAST('2024-07-01' AS DATETIME)    
        
    -- Build dynamic SQL    
    SET @sql = N'    
    SELECT 1 as id,    
 COUNT(srno) AS total_open_tickets,     
 ''#E91E63'' AS todays_tickets_color    
    FROM all_open_ticket_views GOTD WITH(NOLOCK) 
 -- FROM get_open_ticket_data GOTD WITH(NOLOCK) 
    LEFT JOIN eventcode_mast EM WITH(NOLOCK)     
        ON REPLACE(LTRIM(RTRIM(EM.eventcode)), ''  '', '' '') = REPLACE(LTRIM(RTRIM(GOTD.eventcode)), ''  '', '' '')        
    JOIN atm_ce_mapping ACM WITH(NOLOCK)     
        ON ACM.atm_id = GOTD.equipmentid    
   LEFT JOIN all_close_ticket_views CO WITH(NOLOCK) 
  -- LEFT JOIN closure_ops CO WITH(NOLOCK) 
        ON CO.ticket_number = GOTD.srno    
    WHERE cm_user_id = @user_id_param    
        AND CO.ticket_number IS NULL     
        AND GOTD.calltype = ''Complaint''   
    
        AND GOTD.calldate >= @mindate_param    
        AND GOTD.srno NOT LIKE ''%-S%'''   
    
    
        
    -- Execute dynamic SQL with parameters    
    EXEC sp_executesql @sql,     
        N'@user_id_param VARCHAR(100), @mindate_param DATETIME',    
        @user_id_param = @user_id,    
        @mindate_param = @mindate    
            
END    