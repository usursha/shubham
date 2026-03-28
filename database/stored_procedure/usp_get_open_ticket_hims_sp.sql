CREATE OR ALTER PROCEDURE usp_get_open_ticket_hims
(
    @ce_user_id VARCHAR(50)
)
AS
BEGIN
    -- Step 1: Pull remote data into temp table
    SELECT * 
    INTO #remote_open_tickets 
    FROM [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Open];

    -- Step 2: Perform local joins and filter by user
    SELECT 
        ROW_NUMBER() OVER (ORDER BY srno) AS rno,
        srno, customer, equipmentid, model, atmcategory, atmclassification,
        calldate, createddate, calltype, subcalltype, completiondatewithtime,
        downtimeinmins, vendor, servicecode, diagnosis, eventcode, helpdeskname,
        lastallocatedtime, lastcomment, lastactivity, GTDO.status, substatus,
        ro, GTDO.site, GTDO.address, GTDO.city, locationname, GTDO.state,
        nextfollowup, etadatetime, GTDO.owner, customerRemark AS customer_remark
    FROM #remote_open_tickets GTDO WITH (NOLOCK)
    JOIN atm_master am WITH (NOLOCK) ON GTDO.equipmentid = am.atm_code
    JOIN atm_ce_mappings acm WITH (NOLOCK) ON am.id = acm.atm_id
    JOIN user_master um WITH (NOLOCK) ON um.id = acm.ce_id
    WHERE um.username = @ce_user_id;

    -- Step 3: Clean up temp table
    TRUNCATE TABLE #remote_open_tickets;
END;
--EXEC usp_get_open_ticket_hims 'mahesh.patil'
--select * from GetTicketDetails_Open;
--select ce_user_id from atm_ce_mapping where atm_id in ('T1BH006240426','T1NY006240387','T1NY000308020')