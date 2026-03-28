    
-- exec usp_indexofce 'nitin.waghmare',1,20,null,null,'103','120','Ratnagiri','Ratnagiri/Maharashtra',null   --'NX0816'          
        
Create OR Alter  procedure usp_indexofce        
(            
--declare           
  @cm_user_id varchar(100),    
  @page_number INT = 1,        
  @page_size INT = 10 ,    
  @sort_option varchar(100)=null,    
  @availability varchar(100)=null,    
  @mtd_txn_target_start varchar(50)=null,    
  @mtd_txn_target_end varchar(50)=null,    
  @city varchar(500)=null,    
  @area varchar(500)=null,    
  @search varchar(100)    
    
    
    
)            
as            
begin            
            
select ce_user_id ,count(atm_id) atm_total,SUBSTRING(CONVERT(nvarchar(max), STRING_AGG(atm_id, ',')), 1, LEN(CONVERT(nvarchar(max), STRING_AGG(atm_id, ','))) - 1) as atm_assigned_ids            
 into #TEMP1 from atm_ce_mapping with(nolock) where cm_user_id=@cm_user_id group by ce_user_id           
           
           
select acm.ce_user_id,avg(cast(aud.monthtotilldateuptime as decimal(10,2))) as avg_uptime            
into #TEMP3          
from atm_ce_mapping acm with(nolock)          
join atm_uptime_data aud with(nolock) on aud.atmid=acm.atm_id          
where  cm_user_id=@cm_user_id  and aud.date = convert(date, dateadd(day, -1, getdate()))           
group by acm.ce_user_id           
        
select userid,mtdcash,transaction_target      
into #TMEP4          
from user_mtd um with(nolock)           
join ref_atmceo_user_target raut with(nolock) on raut.user_login_id=um.userid          
where um.[date]=(select MAX(date) from user_mtd with(nolock) where FORMAT([date],'yyyy-MM')='2025-01')            
--format(getdate(),'yyyy-MM') -- for production changes           
    
select userid as pre_userid,mtdcash as pre_mtdcash,transaction_target as pre_transaction_target      
into #TEMP5          
from user_mtd um with(nolock)           
join ref_atmceo_user_target raut with(nolock) on raut.user_login_id=um.userid          
where um.[date]=(select MAX(date) from user_mtd with(nolock) where FORMAT([date],'yyyy-MM')= '2024-12')    
--format(dateadd(month, -1, getdate()), 'yyyy-mm')  -- -- for production changes     
          
    
    
select userid,mtdcash,transaction_target,pre_userid,pre_mtdcash,pre_transaction_target,    
case     
    when TT5.pre_mtdcash is not null and TT5.pre_mtdcash > 0 then cast(((isnull(TT4.mtdcash, 0) - TT5.pre_mtdcash) * 100.0 / TT5.pre_mtdcash) as decimal(10,2))      
    else null      
end as percentage_change    
into #TEMP6    
from #TMEP4 TT4 with(nolock)    
join #TEMP5 TT5 with(nolock) on TT4.userid=TT5.pre_userid    
    
               
                
select distinct count(equipmentid) atm_total,ACM.ce_user_id,            
UM.full_name as channel_executive_name,            
UM.employee_code, convert(nvarchar(100),UM.city+'/'+UM.[state]) as circle_area,            
'' availability_status,    
UM.city,    
UM.[state],    
T1.atm_total as total_atm,atm_assigned_ids,convert(nvarchar(100), count(equipmentid))+'/'+convert(nvarchar(100),T1.atm_total) as down_machines,            
--CAST(((T1.atm_total-count(equipmentid)) * 100.0 / T1.atm_total) AS DECIMAL(5, 2))  as uptime_status,          
case           
 when cast(((t1.atm_total-4) * 100.0 / t1.atm_total) as decimal(5, 2)) <= 91.99 then 'red'          
 when cast(((t1.atm_total - 2) * 100.0 / t1.atm_total) as decimal(5, 2)) between 92.00 and 94.99 then 'orange'          
 when cast(((t1.atm_total-3) * 100.0 / t1.atm_total) as decimal(5, 2)) <= 95.00 then 'green'          
end as uptime_status,          
--cast(((t1.atm_total-3) * 100.0 / t1.atm_total) as decimal(5, 2)) as uptime_status,          
convert(nvarchar(10),cast(t3.avg_uptime as decimal(10, 2)))+'%' as mtd_uptime,           
--convert(nvarchar(100),T4.mtdcash)+'/'+convert(nvarchar(100),T4.transaction_target) as sampatti_txn_target,    
T4.mtdcash as [transaction],    
T4.transaction_target as [target],    
T4.percentage_change,    
COUNT(*) OVER() AS total_records into #TEMP2            
from atm_ce_mapping ACM with(nolock)               
join get_open_ticket_data GOTD with(nolock) on GOTD.atmid=ACM.atm_id              
left join closure_ops CO with(nolock) on CO.atm_id=GOTD.atmid and CO.ticket_number=GOTD.srno              
join user_master UM with(nolock) on UM.username=ACM.ce_user_id            
join #TEMP1 T1 with(nolock) on T1.ce_user_id=UM.username            
join #TEMP3 T3 with(nolock) on T3.ce_user_id=UM.username          
left join #TEMP6 T4 with(nolock) on T4.userid=UM.username          
where CO.atm_id is null and ACM.cm_user_id=@cm_user_id              
group by ACM.ce_user_id ,UM.full_name,UM.employee_code,UM.city,UM.[state],T1.atm_total,atm_assigned_ids,T3.avg_uptime          
,T4.transaction_target,T4.mtdcash,T4.percentage_change        
           
