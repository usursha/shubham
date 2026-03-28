  
CREATE procedure usp_get_ticket_details_hims_new  
(  
@ticket_no varchar(100),  
@atm_id varchar(100)  
)  
as  
begin  
select top 1  
 srno,     equipmentid,     createddate,     status,     downtimeinmins,     owner,     subcalltype,     etadatetime,     vendor,  
  eventcode,     nextfollowup,     calldate  
from [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_All]  
where srno=@ticket_no and equipmentid=@atm_id  
end