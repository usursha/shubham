
-- exec get_index_of_ce_atm_with_pagination 'mahesh.patil',1,70,null,'axis bank-pdm,axis-BNA',null,null,null,null


create   procedure get_index_of_ce_atm_with_pagination  
    @user_id VARCHAR(100),      
    @page_number INT = 1,      
    @page_size INT = 10,      
    @sort_option VARCHAR(100) = NULL,      
    @bank VARCHAR(MAX) = NULL,           -- Changed to VARCHAR(MAX) for list input      
    @grade VARCHAR(MAX) = NULL,          -- Changed to VARCHAR(MAX) for list input      
    @status VARCHAR(MAX) = NULL,         -- Changed to VARCHAR(MAX) for list input      
    @uptime_status VARCHAR(MAX) = NULL,  -- Changed to VARCHAR(MAX) for list input      
    @search_text VARCHAR(255) = NULL      
    
  as  
  begin  
  set nocount on;  
      
    DECLARE @maxdate DATETIME;      
    DECLARE @uptime_date DATE = CONVERT(DATE, DATEADD(DAY, -1, GETDATE()));      
    DECLARE @offset INT = (@page_number - 1) * @page_size;      
      
    -- Declare table variables to hold parsed lists      
    -- Using VARCHAR(100) for individual values, adjust if values can be longer      
    DECLARE @bank_list TABLE (value VARCHAR(100));      
    DECLARE @grade_list TABLE (value VARCHAR(100));      
    DECLARE @status_list TABLE (value VARCHAR(100));      
    DECLARE @uptime_status_list TABLE (value VARCHAR(100));      
      
    -- Parse comma-separated strings into table variables      
    -- LTRIM/RTRIM to clean up potential spaces around comma-separated values      
    IF @bank IS NOT NULL AND LTRIM(RTRIM(@bank)) <> ''      
        INSERT INTO @bank_list SELECT LTRIM(RTRIM(value)) FROM STRING_SPLIT(@bank, ',');      
      
    IF @grade IS NOT NULL AND LTRIM(RTRIM(@grade)) <> ''      
        INSERT INTO @grade_list SELECT LTRIM(RTRIM(value)) FROM STRING_SPLIT(@grade, ',');      
      
    IF @status IS NOT NULL AND LTRIM(RTRIM(@status)) <> ''      
        INSERT INTO @status_list SELECT LTRIM(RTRIM(value)) FROM STRING_SPLIT(@status, ',');      
      
    IF @uptime_status IS NOT NULL AND LTRIM(RTRIM(@uptime_status)) <> ''      
        INSERT INTO @uptime_status_list SELECT LTRIM(RTRIM(value)) FROM STRING_SPLIT(@uptime_status, ',');      
      
    SELECT @maxdate = MAX([date])      
    FROM ASPState..atm_trend WITH (NOLOCK);      
      
    WITH ATMData AS (      
        SELECT      
            DISTINCT      
            t.atm_id AS atmid,      
            ISNULL(ISNULL(GOTD.customer, VIAT.customer), AM.bank_name) AS bankname,      
            ISNULL(ISNULL(GOTD.atmcategory, VIAT.atmcategory), AM.grade) AS grade,      
            ISNULL(ISNULL(GOTD.[address], VIAT.[address]), AM.[address]) AS [address],      
            CASE      
                WHEN COUNT(GOTD.srno) = 0 THEN 'Operational'      
                ELSE 'Down'      
            END AS machine_status,      
            CASE      
                WHEN ISNUMERIC(ISNULL(aud.monthtotilldateuptime, '0')) = 1 AND CAST(aud.monthtotilldateuptime AS DECIMAL(5,2)) >= 95.00 THEN 'Above'      
                WHEN ISNUMERIC(ISNULL(aud.monthtotilldateuptime, '0')) = 1 AND CAST(aud.monthtotilldateuptime AS DECIMAL(5,2)) >= 92.00 AND CAST(aud.monthtotilldateuptime AS DECIMAL(5,2)) <= 94.99 THEN 'Near'      
                WHEN ISNUMERIC(ISNULL(aud.monthtotilldateuptime, '0')) = 1 AND CAST(aud.monthtotilldateuptime AS DECIMAL(5,2)) >= 0.00 AND CAST(aud.monthtotilldateuptime AS DECIMAL(5,2)) <= 91.99 THEN 'Below'      
                ELSE ''      
            END AS uptime_status,      
            COUNT(GOTD.srno) AS open_tickets,      
            tr.trendcash AS transaction_trend,      
            tr.mtd_performance,      
            '' AS uptime_trend,      
            CASE      
                WHEN ISNUMERIC(ISNULL(aud.monthtotilldateuptime, '0')) = 1      
                THEN CAST(aud.monthtotilldateuptime AS DECIMAL(5,2))      
                ELSE 0.00      
            END AS mtd_uptime,          
            '' AS name_of_secondary_channel_executive,      
            FORMAT(MAX(TRL.last_modified_time), 'dd MMM yyyy hh:mm tt') AS last_visited_on      
        FROM atm_ce_mapping t WITH (NOLOCK)      
        LEFT JOIN ASPState..atm_trend tr WITH (NOLOCK)      
            ON t.atm_id = tr.atmid AND tr.[date] = @maxdate      
        LEFT JOIN travel TRL WITH (NOLOCK)      
            ON TRL.atm_id = t.atm_id      
        LEFT JOIN get_open_ticket_data GOTD WITH (NOLOCK)      
            ON GOTD.equipmentid = t.atm_id AND GOTD.last_updatetime = @maxdate      
        LEFT JOIN closure_ops CO WITH (NOLOCK)      
            ON CO.ticket_number = GOTD.srno      
        LEFT JOIN atm_uptime_data aud WITH (NOLOCK)      
            ON aud.atmid = t.atm_id AND aud.date = @uptime_date      
        LEFT JOIN vi_atm_details VIAT WITH (NOLOCK)      
            ON VIAT.atmid = t.atm_id      
        LEFT JOIN atm_master AM WITH (NOLOCK)      
            ON AM.atm_code = t.atm_id      
        WHERE CO.ticket_number IS NULL      
            AND t.ce_user_id = @user_id      
        GROUP BY      
            tr.atmid, t.atm_id, GOTD.atmcategory, GOTD.customer,      
            tr.mtd_performance, GOTD.[address], tr.trendcash, t.ce_user_id,      
            aud.monthtotilldateuptime, VIAT.customer, VIAT.atmcategory,      
            VIAT.[address], AM.bank_name, AM.grade, AM.[address]      
    ),      
    FilteredData AS (      
        SELECT *,      
            COUNT(*) OVER() AS total_records      
        FROM ATMData      
        WHERE      
            -- Filter by bankname if @bank_list is not empty      
            (@bank IS NULL OR bankname IN (SELECT value FROM @bank_list))      
            -- Filter by grade if @grade_list is not empty      
            AND (@grade IS NULL OR grade IN (SELECT value FROM @grade_list))      
            -- Filter by machine_status if @status_list is not empty      
            AND (@status IS NULL OR machine_status IN (SELECT value FROM @status_list))      
            -- Filter by uptime_status if @uptime_status_list is not empty      
            AND (@uptime_status IS NULL OR uptime_status IN (SELECT value FROM @uptime_status_list))      
            AND (      
                @search_text IS NULL      
                OR @search_text = ''      
                OR atmid LIKE '%' + @search_text + '%'      
                OR bankname LIKE '%' + @search_text + '%'      
                --OR grade LIKE '%' + @search_text + '%' -- Uncomment if you want grade in search_text      
                OR [address] LIKE '%' + @search_text + '%'      
                -- Uncomment other lines if you want them included in search_text      
                --OR machine_status LIKE '%' + @search_text + '%'      
                --OR uptime_status LIKE '%' + @search_text + '%'      
                --OR name_of_channel_executive LIKE '%' + @search_text + '%'      
                --OR name_of_secondary_channel_executive LIKE '%' + @search_text + '%'      
                --OR CAST(open_tickets AS VARCHAR) LIKE '%' + @search_text + '%'      
                --OR transaction_trend LIKE '%' + @search_text + '%'      
                --OR mtd_performance LIKE '%' + @search_text + '%'      
                --OR CAST(mtd_uptime AS VARCHAR) LIKE '%' + @search_text + '%'      
            )      
    ),      
    SortedData AS (      
        SELECT *,      
            ROW_NUMBER() OVER (      
                ORDER BY      
                    CASE      
                        WHEN @sort_option = 'uptime_high_low' THEN mtd_uptime      
                    END DESC,      
                    CASE      
                        WHEN @sort_option = 'uptime_low_high' THEN mtd_uptime      
                    END ASC,      
                    CASE      
                        WHEN @sort_option = 'ticket_high_low' THEN open_tickets      
                    END DESC,      
                    CASE      
                        WHEN @sort_option = 'ticket_low_high' THEN open_tickets      
                    END ASC,      
                    CASE      
                        WHEN @sort_option = 'bank_asc' THEN bankname      
                    END ASC,      
                    CASE      
             WHEN @sort_option = 'bank_desc' THEN bankname      
                    END DESC,      
                    CASE      
                        WHEN @sort_option = 'grade_asc' THEN grade      
                    END ASC,      
                    CASE      
                        WHEN @sort_option = 'grade_desc' THEN grade      
                    END DESC,      
                    CASE      
                        WHEN @sort_option IS NULL OR @sort_option = 'default' THEN atmid      
                    END ASC      
        ) AS row_num      
        FROM FilteredData      
    )      
    SELECT      
        atmid,      
        bankname,      
        grade,      
        [address],      
        machine_status,      
        uptime_status,      
        open_tickets,      
        transaction_trend,      
        mtd_performance,      
        uptime_trend,      
        mtd_uptime,          
        name_of_secondary_channel_executive,      
        last_visited_on,      
        total_records,   
        CEILING(CAST(total_records AS FLOAT) / @page_size) AS total_pages      
    FROM SortedData      
    WHERE row_num > @offset AND row_num <= (@offset + @page_size)      
    ORDER BY row_num;      
 end  