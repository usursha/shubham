  
-------------------------------------------------------------------------------------------  
  
  create or alter    procedure usp_get_ticket_details_hims        
(        
@ticket_no varchar(100),        
@atm_id varchar(100)        
)        
as        
begin        
select top 1 ROW_NUMBER() over (order by srno) rno,srno,customer,equipmentid,model,atmcategory,atmclassification,calldate,createddate,calltype,subcalltype,        
completiondatewithtime,downtimeinmins,vendor,servicecode,diagnosis,eventcode,helpdeskname,lastallocatedtime,lastcomment,        
lastactivity,status,substatus,ro,site,address,city,locationname,state,nextfollowup,etadatetime,owner,customerRemark customer_remark        
from all_ticket_details_hims        
where srno=@ticket_no and equipmentid=@atm_id        
end  
  
-------------------------------------------------------------------------------------------  