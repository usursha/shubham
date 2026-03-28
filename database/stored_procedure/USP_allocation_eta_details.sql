
--EXEC USP_allocation_eta_details 'BPRH291701','2025-6-API-06670259-S1';

--sp_helptext  USP_allocation_eta_details;
 
--exec USP_allocation_eta_details 'OPS-030125/380','ATMID'        
        
CREATE OR ALTER Procedure [dbo].[USP_allocation_eta_details]        
(        
@ticket_number varchar(100),        
@atm_id varchar(100)        
)        
as        
begin        
declare         
        
@ticket_ce varchar(100)         
        
        
if exists(select top 1 username from task with(nolock) where ticket_number=@ticket_number)        
begin        
 set @ticket_ce =(select top 1 username from eta with(nolock) where ticket_number=@ticket_number)        
        
end        
else        
begin        
  set @ticket_ce='ATM MON'        
end        
        
        
select row_number()over(order by created_date desc) srno,* from (        
        
  select  'Ticket created by CE ('+@ticket_ce+')' as allocation_type,GOTD.calldate as created_date, '' allocation_owner,'' subcall_type,'' follow_up,'' [status]        
  from all_open_ticket_views GOTD with(nolock)         
  where  GOTD.srno=@ticket_number        
        
  UNION ALL        
        
  select  'Allocation Change ' as allocation_type,case when created_date is not null then last_modified_date else created_date end as  created_date,        
    'Assigned to '+[owner]+'' allocation_owner,subcall_type,'' as follow_up,        
    '' [status]        
    ---'Ticket '+SR.[Status] as [Status]        
        
  from eta EH with(nolock)         
  --join  OPS_SYNC_DB.dbo.servicerequest SR WITH(NOLOCK) ON SR.SrNo=EH.ticket_number        
  where  EH.ticket_number=@ticket_number        
        
 UNION all        
          
     select  'Allocation Change ' as allocation_type, case when created_date is not null then last_modified_date else created_date end as  created_date,        
    'Assigned to '+[owner]+'' allocation_owner,subcall_type,'' as follow_up,        
    ''  [status]        
    ----'Ticket '+SR.[Status] as [Status]        
        
  from eta_hist EH with(nolock)         
  ---join  OPS_SYNC_DB.dbo.servicerequest SR WITH(NOLOCK) ON SR.SrNo=EH.ticket_number        
  where  ticket_number=@ticket_number and last_modified_date is not null     
    
  UNION all        
          
     select top 1  '' as allocation_type, closure_date as created_date, '' allocation_owner,'' subcall_type,'' as follow_up,        
     case when closure_date is not null  then 'Ticket Closed' else '' end as [status]        
  from all_close_ticket_views EH with(nolock)         
  where  ticket_number=@ticket_number   
      
  ) A         
          
end        
      