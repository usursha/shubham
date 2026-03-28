--sp_helptext CloseTickets_TicketHistory;

CREATE   PROCEDURE CloseTickets_TicketHistory AS BEGIN  
    SET NOCOUNT ON;  
  
    DECLARE @Today DATETIME = GETDATE();  
    DECLARE @ArchiveBefore DATETIME = DATEADD(DAY, -30, @Today);  
    DECLARE @ArchivedCount INT = 0;  
  
    BEGIN TRY  
        BEGIN TRANSACTION;  
  
        -- Insert only if not exists (avoiding duplicates)  
        INSERT INTO dbo.GetTicketDetails_Close_History (  
            srno, customer, equipmentid, model, atmcategory,  
            atmclassification, calldate, createddate, calltype, subcalltype,  
            completiondatewithtime, downtimeinmins, vendor, servicecode,  
            diagnosis, eventcode, helpdeskname, lastallocatedtime, lastcomment,  
            lastactivity, status, substatus, ro, site, address, city,  
            locationname, state, nextfollowup, etadatetime, owner, customerRemark,  
            insertdate  
        )  
        SELECT   
            c.srno, c.customer, c.equipmentid, c.model, c.atmcategory,  
            c.atmclassification, c.calldate, c.createddate, c.calltype, c.subcalltype,  
            c.completiondatewithtime, c.downtimeinmins, c.vendor, c.servicecode,  
            c.diagnosis, c.eventcode, c.helpdeskname, c.lastallocatedtime, c.lastcomment,  
            c.lastactivity, c.status, c.substatus, c.ro, c.site, c.address, c.city,  
            c.locationname, c.state, c.nextfollowup, c.etadatetime, c.owner, c.customerRemark,  
            @Today  
        FROM [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Close] c  
        WHERE c.completiondatewithtime < @ArchiveBefore  
        AND NOT EXISTS (  
            SELECT 1  
            FROM dbo.GetTicketDetails_Close_History h  
            WHERE  
            h.srno = c.srno  
              AND h.equipmentid = c.equipmentid  
              AND h.completiondatewithtime = c.completiondatewithtime  
        );  
  
        SET @ArchivedCount = @@ROWCOUNT;  
  
        COMMIT TRANSACTION;  
  
        PRINT 'Archived ' + CAST(@ArchivedCount AS VARCHAR) + ' non-duplicate records older than 30 days.';  
    END TRY  
    BEGIN CATCH  
        ROLLBACK TRANSACTION;  
        PRINT 'Error occurred: ' + ERROR_MESSAGE();  
    END CATCH  
END  
  
  