--down_machines_high_low    
--down_machine_low_high    
--assigned_no_ofatm_high_low    
--assigned_no_ofatm_low_high    
--mtd_uptime_high_low    
--mtd_uptime_low_high    
    
    
if(@sort_option='down_machines_high_low')    
begin    
               
    select sr_no,channel_executive_name,employee_code,            
        circle_area,city,availability_status,total_atm,atm_assigned_ids,down_machines,uptime_status,mtd_uptime,[transaction],[target],percentage_change,total_records from (            
        select ROW_NUMBER()over(order by atm_total desc) as sr_no,channel_executive_name,employee_code,            
        circle_area,availability_status,total_atm,atm_assigned_ids,down_machines,uptime_status,mtd_uptime,[transaction],[target],percentage_change,total_records,city,[state]                   
        from #TEMP2     
        where (@city is null or  city in (select value from string_split(@city, ','))) and (@area is null or circle_area in (select value from string_split(@area, ',')))    
            and (@mtd_txn_target_start is null or @mtd_txn_target_end is null or [target] between @mtd_txn_target_start and @mtd_txn_target_end)  
        and (@search is null or (@search = '')  or (channel_executive_name like '%' + @search + '%')  or (city like '%' + @search + '%')  or (circle_area like '%' + @search + '%')  
        or (atm_assigned_ids like '%' + @search + '%'))      
    ) a where a.sr_no between ((@page_number - 1) * @page_size + 1) and (@page_number * @page_size)      
      
end    
else if(@sort_option='down_machine_low_high')    
begin    
           
    select  sr_no,channel_executive_name,employee_code,            
        circle_area,city,availability_status,total_atm,atm_assigned_ids,down_machines,uptime_status,mtd_uptime,[transaction],[target],percentage_change,total_records from (            
        select ROW_NUMBER()over(order by atm_total asc) as sr_no,channel_executive_name,employee_code,            
        circle_area,availability_status,total_atm,atm_assigned_ids,down_machines,uptime_status,mtd_uptime,[transaction],[target],percentage_change,total_records,city,[state]           
        from #TEMP2    
        where (@city is null or  city in (select value from string_split(@city, ','))) and (@area is null or  circle_area in (select value from string_split(@area, ',')))    
            and (@mtd_txn_target_start is null or @mtd_txn_target_end is null or [target] between @mtd_txn_target_start and @mtd_txn_target_end)  
        and (@search is null or (@search = '')  or (channel_executive_name like '%' + @search + '%')  or (city like '%' + @search + '%')  or (circle_area like '%' + @search + '%')  
        or (atm_assigned_ids like '%' + @search + '%'))      
    ) a where a.sr_no between ((@page_number - 1) * @page_size + 1) and (@page_number * @page_size)      
end    
else if(@sort_option='assigned_no_ofatm_high_low')    
begin    
           
     select  sr_no,channel_executive_name,employee_code,            
        circle_area,city,availability_status,total_atm,atm_assigned_ids,down_machines,uptime_status,mtd_uptime,[transaction],[target],percentage_change,total_records from (            
        select ROW_NUMBER()over(order by atm_total asc) as sr_no,channel_executive_name,employee_code,            
        circle_area,availability_status,total_atm,atm_assigned_ids,down_machines,uptime_status,mtd_uptime,[transaction],[target],percentage_change,total_records,city,[state]               
        from #TEMP2     
        where (@city is null or  city in (select value from string_split(@city, ','))) and (@area is null or  circle_area in (select value from string_split(@area, ',')))    
            and (@mtd_txn_target_start is null or @mtd_txn_target_end is null or [target] between @mtd_txn_target_start and @mtd_txn_target_end)  
        and (@search is null or (@search = '')  or (channel_executive_name like '%' + @search + '%')  or (city like '%' + @search + '%')  or (circle_area like '%' + @search + '%')  
        or (atm_assigned_ids like '%' + @search + '%'))      
    ) a where a.sr_no between ((@page_number - 1) * @page_size + 1) and (@page_number * @page_size)      
