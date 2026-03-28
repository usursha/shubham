
--sp_helptext usp_flag_ticket_history    
    
      
--exec usp_flag_ticket_history 'Mahesh.Patil','CE'        
        
CREATE OR ALTER procedure [dbo].[usp_flag_ticket_history]        
(        
@user_id varchar(100),        
@user_type varchar(10)        
)        
as        
begin        
if(@user_type='CM')        
 begin        
select ROW_NUMBER()over(order by flag_status_inserttime desc) sr_no,*  into #TEMPCM from(        
 select distinct TFS.ticket_number as ticket_number,UM.display_name as ce_user_name,GOTD.equipmentid as atm_id,    
   ET.[owner] as test_owner,  
 GOTD.subcalltype as [subcall_type],        
  ET.eta_date_time,GOTD.vendor,GOTD.eventcode,TL.travel_eta_datetime, datediff(HOUR,GOTD.createddate,GETDATE()) as down_time,        
  --datediff(HOUR,GOTD.createddate,TL.travel_eta_datetime)        
  ISNULL(datediff(hh,TL.insert_time,TL.travel_eta_datetime),0) as travel_hours,        
 -- GOTD.createddate        
  TL.insert_time as created_time,        
  TFS.flag_status,GOTD.createddate as [flag_status_inserttime],        
case        
   when ISNULL(T.travelling_to_site, 0) = 1 then '0XFF23A36D'        
   when ISNULL(EC.isbreakdown,0)= 0 then '0XFFFFFFFF'        
   when ET.atm_id is not null and ET.eta_date_time is null or ET.eta_date_time > GETDATE() then '0XFF00A7DB'        
   when  T.atm_id is not null and ET.eta_date_time is null or ET.eta_date_time > GETDATE() then '0XFF00A7DB'        
   when ET.atm_id is not null and ET.eta_date_time is null and SCT.[is_updated]=1 then '0XFF00A7DB'        
   when T.atm_id is not null and ET.eta_date_time is null and SCT.[is_updated]=1 then '0XFF00A7DB'        
   when ET.eta_date_time < GETDATE() then '0XFFE23A3A'        
else '0XFFFFFFFF' end as border ,        
case        
   when isnull(T.travelling_to_site,0) = 1 then '0XFFEFFFF8'        
   when ISNULL(EC.isbreakdown,0)= 0 then '0XFFFFFFFF'        
   when ET.atm_id is not null and ET.eta_date_time is null or ET.eta_date_time > GETDATE() then '0XFFEBFAFF'        
   when  T.atm_id is not null and ET.eta_date_time is null or ET.eta_date_time > GETDATE() then '0XFFEBFAFF'        
   when ET.atm_id is not null and ET.eta_date_time is null and SCT.[is_updated]=1 then '0XFFEBFAFF'        
   when T.atm_id is not null and ET.eta_date_time is null and SCT.[is_updated]=1 then '0XFFEBFAFF'        
   when ET.eta_date_time < GETDATE() then '0XFFFFF7F7'        
else '0XFFFFFFFF' end as fill        
        
   from ticket_flag_status TFS        
--  left join get_open_ticket_data GOTD with(nolock) on TFS.ticket_number=GOTD.srno
  left join all_open_ticket_views GOTD with(nolock) on TFS.ticket_number=GOTD.srno  
  left join atm_ce_mapping ACM with(nolock) on ACM.atm_id=GOTD.equipmentid        
  left join user_mast UM with(nolock) on UM.username=TFS.ce_user_id        
  left join travel TL with(nolock) on TL.ticket_no=GOTD.srno and TL.atm_id=GOTD.equipmentid        
--  left join closure_ops CO with(nolock) on TFS.ticket_number=CO.ticket_number 
  left join all_close_ticket_views CO with(nolock) on TFS.ticket_number=CO.ticket_number 
  left join eventcode_mast (nolock) EC on LTRIM(RTRIM(EC.eventcode)) = GOTD.eventcode        
  left join eta (NOLOCK) ET ON ET.atm_id = GOTD.equipmentid AND ET.ticket_number = GOTD.srno  and TFS.ticket_number=ET.ticket_number        
  left join travel (NOLOCK) T ON T.atm_id = GOTD.equipmentid AND T.ticket_no = GOTD.srno and TFS.ticket_number=T.ticket_no        
  left join sub_call_type SCT (nolock) on SCT.owner_name=ET.subcall_type        
  where  CO.ticket_number is null and TFS.flag_status=1 and cm_user_id in (select * from string_split(@user_id,',')) ) A        
  
select sr_no,ticket_number,ce_user_name,atm_id,subcall_type,eta_date_time,vendor,eventcode,travel_eta_datetime,down_time,travel_hours,created_time,flag_status,  
flag_status_inserttime,border,fill,    
    case    
    
  when iif(TT.test_owner is null,[subcall_type],TT.test_owner) ='BLM' then 'Pending for Dispatch'               
    
  when TT.test_owner is null and [subcall_type]='HD;PENDING' then 'Pending for Dispatch'               
    
  when TT.test_owner is null and [subcall_type] ='HD;PENDING;' then 'Pending for Dispatch'               
    
  when TT.test_owner is null and [subcall_type]='HD;BLM-Reallocation pending' then 'Verification Pending'               
    
  when TT.test_owner is null and [subcall_type]='HD;Reallocation Pending;' then 'Verification Pending'               
    
  when TT.test_owner is null and [subcall_type]='HD-SLM; Reallocation Pending' then 'Verification Pending'               
    
 else test_owner end as [owner]    
    
