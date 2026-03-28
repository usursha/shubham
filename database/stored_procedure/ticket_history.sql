-- EXEC ticket_history 'nitin.waghmare',1,10

-- sp_helptext ticket_history

CREATE OR ALTER PROCEDURE ticket_history
(
    @cm_user_id VARCHAR(50),
    @pageNumber INT = MAX,
    @pageSize INT = MAX,
    @flag VARCHAR(10) = NULL,
    @searchText VARCHAR(100) = NULL
)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @offset INT = (@pageNumber - 1) * @pageSize;
    DECLARE @totalRecords INT;
    DECLARE @totalPages INT;

    -- Step 1: Create a temporary table to rank tickets by srno
    CREATE TABLE #RankedTickets (
        srno NVARCHAR(50),
        customer NVARCHAR(100),
        equipmentid NVARCHAR(50),
        model NVARCHAR(50),
        atmcategory NVARCHAR(50),
        atmclassification NVARCHAR(50),
        calldate DATETIME,
        createddate DATETIME,
        calltype VARCHAR(50),
        subcalltype VARCHAR(50),
        completiondatewithtime DATETIME,
        downtimeinmins INT,
        downtime NVARCHAR(50),
        vendor NVARCHAR(50),
        servicecode NVARCHAR(50),
        diagnosis NVARCHAR(MAX),
        eventcode NVARCHAR(50),
        helpdeskname NVARCHAR(50),
        lastallocatedtime DATETIME,
        lastcomment NVARCHAR(MAX),
        lastactivity NVARCHAR(MAX),
        status NVARCHAR(50),
        substatus NVARCHAR(50),
        ro NVARCHAR(50),
        site NVARCHAR(100),
        address NVARCHAR(1000),
        city NVARCHAR(50),
        locationname NVARCHAR(100),
        state NVARCHAR(50),
        nextfollowup DATETIME,
        etadatetime DATETIME,
        owner NVARCHAR(50),
        customer_remark NVARCHAR(MAX),
        insertdate DATETIME,
        ce_user_id NVARCHAR(50),
        remark NVARCHAR(MAX),
        atm_address NVARCHAR(1000),
        site_id NVARCHAR(50),
        hims_atm_status NVARCHAR(50),
        flag_status INT,
        rn INT
    );

    -- Step 2: Insert the data into the temp table, ranking tickets to find the most recent for each srno
    INSERT INTO #RankedTickets (
        srno, customer, equipmentid, model, atmcategory, atmclassification, calldate, createddate, calltype,
        subcalltype, completiondatewithtime, downtimeinmins, downtime, vendor, servicecode, diagnosis,
        eventcode, helpdeskname, lastallocatedtime, lastcomment, lastactivity, status, substatus, ro, site,
        address, city, locationname, state, nextfollowup, etadatetime, owner, customer_remark, insertdate,
        ce_user_id, remark, atm_address, site_id, hims_atm_status, flag_status, rn
    )
    SELECT
        gtd.srno,
        gtd.customer,
        gtd.equipmentid,
        gtd.model,
        gtd.atmcategory,
        gtd.atmclassification,
        gtd.calldate,
        gtd.createddate,
        gtd.calltype,
        gtd.subcalltype,
        gtd.completiondatewithtime,
        gtd.downtimeinmins,
        CAST(gtd.downtimeinmins / 60 AS VARCHAR) + ' hrs ' + CAST(gtd.downtimeinmins % 60 AS VARCHAR) + ' mins' AS downtime,
        gtd.vendor,
        gtd.servicecode,
        gtd.diagnosis,
        gtd.eventcode,
        gtd.helpdeskname,
        gtd.lastallocatedtime,
        gtd.lastcomment,
        gtd.lastactivity,
        gtd.status,
        gtd.substatus,
        gtd.ro,
        gtd.site,
        gtd.address,
        gtd.city,
        gtd.locationname,
        gtd.state,
        gtd.nextfollowup,
        gtd.etadatetime,
        gtd.owner,
        gtd.customerRemark AS customer_remark,
        gtd.insertdate,
        acm.ce_user_id AS ce_user_id,
        e.internal_remark AS remark,
        am.address AS atm_address,
        '' AS site_id,
        'Down' AS hims_atm_status,
        CASE WHEN tfs.flag_status = 1 THEN 1 ELSE 0 END AS flag_status,
        ROW_NUMBER() OVER (PARTITION BY gtd.srno ORDER BY gtd.completiondatewithtime DESC) AS rn
    FROM atm_ce_mapping acm
    INNER JOIN getticketdetails_close_history gtd ON acm.atm_id = gtd.equipmentid
    INNER JOIN atm_master am ON acm.atm_id = am.atm_code
    INNER JOIN eta e ON acm.atm_id = e.atm_id
    LEFT JOIN ticket_flag_status tfs ON LTRIM(RTRIM(gtd.srno)) = LTRIM(RTRIM(tfs.ticket_number))
    WHERE CONVERT(DATE, gtd.completiondatewithtime) <= DATEADD(MONTH, -3, GETDATE())
        AND acm.cm_user_id = @cm_user_id
        AND (@flag IS NULL OR LOWER(gtd.status) = LOWER(@flag))
        AND (@searchText IS NULL OR @searchText = '' OR gtd.srno LIKE '%' + @searchText + '%');

    -- Step 3: Get the total count of unique tickets for pagination metadata
    SELECT @totalRecords = COUNT(*) FROM #RankedTickets WHERE rn = 1;
    SELECT @totalPages = CEILING(CAST(@totalRecords AS FLOAT) / @pageSize);

    -- Step 4: Perform the final SELECT with pagination on the unique records
    SELECT
        ROW_NUMBER() OVER (ORDER BY completiondatewithtime DESC) AS rno,
        srno,
        customer,
        equipmentid,
        model,
        atmcategory,
        atmclassification,
        calldate,
        createddate,
        calltype,
        subcalltype,
        completiondatewithtime,
        downtimeinmins,
        downtime,
        vendor,
        servicecode,
        diagnosis,
        eventcode,
        helpdeskname,
        lastallocatedtime,
        lastcomment,
        lastactivity,
        status,
        substatus,
        ro,
        site,
        address,
        city,
        locationname,
        state,
        nextfollowup,
        etadatetime,
        owner,
        customer_remark,
        insertdate,
        ce_user_id,
        remark,
        atm_address,
        site_id,
        hims_atm_status,
        flag_status,
        @totalRecords AS total_records,
        @pageNumber AS current_page,
        @pageSize AS page_size,
        @totalPages AS total_pages
    FROM #RankedTickets
    WHERE rn = 1
    ORDER BY completiondatewithtime DESC
    OFFSET @offset ROWS
    FETCH NEXT @pageSize ROWS ONLY;

    -- Clean up temporary table
    DROP TABLE #RankedTickets;
END