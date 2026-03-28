    
-- sp_helptext ticket_history_search    
         
-- EXEC ticket_history_search 'nitin.waghmare'    

CREATE PROCEDURE ticket_history_search      
(      
    @cm_user_id VARCHAR(50)      
)      
AS      
BEGIN      
    SET NOCOUNT ON;      
  
    -- Create temporary table  
    CREATE TABLE #TempTicketData (  
        rno INT,  
        srno NVARCHAR(50),  
        customer NVARCHAR(2000),  
        equipmentid NVARCHAR(50),  
        model NVARCHAR(100),  
        atmcategory NVARCHAR(50),  
        atmclassification NVARCHAR(50),  
        calldate DATETIME,  
        createddate DATETIME,  
        calltype NVARCHAR(100),  
        subcalltype NVARCHAR(200),  
        completiondatewithtime DATETIME,  
        downtimeinmins INT,  
        downtime NVARCHAR(50),  
        vendor NVARCHAR(100),  
        servicecode NVARCHAR(100),  
        diagnosis NVARCHAR(1000),  
        eventcode NVARCHAR(100),  
        helpdeskname NVARCHAR(100),  
        lastallocatedtime DATETIME,  
        lastcomment NVARCHAR(1000),  
        lastactivity NVARCHAR(100),  
        status NVARCHAR(100),  
        substatus NVARCHAR(100),  
        ro NVARCHAR(50),  
        site NVARCHAR(100),  
        address NVARCHAR(500),  
        city NVARCHAR(100),  
        locationname NVARCHAR(100),  
        state NVARCHAR(50),  
        nextfollowup DATETIME,  
        etadatetime DATETIME,  
        owner NVARCHAR(200),  
        customer_remark NVARCHAR(1000),  
        insertdate DATETIME,  
        ce_user_id NVARCHAR(50),  
        remark NVARCHAR(1000),  
        atm_address NVARCHAR(500),  
        site_id NVARCHAR(50),  
        hims_atm_status NVARCHAR(10),  
        flag_status BIT  
    );  
  
    -- Insert data into temp table  
    INSERT INTO #TempTicketData  
    SELECT      
        ROW_NUMBER() OVER (PARTITION BY gtd.srno ORDER BY gtd.completiondatewithtime DESC) AS rno,      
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
        CAST(gtd.downtimeinmins / 60 AS VARCHAR) + ' hrs ' + CAST(gtd.downtimeinmins % 60 AS VARCHAR) + ' mins',      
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
        gtd.customerRemark,      
        gtd.insertdate,      
        acm.ce_user_id,      
        e.internal_remark,      
        am.address,      
        '',      
        'Down',      
        CASE WHEN tfs.flag_status = 1 THEN 1 ELSE 0 END      
    FROM atm_ce_mapping acm      
    INNER JOIN getticketdetails_close_history gtd ON acm.atm_id = gtd.equipmentid      
    INNER JOIN atm_master am ON acm.atm_id = am.atm_code      
    INNER JOIN eta e ON acm.atm_id = e.atm_id      
    LEFT JOIN ticket_flag_status tfs ON LTRIM(RTRIM(gtd.srno)) = LTRIM(RTRIM(tfs.ticket_number))      
    WHERE CONVERT(DATE, gtd.completiondatewithtime) <= DATEADD(MONTH, -3, GETDATE())      
        AND acm.cm_user_id = @cm_user_id      
    ORDER BY CONVERT(DATE, gtd.completiondatewithtime) DESC;  
  
    -- Select distinct srno  
    -- Select only latest row per srno  
 SELECT *  
 FROM #TempTicketData  
 WHERE rno = 1  
 ORDER BY completiondatewithtime DESC;  
     -- Drop temp table  
    DROP TABLE #TempTicketData;  
END  