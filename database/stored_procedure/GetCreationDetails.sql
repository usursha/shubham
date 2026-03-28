  
-- EXEC GetCreationDetails 'APCN32308','2024-12-API-04486999'  
-- EXEC GetCreationDetails 'APCN77414','OPS-140125/393'  
-- EXEC GetCreationDetails 'BPRH291701','2025-6-API-06670259-S1';

CREATE OR ALTER PROCEDURE [dbo].[GetCreationDetails]  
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
  
    IF LEFT(@ticketno, 3) = 'OPS'  
    BEGIN  
        -- Fetch from the 'task' table for tickets starting with 'OPS'  
        INSERT INTO @result (srno, atmid, ticketno, Created_By, Created_Time)  
        SELECT   
            ROW_NUMBER() OVER (ORDER BY checker_time) AS srno,  
            @atmid AS atmid,  
            @ticketno AS ticket_number,  
            username AS Created_By,  
            FORMAT(checker_time, 'yyyy-MM-dd HH:mm:ss.fff') AS Created_Time  
        FROM task WITH (NOLOCK)  
        WHERE ref_no = @ticketno;  
    END 
	ELSE IF @ticketno LIKE '%OPS%'
	BEGIN    
        INSERT INTO @result (srno, atmid, ticketno, Created_By, Created_Time)  
        SELECT   
            ROW_NUMBER() OVER (ORDER BY checker_time) AS srno,  
            @atmid AS atmid,  
            @ticketno AS ticket_number,  
            username AS Created_By,  
            FORMAT(checker_time, 'yyyy-MM-dd HH:mm:ss.fff') AS Created_Time  
        FROM task WITH (NOLOCK)  
        WHERE ref_no = @ticketno;  
    END 
	
    ELSE  
    BEGIN  
       
        INSERT INTO @result (srno, atmid, ticketno, Created_By, Created_Time)  
        SELECT   
            ROW_NUMBER() OVER (ORDER BY ot.createddate) AS srno,  
            @atmid AS atmid,  
            @ticketno AS ticket_number,  
            'API' AS [Created_By],  
            FORMAT(ot.createddate, 'yyyy-MM-dd HH:mm:ss.fff') AS Created_Time  
        FROM all_open_ticket_views ot WITH (NOLOCK)  
        LEFT JOIN GetTicketDetails_Close tc WITH (NOLOCK) ON ot.srno = tc.srno  -- Adjust the join condition as necessary
        WHERE ot.srno = @ticketno;  
    END  
  
    -- Return the result  
    SELECT * FROM @result;  
END  

  