end    
else if(@sort_option='assigned_no_ofatm_low_high')    
begin    
           
     select  sr_no,channel_executive_name,employee_code,            
        circle_area,city,availability_status,total_atm,atm_assigned_ids,down_machines,uptime_status,mtd_uptime,[transaction],[target],percentage_change,total_records from (            
        select ROW_NUMBER()over(order by atm_total asc) as sr_no,channel_executive_name,employee_code,            
        circle_area,availability_status,total_atm,atm_assigned_ids,down_machines,uptime_status,mtd_uptime,[transaction],[target],percentage_change,total_records,city,[state]               
        from #TEMP2    
        where (@city is null or  city in (select value from string_split(@city, ','))) and (@area is null or  circle_area in (select value from string_split(@area, ',')))    
            and (@mtd_txn_target_start is null or @mtd_txn_target_end is null or [target] between @mtd_txn_target_start and @mtd_txn_target_end)  
        and (@search is null or (@search = '')  or (channel_executive_name like '%' + @search + '%')  or (city like '%' + @search + '%')  or (circle_area like '%' + @search + '%')  
        or (atm_assigned_ids like '%' + @search + '%'))      
    ) a where a.sr_no between ((@page_number - 1) * @page_size + 1) and (@page_number * @page_size)      
end    
else if(@sort_option='mtd_uptime_high_low')    
begin    
           
     select  sr_no,channel_executive_name,employee_code,            
        circle_area,city,availability_status,total_atm,atm_assigned_ids,down_machines,uptime_status,mtd_uptime,[transaction],[target],percentage_change,total_records from (            
        select ROW_NUMBER()over(order by atm_total asc) as sr_no,channel_executive_name,employee_code,            
        circle_area,availability_status,total_atm,atm_assigned_ids,down_machines,uptime_status,mtd_uptime,[transaction],[target],percentage_change,total_records,city,[state]           
        from #TEMP2     
        where (@city is null or  city in (select value from string_split(@city, ','))) and (@area is null or  circle_area in (select value from string_split(@area, ',')))    
            and (@mtd_txn_target_start is null or @mtd_txn_target_end is null or [target] between @mtd_txn_target_start and @mtd_txn_target_end)  
        and (@search is null or (@search = '')  or (channel_executive_name like '%' + @search + '%')  or (city like '%' + @search + '%')  or (circle_area like '%' + @search + '%')  
        or (atm_assigned_ids like '%' + @search + '%'))      
    ) a where a.sr_no between ((@page_number - 1) * @page_size + 1) and (@page_number * @page_size)      
end    
else if(@sort_option='mtd_uptime_low_high')    
begin    
           
    select  sr_no,channel_executive_name,employee_code,            
        circle_area,city,availability_status,total_atm,atm_assigned_ids,down_machines,uptime_status,mtd_uptime,[transaction],[target],percentage_change,total_records from (            
        select ROW_NUMBER()over(order by atm_total asc) as sr_no,channel_executive_name,employee_code,            
        circle_area,availability_status,total_atm,atm_assigned_ids,down_machines,uptime_status,mtd_uptime,[transaction],[target],percentage_change,total_records,city,[state]            
        from #TEMP2    
        where (@city is null or  city in (select value from string_split(@city, ','))) and (@area is null or  circle_area in (select value from string_split(@area, ',')))    
            and (@mtd_txn_target_start is null or @mtd_txn_target_end is null or [target] between @mtd_txn_target_start and @mtd_txn_target_end)  
        and (@search is null or (@search = '')  or (channel_executive_name like '%' + @search + '%')  or (city like '%' + @search + '%')  or (circle_area like '%' + @search + '%')  
        or (atm_assigned_ids like '%' + @search + '%'))      
    ) a where a.sr_no between ((@page_number - 1) * @page_size + 1) and (@page_number * @page_size)      
end    
else    
begin    
           
     select  sr_no,channel_executive_name,employee_code,            
        circle_area,city,availability_status,total_atm,atm_assigned_ids,down_machines,uptime_status,mtd_uptime,[transaction],[target],percentage_change,total_records from (            
        select ROW_NUMBER()over(order by atm_total asc) as sr_no,channel_executive_name,employee_code,     
        circle_area,availability_status,total_atm,atm_assigned_ids,down_machines,uptime_status,mtd_uptime,[transaction],[target],percentage_change,total_records,city,[state]                
        from #TEMP2       
        where (@city is null or  city in (select value from string_split(@city, ','))) and (@area is null or  circle_area in (select value from string_split(@area, ',')))    
            and (@mtd_txn_target_start is null or @mtd_txn_target_end is null or [target] between @mtd_txn_target_start and @mtd_txn_target_end)  
            and (@search is null or (@search = '')  or (channel_executive_name like '%' + @search + '%')  or (city like '%' + @search + '%')  or (circle_area like '%' + @search + '%')  
            or (atm_assigned_ids like '%' + @search + '%'))      
    ) a where a.sr_no between ((@page_number - 1) * @page_size + 1) and (@page_number * @page_size)      
end    
    
    
    
drop table #TEMP1,#TEMP2,#TEMP3,#TMEP4,#TEMP5,#TEMP6          
    
    
    
    
end 