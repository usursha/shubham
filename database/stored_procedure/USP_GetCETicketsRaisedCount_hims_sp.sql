--EXEC  USP_GetCETicketsRaisedCount 'mahesh.patil'         
        
              
        
CREATE or ALTER   procedure [dbo].[USP_GetCETicketsRaisedCount]              
(            
 @user_id varchar(100)            
)            
AS            
BEGIN            
     
select 1 sr_no,        
sum(        
case        
when TA.[status]='approved' AND E.eta_date_time  is null then 1        
when  TA.[status]='OPEN' then 1        
else 0 end) as Breakdown,         
sum (case                            
when E.eta_date_time < GETDATE() and TA.[status]='approved' then 1                        
else 0 end) as [Service],        
sum(        
CASE                               
WHEN   TA.[status]='approved' and TA.ref_no IS not null and E.atm_id IS NOT NULL AND E.eta_date_time > GETDATE() THEN 1           
ELSE 0 END) as Updated,        
(        
sum(        
case        
when TA.[status]='approved'AND E.eta_date_time  is null then 1        
when TA.[status]='OPEN' then 1        
else 0 end)         
+        
sum (case                            
when E.eta_date_time < GETDATE() and TA.[status]='approved' then 1                        
else 0 end)        
+        
sum(        
CASE                               
WHEN   TA.[status]='approved' and TA.ref_no IS not null and E.atm_id IS NOT NULL AND E.eta_date_time > GETDATE() THEN 1           
ELSE 0 END)      
) as Total          
from task TA with(nolock)        
join atm_ce_mapping ACM with(nolock) on ACM.atm_id=TA.atm_id        
left join eta E with(nolock) on E.atm_id=ACM.atm_id and TA.ref_no=E.ticket_number        
left join sub_call_type SCT (NOLOCk) ON SCT.owner_name=E.subcall_type            
left join closure_ops CO with(nolock) on CO.ticket_number=TA.ref_no     
left join [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Close] GTDC with(nolock) on GTDC.srno=TA.ref_no  
where ACM.ce_user_id=@user_id and CO.ticket_number is null                
end 