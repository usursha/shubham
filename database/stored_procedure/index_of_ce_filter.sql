create procedure index_of_ce_filter  
@cm_user nvarchar(100)  
  
as  
begin  
set nocount on;  
  
select  
    row_number() over (order by um.city) as srno,  
    'city' as record_type,  
 CAST(c.city_id AS VARCHAR) as city_id,  
    um.city,  
    count(distinct acm.ce_user_id) as [count]  
from atm_ce_mapping acm  
left join user_master um on acm.ce_user_id = um.username  
join city_master c on um.city= c.city_name  
where acm.cm_user_id = @cm_user  
group by um.city,c.city_id;  
 end  
--exec index_of_ce_filter 'nitin.waghmare'