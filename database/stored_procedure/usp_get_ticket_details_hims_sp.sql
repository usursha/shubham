create or alter  procedure usp_get_ticket_details_hims  
(  
@ticket_no varchar(100),  
@atm_id varchar(100)  
)  
as  
begin  
select top 1 ROW_NUMBER() over (order by srno) rno,srno,customer,equipmentid,model,atmcategory,atmclassification,calldate,createddate,calltype,subcalltype,  
completiondatewithtime,downtimeinmins,vendor,servicecode,diagnosis,eventcode,helpdeskname,lastallocatedtime,lastcomment,  
lastactivity,status,substatus,ro,site,address,city,locationname,state,nextfollowup,etadatetime,owner,customerRemark customer_remark  
from [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_All] with (nolock)  
where srno=@ticket_no and equipmentid=@atm_id  
end

--EXEC usp_get_ticket_details_hims '2024-12-API-03280734','MCRM7141'
--EXEC usp_get_ticket_details_hims '2024-9-API-97928716','CPRH70205'
--select * from [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_All]