from #TEMPCM TT with(nolock)    
  
drop table #TEMPCM       
 end        
 else        
 begin        
        
        
 select ROW_NUMBER()over(order by flag_status_inserttime desc) sr_no,* into #TEMPCE from(        
 select distinct TFS.ticket_number as ticket_number,UM.display_name as ce_user_name,GOTD.equipmentid as atm_id,ET.[owner] as test_owner,GOTD.subcalltype as [subcall_type] ,        
  ET.eta_date_time,GOTD.vendor,GOTD.eventcode,TL.travel_eta_datetime, datediff(HOUR,GOTD.createddate,GETDATE()) as down_time,        
  --datediff(HOUR,GOTD.createddate,TL.travel_eta_datetime)        
  ISNULL(datediff(hh,TL.insert_time,TL.travel_eta_datetime),0) as travel_hours,        
  --GOTD.createddate        
  TL.insert_time as created_time,        
  TFS.flag_status,GOTD.createddate as [flag_status_inserttime],        
case        
   when isnull(T.travelling_to_site,0) = 1  then '0XFF23A36D'        
   when ISNULL(EC.isbreakdown,0)= 0 then '0XFFFFFFFF'        
   when ET.atm_id is not null and ET.eta_date_time is null or ET.eta_date_time > GETDATE() then '0XFF00A7DB'        
   when  T.atm_id is not null and ET.eta_date_time is null or ET.eta_date_time > GETDATE() then '0XFF00A7DB'        
   when ET.atm_id is not null and ET.eta_date_time is null and SCT.[is_updated]=1 then '0XFF00A7DB'        
   when T.atm_id is not null and ET.eta_date_time is null and SCT.[is_updated]=1 then '0XFF00A7DB'        
   when ET.eta_date_time < GETDATE() then '0XFFE23A3A'        
else '0XFFFFFFFF' end as border ,        
case        
    when isnull(T.travelling_to_site,0) = 1 then '0XFFEFFFF8'        
   when ISNULL(EC.isbreakdown,0)= 0 then '0XFFFFFFFF'        
   when ET.atm_id is not null and ET.eta_date_time is null or ET.eta_date_time > GETDATE() then '0XFFEBFAFF'        
   when  T.atm_id is not null and ET.eta_date_time is null or ET.eta_date_time > GETDATE() then '0XFFEBFAFF'        
   when ET.atm_id is not null and ET.eta_date_time is null and SCT.[is_updated]=1 then '0XFFEBFAFF'        
   when T.atm_id is not null and ET.eta_date_time is null and SCT.[is_updated]=1 then '0XFFEBFAFF'        
   when ET.eta_date_time < GETDATE() then '0XFFFFF7F7'        
          
else '0XFFFFFFFF' end as fill        
        
   from ticket_flag_status TFS        
--  left join get_open_ticket_data GOTD with(nolock) on TFS.ticket_number=GOTD.srno 
  left join all_open_ticket_views GOTD with(nolock) on TFS.ticket_number=GOTD.srno 
  left  join atm_ce_mapping ACM with(nolock) on ACM.atm_id=GOTD.equipmentid        
  left join user_mast UM with(nolock) on UM.username=TFS.ce_user_id        
  left join travel TL with(nolock) on TL.ticket_no=GOTD.srno and TL.atm_id=GOTD.equipmentid        
--  left join closure_ops CO with(nolock) on TFS.ticket_number=CO.ticket_number 
  left join all_close_ticket_views CO with(nolock) on TFS.ticket_number=CO.ticket_number 
  left join eventcode_mast (nolock) EC on LTRIM(RTRIM(EC.eventcode)) = GOTD.eventcode        
  left join eta (NOLOCK) ET ON ET.atm_id = GOTD.equipmentid AND ET.ticket_number = GOTD.srno  and TFS.ticket_number=ET.ticket_number        
  left join travel (NOLOCK) T ON T.atm_id = GOTD.equipmentid AND T.ticket_no = GOTD.srno and TFS.ticket_number=T.ticket_no        
  left join sub_call_type SCT (nolock) on SCT.owner_name=ET.subcall_type        
  where  CO.ticket_number is null and TFS.flag_status=1 and TFS.ce_user_id in (select * from string_split(@user_id,',')) ) A      
          
 select sr_no,ticket_number,ce_user_name,atm_id,subcall_type,eta_date_time,vendor,eventcode,travel_eta_datetime,down_time,travel_hours,created_time,flag_status,  
 flag_status_inserttime,border,fill,    
    
    case    
    
  when iif(TT.test_owner is null,[subcall_type],TT.test_owner) ='BLM' then 'Pending for Dispatch'               
    
 when TT.test_owner is null and [subcall_type]='HD;PENDING' then 'Pending for Dispatch'               
    
  when TT.test_owner is null and [subcall_type] ='HD;PENDING;' then 'Pending for Dispatch'               
    
  when TT.test_owner is null and [subcall_type]='HD;BLM-Reallocation pending' then 'Verification Pending'               
    
  when TT.test_owner is null and [subcall_type]='HD;Reallocation Pending;' then 'Verification Pending'               
    
  when TT.test_owner is null and [subcall_type]='HD-SLM; Reallocation Pending' then 'Verification Pending'               
    
 else test_owner end as [owner]    
    
from #TEMPCE TT with(nolock)    
  
drop table #TEMPCE  
end   
end