
-- EXEC USP_GetCmTicketsRaisedCategoriesByAtmId 'nitin.waghmare','TPCN17002'  
-- sp_helptext USP_GetCmTicketsRaisedCategoriesByAtmId;  
  
CREATE OR ALTER PROCEDURE [dbo].[USP_GetCmTicketsRaisedCategoriesByAtmId]    
(                  
    @user_id VARCHAR(100),    
    @atmid VARCHAR(100)                  
)                  
AS                  
BEGIN                  
    SET NOCOUNT ON    
        
    -- Declare dynamic variables    
    DECLARE @sql NVARCHAR(MAX)    
    DECLARE @maxdate DATETIME    
    DECLARE @mindate DATETIME    
        
    -- Set dynamic date range (example: last 6 months from current date)    
    SET @maxdate = GETDATE()    
    SET @mindate = DATEADD(MONTH, -6, @maxdate)    
        
    -- Alternative: Set to specific date if needed    
    -- SET @mindate = CAST('2024-07-01' AS DATETIME)    
        
    -- Build dynamic SQL with ATM ID filter    
    SET @sql = N'    
    SELECT 1 as id,    
        COUNT(srno) AS total_open_tickets,     
        ''#E91E63'' AS todays_tickets_color    
        --@atmid_param AS atm_id    
    FROM all_open_ticket_views GOTD WITH(NOLOCK)    
    LEFT JOIN eventcode_mast EM WITH(NOLOCK)     
        ON REPLACE(LTRIM(RTRIM(EM.eventcode)), ''  '', '' '') = REPLACE(LTRIM(RTRIM(GOTD.eventcode)), ''  '', '' '')        
    JOIN atm_ce_mapping ACM WITH(NOLOCK)     
        ON ACM.atm_id = GOTD.equipmentid    
    LEFT JOIN all_close_ticket_views CO WITH(NOLOCK)     
        ON CO.ticket_number = GOTD.srno    
    WHERE cm_user_id = @user_id_param    
        AND GOTD.equipmentid = @atmid_param    
        AND CO.ticket_number IS NULL     
        AND GOTD.calltype = ''Complaint''     
        AND GOTD.calldate >= @mindate_param    
        AND GOTD.srno NOT LIKE ''%-S%'''    
        
    -- Execute dynamic SQL with parameters    
    EXEC sp_executesql @sql,     
        N'@user_id_param VARCHAR(100), @mindate_param DATETIME, @atmid_param VARCHAR(100)',    
        @user_id_param = @user_id,    
        @mindate_param = @mindate,    
        @atmid_param = @atmid    
            
END    
    
-- Example usage:    
-- EXEC [dbo].[USP_GetCmTicketsRaisedCategoriesByAtmId] @user_id = 'nitin.waghmare', @atmid = 'APCN12509'    
    
--select top 10 * from atm_ce_mapping where cm_user_id='nitin.waghmare'