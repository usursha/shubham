  
-- Exec GetTicketDetailsByAtmIdHims'ID185001'  
  
CREATE OR ALTER PROCEDURE GetTicketDetailsByAtmIdHims  
    @equipmentId NVARCHAR(255)  
AS  
BEGIN  
    SELECT   
        srno, customer, equipmentid, model, atmcategory, atmclassification, calldate, createddate,   
        calltype, subcalltype, completiondatewithtime, downtimeinmins, vendor, servicecode,   
        diagnosis, eventcode, helpdeskname, lastallocatedtime, lastcomment, lastactivity,   
        status, substatus, ro, site, address, city, locationname, state, nextfollowup,   
        etadatetime, owner, customerRemark  
    FROM [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_All]  
    WHERE equipmentid = @equipmentId;  
END;