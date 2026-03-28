-- EXEC GetCreationDetails 'ID185001','2024-12-API-04486999'    
-- EXEC GetCreationDetails 'APCN77414','OPS-140125/393'    
-- EXEC GetCreationDetails 'ID185001','2024-12-API-09555134-S2';  
  
CREATE OR ALTER  PROCEDURE [dbo].[GetCreationDetailsHIMS]    
    @atmid NVARCHAR(20),    
    @ticketno NVARCHAR(50)    
AS    
BEGIN    
    SET NOCOUNT ON;    
    
    -- Output table    
    DECLARE @result TABLE (    
        srno INT,    
        atmid NVARCHAR(20),    
        ticketno NVARCHAR(50),    
        Created_By NVARCHAR(100),    
        Created_Time NVARCHAR(50)    
    );    
    
    -- Fetch from 'GetTicketDetails_Open' and join with 'GetTicketDetails_Close'    
    INSERT INTO @result (srno, atmid, ticketno, Created_By, Created_Time)    
    SELECT     
        ROW_NUMBER() OVER (ORDER BY tdo.createddate) AS srno,    
        @atmid AS atmid,    
        tdo.srno AS ticketno,  -- Assuming 'srno' is the ticket number in this context  
        'API' AS [Created_By],    
        FORMAT(tdo.createddate, 'yyyy-MM-dd HH:mm:ss.fff') AS Created_Time    
    FROM [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Open] tdo WITH (NOLOCK)    
    LEFT JOIN [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Close] tdc WITH (NOLOCK) ON tdo.srno = tdc.srno    
    WHERE tdo.srno = @ticketno;    
    
    -- Return the result    
    SELECT * FROM @result;    
END 