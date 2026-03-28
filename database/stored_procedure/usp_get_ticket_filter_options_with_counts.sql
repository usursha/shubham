  
CREATE or alter  PROCEDURE usp_get_ticket_filter_options_with_counts  
(  
    @cm_user_id VARCHAR(50),  
    @Atmid VARCHAR(50) = NULL  
)  
AS  
BEGIN  
    SET NOCOUNT ON;  
      
    DECLARE @currentDate DATETIME = GETDATE();  
  
    -- Get Open Tickets for the CM user  
    SELECT * INTO #open_tickets   
    FROM [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Open]   
    WHERE equipmentid IS NOT NULL  
    AND EXISTS (  
        SELECT 1 FROM atm_master am  
        JOIN atm_ce_mapping acm ON LTRIM(RTRIM(CAST(acm.atm_id AS VARCHAR(50)))) = LTRIM(RTRIM(am.atm_code))  
        JOIN user_master um ON um.username = acm.cm_user_id  
        WHERE um.username = @cm_user_id  
        AND LTRIM(RTRIM(equipmentid)) = LTRIM(RTRIM(am.atm_code))  
    )  
    AND (@Atmid IS NULL OR @Atmid = '' OR LTRIM(RTRIM(equipmentid)) = LTRIM(RTRIM(@Atmid)));  
      
    -- Get Close Tickets for the CM user  
    SELECT * INTO #close_tickets   
    FROM [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Close]   
    WHERE equipmentid IS NOT NULL  
    AND EXISTS (  
        SELECT 1 FROM atm_master am  
        JOIN atm_ce_mapping acm ON LTRIM(RTRIM(CAST(acm.atm_id AS VARCHAR(50)))) = LTRIM(RTRIM(am.atm_code))  
        JOIN user_master um ON um.username = acm.cm_user_id  
        WHERE um.username = @cm_user_id  
        AND LTRIM(RTRIM(equipmentid)) = LTRIM(RTRIM(am.atm_code))  
    )  
    AND (@Atmid IS NULL OR @Atmid = '' OR LTRIM(RTRIM(equipmentid)) = LTRIM(RTRIM(@Atmid)));  
  
    -- Combine all tickets (prioritize close tickets for duplicates)  
    SELECT   
        srno, customer, equipmentid, model, atmcategory, atmclassification,  
        calldate, createddate, calltype, subcalltype, completiondatewithtime,  
        downtimeinmins, vendor, servicecode, diagnosis, eventcode, helpdeskname,  
        lastallocatedtime, lastcomment, lastactivity, status, substatus, ro,  
        site, address, city, locationname, state, nextfollowup, etadatetime,  
        owner, customerRemark AS customer_remark, 'close' AS ticket_source, 1 AS priority_order,  
        'Down' AS atm_status  -- Static declaration of atm_status as 'Down'  
    INTO #CombinedTickets  
    FROM #close_tickets  
      
    UNION ALL  
      
    SELECT   
        srno, customer, equipmentid, model, atmcategory, atmclassification,  
        calldate, createddate, calltype, subcalltype, completiondatewithtime,  
        downtimeinmins, vendor, servicecode, diagnosis, eventcode, helpdeskname,  
        lastallocatedtime, lastcomment, lastactivity, status, substatus, ro,  
        site, address, city, locationname, state, nextfollowup, etadatetime,  
        owner, customerRemark AS customer_remark, 'open' AS ticket_source, 2 AS priority_order,  
        'Down' AS atm_status  -- Static declaration of atm_status as 'Down'  
    FROM #open_tickets  
    WHERE NOT EXISTS (  
        SELECT 1 FROM #close_tickets ct   
        WHERE LTRIM(RTRIM(ct.srno)) = LTRIM(RTRIM(#open_tickets.srno))  
    );  
  
    -- RESULT SET 1: Sort Options  
    SELECT   
        Sort_id,  
        Sort_name  
    FROM (  
        VALUES   
            --(1, 'Relevance'),  
            (1, 'Date(newest to oldest)'),  
            (2, 'Date(oldest to newest)'),  
            (3, 'Due(High to low)'),  
            (4, 'Due(Low to high)')  
    ) AS SortOptions(Sort_id, Sort_name)  
    ORDER BY Sort_id;  
  
    -- RESULT SET 2: Ticket Type Options  
    SELECT   
        TicketType_id,  
        TicketType_name,  
        TicketType_count  
    FROM (  
        SELECT   
            1 AS TicketType_id,  
            'All' AS TicketType_name,  
            (SELECT COUNT(*) FROM #CombinedTickets) AS TicketType_count  
        UNION ALL  
        SELECT   
            2 AS TicketType_id,  
            'Down' AS TicketType_name,  
            (SELECT COUNT(*) FROM #CombinedTickets WHERE atm_status = 'down') AS TicketType_count  
        UNION ALL  
        SELECT   
            3 AS TicketType_id,  
            'Site Visit' AS TicketType_name,  
            (SELECT COUNT(*) FROM #CombinedTickets WHERE subcalltype LIKE '%site%' OR subcalltype LIKE '%visit%') AS TicketType_count  
        UNION ALL  
        SELECT   
            4 AS TicketType_id,  
            'Incident' AS TicketType_name,  
            (SELECT COUNT(*) FROM #CombinedTickets WHERE calltype LIKE '%incident%' OR subcalltype LIKE '%incident%') AS TicketType_count  
        UNION ALL  
        SELECT   
            5 AS TicketType_id,  
            'Adhoc' AS TicketType_name,  
            (SELECT COUNT(*) FROM #CombinedTickets WHERE subcalltype LIKE '%adhoc%' OR calltype LIKE '%adhoc%') AS TicketType_count  
    ) TicketTypeData  
    ORDER BY TicketType_id;  
  
    -- RESULT SET 3: Category Options (Fixed - Using eventcode from tickets to join with eventcode_mast)  
    -- Ensure all required eventgroups are returned, even with 0 count  
    WITH RequiredCategories AS (  
        SELECT 'Cash' AS eventgroup, 1 AS sort_order  
        UNION ALL SELECT 'Communication', 2  
        UNION ALL SELECT 'Hardware Fault', 3  
        UNION ALL SELECT 'No Transaction', 4  
        UNION ALL SELECT 'Supervisory', 5  
    ),  
    CategoryCounts AS (  
        SELECT   
            em.eventgroup,  
            COUNT(ct.srno) AS ticket_count  
        FROM RequiredCategories rc  
        LEFT JOIN eventcode_mast em ON em.eventgroup = rc.eventgroup  
        LEFT JOIN #CombinedTickets ct ON LTRIM(RTRIM(em.eventcode)) = LTRIM(RTRIM(ct.eventcode))  
        GROUP BY em.eventgroup, rc.sort_order, rc.eventgroup  
    )  
    SELECT   
        ROW_NUMBER() OVER (ORDER BY   
            CASE   
                WHEN cc.ticket_count = 0 THEN 1   
                ELSE 0   
            END,   
            cc.ticket_count DESC  
        ) AS Category_id,  
        ISNULL(cc.eventgroup, 'Unknown') AS Category_name,  
        ISNULL(cc.ticket_count, 0) AS Category_count  
    FROM CategoryCounts cc  
    ORDER BY   
        CASE   
            WHEN cc.ticket_count = 0 THEN 1   
            ELSE 0   
        END,   
        cc.ticket_count DESC;  
  
    -- RESULT SET 4: SubCallType Options  
    SELECT   
        ROW_NUMBER() OVER (ORDER BY COUNT(*) DESC) AS SubCallType_id,  
        ISNULL(subcalltype, 'Unknown') AS SubCallType_name,  
        COUNT(*) AS SubCallType_count  
    FROM #CombinedTickets  
    WHERE subcalltype IS NOT NULL AND LTRIM(RTRIM(subcalltype)) != ''  
    GROUP BY subcalltype  
    ORDER BY SubCallType_count DESC;  
  
    -- RESULT SET 5: Status Options  
    SELECT   
        Status_id,  
        Status_name,  
        Status_count  
    FROM (  
        SELECT   
            1 AS Status_id,  
            'Flagged' AS Status_name,  
            (SELECT COUNT(DISTINCT ct.srno)   
             FROM #CombinedTickets ct  
             INNER JOIN ticket_flag_status tfs ON LTRIM(RTRIM(tfs.ticket_number)) = LTRIM(RTRIM(ct.srno))  
             WHERE tfs.flag_status = 1) AS Status_count  
        UNION ALL  
        SELECT   
            2 AS Status_id,  
            'Eta Expired' AS Status_name,  
            (SELECT COUNT(*)   
             FROM #CombinedTickets ct  
             WHERE ct.etadatetime < @currentDate AND ct.etadatetime IS NOT NULL) AS Status_count  
        UNION ALL  
        SELECT   
            3 AS Status_id,  
            'Delayed By' AS Status_name,  
            (SELECT COUNT(*)   
             FROM #CombinedTickets ct  
             WHERE ct.completiondatewithtime > DATEADD(day, 1, ct.createddate)   
             AND ct.completiondatewithtime IS NOT NULL) AS Status_count  
    ) StatusData  
    ORDER BY Status_id;  
  
    -- RESULT SET 6: Ticket Aging Options  
  -- RESULT SET 6: Ticket Aging Options (Hour-based - Image 1)  
    SELECT   
     TicketAging_hr_id,  
     TicketAging_hr_name,  
     TicketAging_hr_count  
    FROM (  
     SELECT   
      1 AS TicketAging_hr_id,  
      'All' AS TicketAging_hr_name,  
      (SELECT COUNT(*) FROM #CombinedTickets) AS TicketAging_hr_count  
     UNION ALL  
     SELECT   
      2 AS TicketAging_hr_id,  
      '1-06 hrs' AS TicketAging_hr_name,  
      (SELECT COUNT(*) FROM #CombinedTickets ct   
       WHERE DATEDIFF(hour, ct.createddate, ISNULL(ct.completiondatewithtime, @currentDate)) BETWEEN 1 AND 6) AS TicketAging_hr_count  
     UNION ALL  
     SELECT   
      3 AS TicketAging_hr_id,  
      '6-12 hrs' AS TicketAging_hr_name,  
      (SELECT COUNT(*) FROM #CombinedTickets ct   
       WHERE DATEDIFF(hour, ct.createddate, ISNULL(ct.completiondatewithtime, @currentDate)) BETWEEN 6 AND 12) AS TicketAging_hr_count  
     UNION ALL  
     SELECT   
      4 AS TicketAging_hr_id,  
      '12-18 hrs' AS TicketAging_hr_name,  
      (SELECT COUNT(*) FROM #CombinedTickets ct   
       WHERE DATEDIFF(hour, ct.createddate, ISNULL(ct.completiondatewithtime, @currentDate)) BETWEEN 12 AND 18) AS TicketAging_hr_count  
     UNION ALL  
     SELECT   
      5 AS TicketAging_hr_id,  
      '18-24 hrs' AS TicketAging_hr_name,  
      (SELECT COUNT(*) FROM #CombinedTickets ct   
       WHERE DATEDIFF(hour, ct.createddate, ISNULL(ct.completiondatewithtime, @currentDate)) BETWEEN 18 AND 24) AS TicketAging_hr_count  
     UNION ALL  
     SELECT   
      6 AS TicketAging_hr_id,  
      'Time Range' AS TicketAging_hr_name,  
      0 AS TicketAging_hr_count  
    ) AgingData  
    ORDER BY TicketAging_hr_id;  
  
    -- RESULT SET 7: Ticket Aging Options (Day-based - Image 2)  
    SELECT   
     TicketAging_days_id,  
     TicketAging_days_name,  
     TicketAging_days_count  
    FROM (  
     SELECT   
      1 AS TicketAging_days_id,  
      'All' AS TicketAging_days_name,  
      (SELECT COUNT(*) FROM #CombinedTickets) AS TicketAging_days_count  
     UNION ALL  
     SELECT   
      2 AS TicketAging_days_id,  
      '1-4 days' AS TicketAging_days_name,  
      (SELECT COUNT(*) FROM #CombinedTickets ct   
       WHERE DATEDIFF(day, ct.createddate, ISNULL(ct.completiondatewithtime, @currentDate)) BETWEEN 1 AND 4) AS TicketAging_days_count  
     UNION ALL  
     SELECT   
      3 AS TicketAging_days_id,  
      '4-8 days' AS TicketAging_days_name,  
      (SELECT COUNT(*) FROM #CombinedTickets ct   
       WHERE DATEDIFF(day, ct.createddate, ISNULL(ct.completiondatewithtime, @currentDate)) BETWEEN 4 AND 8) AS TicketAging_days_count  
     UNION ALL  
     SELECT   
      4 AS TicketAging_days_id,  
      '8-12 days' AS TicketAging_days_name,  
      (SELECT COUNT(*) FROM #CombinedTickets ct   
       WHERE DATEDIFF(day, ct.createddate, ISNULL(ct.completiondatewithtime, @currentDate)) BETWEEN 8 AND 12) AS TicketAging_days_count  
     UNION ALL  
     SELECT   
      5 AS TicketAging_days_id,  
      '12-16 days' AS TicketAging_days_name,  
      (SELECT COUNT(*) FROM #CombinedTickets ct   
       WHERE DATEDIFF(day, ct.createddate, ISNULL(ct.completiondatewithtime, @currentDate)) BETWEEN 12 AND 16) AS TicketAging_days_count  
     UNION ALL  
     SELECT   
      6 AS TicketAging_days_id,  
      'Time Range' AS TicketAging_days_name,  
      0 AS TicketAging_days_count  
    ) AgingData  
    ORDER BY TicketAging_days_id;  
  
    -- RESULT SET 8: Owner Options (from sub_call_type and broad_category table mapping)  
    SELECT   
        ROW_NUMBER() OVER (ORDER BY COUNT(*) DESC) AS owner_id,  
        ISNULL(bc.broad_category, 'Unassigned') AS owner_name,  
        COUNT(*) AS owner_count  
    FROM #CombinedTickets ct  
    LEFT JOIN sub_call_type sct ON LTRIM(RTRIM(sct.owner_name)) = LTRIM(RTRIM(ct.subcalltype))  
    LEFT JOIN broad_category bc ON bc.broad_category_id = sct.broad_category_id  
    WHERE bc.broad_category IS NOT NULL AND LTRIM(RTRIM(bc.broad_category)) != ''  
    GROUP BY bc.broad_category  
    ORDER BY owner_count DESC;  
  
    -- RESULT SET 9: Vendor Options  
    SELECT   
        ROW_NUMBER() OVER (ORDER BY COUNT(*) DESC) AS Vendor_id,  
        ISNULL(vendor, 'Unknown') AS Vendor_name,  
        COUNT(*) AS Vendor_count  
    FROM #CombinedTickets  
    WHERE vendor IS NOT NULL AND LTRIM(RTRIM(vendor)) != ''  
    GROUP BY vendor  
    ORDER BY Vendor_count DESC;  
  
    -- RESULT SET 9: Creation Date Options  
    SELECT   
        CreationDate_id,  
        CreationDate_name,  
        CreationDate_count  
    FROM (  
        SELECT   
            1 AS CreationDate_id,  
            'Today' AS CreationDate_name,  
            (SELECT COUNT(*) FROM #CombinedTickets ct   
             WHERE CAST(ct.createddate AS DATE) = CAST(@currentDate AS DATE)) AS CreationDate_count  
        UNION ALL  
        SELECT   
            2 AS CreationDate_id,  
            'This Week' AS CreationDate_name,  
            (SELECT COUNT(*) FROM #CombinedTickets ct   
             WHERE ct.createddate >= DATEADD(week, DATEDIFF(week, 0, @currentDate), 0)) AS CreationDate_count  
        UNION ALL  
        SELECT   
            3 AS CreationDate_id,  
            'This Month' AS CreationDate_name,  
            (SELECT COUNT(*) FROM #CombinedTickets ct   
             WHERE ct.createddate >= DATEADD(month, DATEDIFF(month, 0, @currentDate), 0)) AS CreationDate_count  
        UNION ALL  
        SELECT   
            4 AS CreationDate_id,  
            'Last 30 days' AS CreationDate_name,  
            (SELECT COUNT(*) FROM #CombinedTickets ct   
             WHERE ct.createddate >= DATEADD(day, -30, @currentDate)) AS CreationDate_count  
        UNION ALL  
        SELECT   
            5 AS CreationDate_id,  
            'Last 90 days' AS CreationDate_name,  
            (SELECT COUNT(*) FROM #CombinedTickets ct   
             WHERE ct.createddate >= DATEADD(day, -90, @currentDate)) AS CreationDate_count  
        UNION ALL  
        SELECT   
            6 AS CreationDate_id,  
            'Date Range' AS CreationDate_name,  
            0 AS CreationDate_count  
    ) DateData  
    ORDER BY CreationDate_id;  
  
    -- Clean up temporary tables  
    DROP TABLE #open_tickets;  
    DROP TABLE #close_tickets;  
    DROP TABLE #CombinedTickets;  
END;  