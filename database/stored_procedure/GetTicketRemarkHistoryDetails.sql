
-- sp_helptext  GetTicketRemarkHistoryDetails

-- exec GetTicketRemarkHistoryDetails '2025-8-OPS-01000017','BPRH291701',1,10 

--exec GetTicketRemarkHistoryDetails '2024-11-API-01767427-S10', 'APCN16344',1,10    
--exec GetTicketRemarkHistoryDetails '2025-8-ops-01000027', 'apcn03631',1,10    
   
--sp_helptext GetTicketRemarkHistoryDetails  
  
 CREATE   PROCEDURE GetTicketRemarkHistoryDetails    
    @ticketno VARCHAR(50),    
    @atmid VARCHAR(50),    
    @pagenumber INT,    
    @pagesize INT    
AS    
BEGIN    
    SET NOCOUNT ON;  
  
    DECLARE @totalRecords INT;  
    DECLARE @totalPages INT;  
  
    -- Step 1: Load data into temp table  
    SELECT *    
    INTO #ticketremarkhistory    
    FROM [172.16.15.36].[flm_crm_uat].[dbo].[getfollowup_history_details]    
    WHERE ticketno = @ticketno AND atmid = @atmid;  
  
    SELECT @totalRecords = COUNT(*) FROM #ticketremarkhistory;  
    SELECT @totalPages = CEILING(CAST(@totalRecords AS FLOAT) / @pagesize);  
  
    SELECT    
        ROW_NUMBER() OVER (ORDER BY fh.date DESC) AS srno,    
        fh.ticketno,    
        fh.atmid,    
        fh.[date],    
        fh.comments,    
        fh.remarks,    
        fh.subcalltype,    
        fh.username,    
        fh.etadatetime,    
        ISNULL(ownerinfo.dynamic_owner, ownerinfo.owner) AS owner,    
        fh.customerremark AS customer_remark,    
        td.vendor,    
        @totalRecords AS total_records,    
        @pagenumber AS current_page,    
        @pagesize AS page_size,    
        @totalPages AS total_pages    
    FROM #ticketremarkhistory fh    
    OUTER APPLY (    
        SELECT     
            bc.broad_category AS dynamic_owner,    
            CASE    
                WHEN fh.subcalltype IN ('hd;pending', 'hd;pending;') THEN 'pending for dispatch'    
                ELSE bc.broad_category    
            END AS owner    
        FROM sub_call_type sct    
        INNER JOIN broad_category bc     
            ON sct.broad_category_id = bc.broad_category_id    
        WHERE sct.owner_name = fh.subcalltype    
    ) ownerinfo    
    OUTER APPLY (    
        SELECT TOP 1 vendor    
        FROM [172.16.15.36].[flm_crm_uat].[dbo].[getticketdetails_all]    
        WHERE RTRIM(LTRIM(srno)) = RTRIM(LTRIM(fh.ticketno))    
        ORDER BY srno    
    ) td    
    ORDER BY fh.date DESC    
    OFFSET (@pagenumber - 1) * @pagesize ROWS    
    FETCH NEXT @pagesize ROWS ONLY;  
  
    -- Optional: DROP TABLE  
    -- DROP TABLE #ticketremarkhistory;  
END  
   
    
     