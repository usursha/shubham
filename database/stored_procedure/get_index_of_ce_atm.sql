
 -- exec get_index_of_ce_atm 'mahesh.patil' 

-- sp_helptext get_index_of_ce_atm;

create   procedure get_index_of_ce_atm  
    @user_id VARCHAR(100),      
    @sort_option VARCHAR(100) = NULL,      
    @bank VARCHAR(MAX) = NULL,             
    @grade VARCHAR(MAX) = NULL,            
    @status VARCHAR(MAX) = NULL,           
    @uptime_status VARCHAR(MAX) = NULL,    
    @search_text VARCHAR(255) = NULL      
  
 as  
 begin  
 set nocount on;  
  
DECLARE @maxdate DATETIME;      
DECLARE @uptime_date DATE = CONVERT(DATE, DATEADD(DAY, -1, GETDATE()));      
  
-- Declare table variables to hold parsed lists      
DECLARE @bank_list TABLE (value VARCHAR(100));      
DECLARE @grade_list TABLE (value VARCHAR(100));      
DECLARE @status_list TABLE (value VARCHAR(100));      
DECLARE @uptime_status_list TABLE (value VARCHAR(100));      
  
-- Parse comma-separated strings into table variables      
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
        (@bank IS NULL OR bankname IN (SELECT value FROM @bank_list))      
        AND (@grade IS NULL OR grade IN (SELECT value FROM @grade_list))      
        AND (@status IS NULL OR machine_status IN (SELECT value FROM @status_list))      
        AND (@uptime_status IS NULL OR uptime_status IN (SELECT value FROM @uptime_status_list))      
        AND (      
            @search_text IS NULL      
            OR @search_text = ''      
            OR atmid LIKE '%' + @search_text + '%'      
            OR bankname LIKE '%' + @search_text + '%'      
            OR [address] LIKE '%' + @search_text + '%'      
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
    total_records      
FROM SortedData      
ORDER BY row_num;  
end