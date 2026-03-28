  
alter procedure usp_get_ticket_details_hims_new  
(  
@ticket_no varchar(100),  
@atm_id varchar(100)  
)  
as  
begin  
select top 1  
 srno,     equipmentid,     createddate,     status,     downtimeinmins,     owner,     subcalltype,     etadatetime,     vendor,  
  eventcode,     nextfollowup,     calldate  
from all_ticket_details_hims  
where srno=@ticket_no and equipmentid=@atm_id  
end