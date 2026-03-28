        
CREATE or ALTER procedure USP_GetBankNameofCE          
(          
@user_login_id varchar(100)          
)          
as          
begin                  
              
select  ROW_NUMBER()over(order by [BANK] )sr_no, * from (        
select distinct customer as [BANK]        
--from get_open_ticket_data GT with(nolock)  
from all_open_ticket_views GT with(nolock)
join atm_ce_mapping ACM with(nolock) on ACM.atm_id=GT.equipmentid        
where ce_user_id=@user_login_id )a      
          
 end

 --EXEC USP_GetBankNameofCE 'mahesh.patil'