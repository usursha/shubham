  
CREATE   PROCEDURE usp_get_tickets_hims_forCm_ticketDetails   
(  
    @cm_user_id VARCHAR(50),  
    @pageSize INT = 10,  
    @pageNumber INT = 1,  
    @searchText VARCHAR(100) = NULL,  
    @Atmid VARCHAR(50) = NULL,  
    @sort VARCHAR(50) = NULL,  
    @Category VARCHAR(100) = NULL,  
    @owner VARCHAR(100) = NULL,  
    @Subcalltype VARCHAR(100) = NULL,  
    @status VARCHAR(100) = NULL,  
    @vendor VARCHAR(100) = NULL,  
      
    -- Ticket Aging Parameters  
    @ticket_Aging_Hr VARCHAR(50) = NULL,           -- '1-4 days', '4-8 hrs', etc.  
    @ticket_Aging_Hr_from VARCHAR(10) = NULL,      -- '16:00' (time format)  
    @ticket_Aging_Hr_to VARCHAR(10) = NULL,        -- '18:00' (time format)  
    @ticket_Aging_day VARCHAR(50) = NULL,          -- 'Today', 'This Week', etc.  
    @ticket_Aging_day_start VARCHAR(20) = NULL,    -- 'yyyy-mm-dd'  
    @ticket_Aging_day_end VARCHAR(20) = NULL,      -- 'yyyy-mm-dd'  
      
    -- Creation Date Parameters  
    @CreationDate VARCHAR(100) = NULL,             -- 'Today', 'This Week', etc.  
    @CreationDate_from VARCHAR(20) = NULL,         -- 'yyyy-mm-dd'  
    @CreationDate_to VARCHAR(20) = NULL            -- 'yyyy-mm-dd'  
)  
AS  
BEGIN  
    SET NOCOUNT ON;  
      
    DECLARE @sql NVARCHAR(MAX);  
    DECLARE @whereClause NVARCHAR(MAX) = '';  
    DECLARE @orderClause NVARCHAR(MAX) = ' ORDER BY priority_order ASC, createddate DESC';  
    DECLARE @offset INT = (@pageNumber - 1) * @pageSize;  
    DECLARE @currentDate DATETIME = GETDATE();  
  
    -- Build WHERE clause for ATM ID filter  
    IF @Atmid IS NOT NULL AND @Atmid != ''  
        SET @whereClause += ' AND LTRIM(RTRIM(equipmentid)) = ''' + @Atmid + '''';  
  
    -- Build WHERE clause for search text  
    IF @searchText IS NOT NULL AND @searchText != ''  
        SET @whereClause += ' AND (srno LIKE ''%' + @searchText + '%'' OR customer LIKE ''%' + @searchText + '%'' OR equipmentid LIKE ''%' + @searchText + '%'')';  
  
    -- Build WHERE clause for Category filter  
    IF @Category IS NOT NULL AND @Category != ''  
        SET @whereClause += ' AND EXISTS (SELECT 1 FROM eventcode_mast em WHERE em.subcalltype = CombinedTickets.subcalltype AND em.eventgroup = ''' + @Category + ''')';  
  
    -- Build WHERE clause for Owner filter  
    IF @owner IS NOT NULL AND @owner != ''  
        SET @whereClause += ' AND owner = ''' + @owner + '''';  
  
    -- Build WHERE clause for Subcalltype filter  
    IF @Subcalltype IS NOT NULL AND @Subcalltype != ''  
        SET @whereClause += ' AND subcalltype = ''' + @Subcalltype + '''';  
  
    -- Build WHERE clause for Vendor filter  
    IF @vendor IS NOT NULL AND @vendor != ''  
        SET @whereClause += ' AND vendor = ''' + @vendor + '''';  
  
    -- Build WHERE clause for Status filter  
    IF @status IS NOT NULL AND @status != ''  
    BEGIN  
        IF @status = 'Flagged'  
            SET @whereClause += ' AND EXISTS (SELECT 1 FROM ticket_flag_status tfs WHERE LTRIM(RTRIM(tfs.ticket_number)) = LTRIM(RTRIM(CombinedTickets.srno)))';  
        ELSE IF @status = 'Eta Expired'  
            SET @whereClause += ' AND etadatetime < ''' + CONVERT(VARCHAR(23), @currentDate, 121) + '''';  
        ELSE IF @status = 'Delayed By'  
            SET @whereClause += ' AND completiondatewithtime > DATEADD(day, 1, createddate)';  
    END;  
  
    -- ================== TICKET AGING FILTERS ==================  
      
    -- Ticket Aging Hour-based filter  
    IF @ticket_Aging_Hr IS NOT NULL AND @ticket_Aging_Hr != ''  
    BEGIN  
        IF @ticket_Aging_Hr = '1-4 days'  
            SET @whereClause += ' AND DATEDIFF(day, createddate, ISNULL(completiondatewithtime, GETDATE())) BETWEEN 1 AND 4';  
        ELSE IF @ticket_Aging_Hr = '4-8 hrs'  
            SET @whereClause += ' AND DATEDIFF(hour, createddate, ISNULL(completiondatewithtime, GETDATE())) BETWEEN 4 AND 8';  
        ELSE IF @ticket_Aging_Hr = '8-12 days'  
            SET @whereClause += ' AND DATEDIFF(day, createddate, ISNULL(completiondatewithtime, GETDATE())) BETWEEN 8 AND 12';  
     ELSE IF @ticket_Aging_Hr = '12-16 days'  
            SET @whereClause += ' AND DATEDIFF(day, createddate, ISNULL(completiondatewithtime, GETDATE())) BETWEEN 12 AND 16';  
        ELSE IF @ticket_Aging_Hr = '16-24 hrs'  
            SET @whereClause += ' AND DATEDIFF(hour, createddate, ISNULL(completiondatewithtime, GETDATE())) BETWEEN 16 AND 24';  
    END;  
  
    -- Ticket Aging Time Range filter (from - to hours)  
    IF @ticket_Aging_Hr_from IS NOT NULL AND @ticket_Aging_Hr_to IS NOT NULL   
       AND @ticket_Aging_Hr_from != '' AND @ticket_Aging_Hr_to != ''  
    BEGIN  
        DECLARE @fromHour INT = CAST(SUBSTRING(@ticket_Aging_Hr_from, 1, CHARINDEX(':', @ticket_Aging_Hr_from) - 1) AS INT);  
        DECLARE @toHour INT = CAST(SUBSTRING(@ticket_Aging_Hr_to, 1, CHARINDEX(':', @ticket_Aging_Hr_to) - 1) AS INT);  
          
        SET @whereClause += ' AND DATEDIFF(hour, createddate, ISNULL(completiondatewithtime, GETDATE())) BETWEEN ' +   
                           CAST(@fromHour AS VARCHAR(10)) + ' AND ' + CAST(@toHour AS VARCHAR(10));  
    END;  
  
    -- Ticket Aging Day-based filter (predefined periods)  
    IF @ticket_Aging_day IS NOT NULL AND @ticket_Aging_day != ''  
    BEGIN  
        IF @ticket_Aging_day = 'Today'  
            SET @whereClause += ' AND DATEDIFF(day, createddate, ISNULL(completiondatewithtime, GETDATE())) = 0';  
        ELSE IF @ticket_Aging_day = 'This Week'  
            SET @whereClause += ' AND DATEDIFF(day, createddate, ISNULL(completiondatewithtime, GETDATE())) BETWEEN 0 AND 7';  
        ELSE IF @ticket_Aging_day = 'This Month'  
            SET @whereClause += ' AND DATEDIFF(day, createddate, ISNULL(completiondatewithtime, GETDATE())) BETWEEN 0 AND 30';  
        ELSE IF @ticket_Aging_day = 'Last 30 days'  
            SET @whereClause += ' AND DATEDIFF(day, createddate, ISNULL(completiondatewithtime, GETDATE())) BETWEEN 0 AND 30';  
        ELSE IF @ticket_Aging_day = 'Last 90 days'  
            SET @whereClause += ' AND DATEDIFF(day, createddate, ISNULL(completiondatewithtime, GETDATE())) BETWEEN 0 AND 90';  
    END;  
  
    -- Ticket Aging Custom Date Range filter  
    -- Filter tickets where BOTH createddate and completiondatewithtime fall within the specified date range  
    IF @ticket_Aging_day_start IS NOT NULL AND @ticket_Aging_day_end IS NOT NULL   
       AND @ticket_Aging_day_start != '' AND @ticket_Aging_day_end != ''  
    BEGIN  
        SET @whereClause += ' AND CAST(createddate AS DATE) >= ''' + @ticket_Aging_day_start + ''' AND CAST(ISNULL(completiondatewithtime, GETDATE()) AS DATE) <= ''' + @ticket_Aging_day_end + '''';  
    END;  
  
    -- ================== CREATION DATE FILTERS ==================  
      
    -- Creation Date predefined periods  
    IF @CreationDate IS NOT NULL AND @CreationDate != ''  
    BEGIN  
        IF @CreationDate = 'Today'  
            SET @whereClause += ' AND CAST(createddate AS DATE) = CAST(''' + CONVERT(VARCHAR(10), @currentDate, 121) + ''' AS DATE)';  
        ELSE IF @CreationDate = 'This Week'  
            SET @whereClause += ' AND createddate >= DATEADD(week, DATEDIFF(week, 0, ''' + CONVERT(VARCHAR(23), @currentDate, 121) + '''), 0)';  
        ELSE IF @CreationDate = 'This Month'  
            SET @whereClause += ' AND createddate >= DATEADD(month, DATEDIFF(month, 0, ''' + CONVERT(VARCHAR(23), @currentDate, 121) + '''), 0)';  
        ELSE IF @CreationDate = 'Last 30 days'  
            SET @whereClause += ' AND createddate >= DATEADD(day, -30, ''' + CONVERT(VARCHAR(23), @currentDate, 121) + ''')';  
        ELSE IF @CreationDate = 'Last 90 days'  
            SET @whereClause += ' AND createddate >= DATEADD(day, -90, ''' + CONVERT(VARCHAR(23), @currentDate, 121) + ''')';  
    END;  
  
    -- Creation Date Custom Range filter  
    IF @CreationDate_from IS NOT NULL AND @CreationDate_to IS NOT NULL   
       AND @CreationDate_from != '' AND @CreationDate_to != ''  
    BEGIN  
        SET @whereClause += ' AND CAST(createddate AS DATE) BETWEEN ''' + @CreationDate_from + ''' AND ''' + @CreationDate_to + '''';  
    END;  
  
    -- Build ORDER BY clause for Sorting  
    IF @sort IS NOT NULL AND @sort != ''  
    BEGIN  
        IF @sort = 'Date(newest to oldest)'  
            SET @orderClause = ' ORDER BY priority_order ASC, createddate DESC';  
        ELSE IF @sort = 'Date(oldest to newest)'  
            SET @orderClause = ' ORDER BY priority_order ASC, createddate ASC';  
        ELSE IF @sort = 'Due(High to low)'  
            SET @orderClause = ' ORDER BY priority_order ASC, etadatetime DESC';  
        ELSE IF @sort = 'Due(Low to high)'  
            SET @orderClause = ' ORDER BY priority_order ASC, etadatetime ASC';  
    END;  
  
    -- Build dynamic SQL  
    SET @sql = '  
    -- Get Open Tickets  
    SELECT * INTO #open_tickets FROM [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Open] WHERE equipmentid IS NOT NULL;  
      
    -- Get Close Tickets    
    SELECT * INTO #close_tickets FROM [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Close] WHERE equipmentid IS NOT NULL;  
  
    -- Combine tickets with priority (close table takes priority for duplicates)  
    WITH CombinedTickets AS (  
        SELECT   
            srno, customer, equipmentid, model, atmcategory, atmclassification,  
            calldate, createddate, calltype, subcalltype, completiondatewithtime,  
            downtimeinmins, vendor, servicecode, diagnosis, eventcode, helpdeskname,  
            lastallocatedtime, lastcomment, lastactivity, status, substatus, ro,  
            site, address, city, locationname, state, nextfollowup, etadatetime,  
            owner, customerRemark AS customer_remark, ''close'' AS ticket_source, 1 AS priority_order  
        FROM #close_tickets  
        WHERE EXISTS (  
            SELECT 1 FROM atm_master am  
            JOIN atm_ce_mapping acm ON LTRIM(RTRIM(CAST(acm.atm_id AS VARCHAR(50)))) = LTRIM(RTRIM(am.atm_code))  
            JOIN user_master um ON um.username = acm.cm_user_id  
            WHERE um.username = ''' + @cm_user_id + '''  
            AND LTRIM(RTRIM(#close_tickets.equipmentid)) = LTRIM(RTRIM(am.atm_code))  
        )  
          
        UNION ALL  
          
        SELECT   
            srno, customer, equipmentid, model, atmcategory, atmclassification,  
            calldate, createddate, calltype, subcalltype, completiondatewithtime,  
            downtimeinmins, vendor, servicecode, diagnosis, eventcode, helpdeskname,  
            lastallocatedtime, lastcomment, lastactivity, status, substatus, ro,  
            site, address, city, locationname, state, nextfollowup, etadatetime,  
            owner, customerRemark AS customer_remark, ''open'' AS ticket_source, 2 AS priority_order  
        FROM #open_tickets  
        WHERE EXISTS (  
            SELECT 1 FROM atm_master am  
            JOIN atm_ce_mapping acm ON LTRIM(RTRIM(CAST(acm.atm_id AS VARCHAR(50)))) = LTRIM(RTRIM(am.atm_code))  
            JOIN user_master um ON um.username = acm.cm_user_id  
            WHERE um.username = ''' + @cm_user_id + '''  
            AND LTRIM(RTRIM(#open_tickets.equipmentid)) = LTRIM(RTRIM(am.atm_code))  
        )  
        AND NOT EXISTS (  
            SELECT 1 FROM #close_tickets ct   
            WHERE LTRIM(RTRIM(ct.srno)) = LTRIM(RTRIM(#open_tickets.srno))  
        )  
    ),  
    FilteredTickets AS (  
        SELECT   
            *,  
            CASE   
                WHEN downtimeinmins >= 60 THEN   
                    CAST(downtimeinmins / 60 AS VARCHAR(10)) + '' hrs '' +   
                    CAST(downtimeinmins % 60 AS VARCHAR(10)) + '' mins''  
                ELSE   
                    CAST(downtimeinmins AS VARCHAR(10)) + '' mins''  
            END AS formatted_downtime,  
            DATEDIFF(day, createddate, GETDATE()) AS ageing_days,  
            ''down'' AS atm_status  
        FROM CombinedTickets  
        WHERE 1=1 ' + @whereClause + '  
    ),  
    TicketDataWithRowNumbers AS (  
        SELECT   
            ROW_NUMBER() OVER (' + @orderClause + ') AS rno,  
            ft.*,  
            acm.ce_user_id AS ce_user_id,  
            CASE   
                WHEN tfs.flag_status IS NULL THEN ''pending''  
                WHEN tfs.flag_status = 1 THEN ''flagged''  
                WHEN tfs.flag_status = 0 THEN ''normal''  
                ELSE CAST(tfs.flag_status AS VARCHAR(10))  
            END AS flag_status  
        FROM FilteredTickets ft  
        INNER JOIN atm_master am ON LTRIM(RTRIM(ft.equipmentid)) = LTRIM(RTRIM(am.atm_code))  
        INNER JOIN atm_ce_mapping acm ON LTRIM(RTRIM(CAST(acm.atm_id AS VARCHAR(50)))) = LTRIM(RTRIM(am.atm_code))  
        INNER JOIN user_master um ON um.username = acm.cm_user_id  
        LEFT JOIN ticket_flag_status tfs ON LTRIM(RTRIM(ft.srno)) = LTRIM(RTRIM(tfs.ticket_number))  
        WHERE um.username = ''' + @cm_user_id + '''  
    )  
      
    SELECT   
        *,  
        (SELECT COUNT(*) FROM TicketDataWithRowNumbers) AS total_records,  
        ' + CAST(@pageNumber AS VARCHAR) + ' AS current_page,  
        ' + CAST(@pageSize AS VARCHAR) + ' AS page_size,  
        CAST(CEILING(CAST((SELECT COUNT(*) FROM TicketDataWithRowNumbers) AS FLOAT) / ' + CAST(@pageSize AS VARCHAR) + ') AS INT) AS total_pages  
    FROM TicketDataWithRowNumbers  
    WHERE rno > ' + CAST(@offset AS VARCHAR) + ' AND rno <= ' + CAST(@offset + @pageSize AS VARCHAR) + ';  
  
    DROP TABLE #open_tickets;  
    DROP TABLE #close_tickets;';  
  
    EXEC sp_executesql @sql;  
END;  