       
CREATE or ALTER PROCEDURE [dbo].[USP_GetManualTicketsValidation]        
(        
@atm_id varchar(100),        
@reason varchar(500)        
)        
AS        
BEGIN        
IF EXISTS(SELECT TOP 1* FROM task WHERE atm_id=@atm_id and reason=@reason  order by created_date desc)        
        
 BEGIN        
        
  IF EXISTS(SELECT  TOP 1 * FROM task t with (nolock) left join [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Close] gtc with (nolock) on t.ref_no=gtc.srno WHERE (t.atm_id=@atm_id and t.reason=@reason) and (t.[status]='OPEN' or t.[status]='approved') and gtc.srno is null order by created_date desc)        
   BEGIN        
    DECLARE @tickets VARCHAR(100)        
        
    SET @tickets = (SELECT  TOP 1 ticket_number FROM task t with (nolock) left join [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Close] gtc with (nolock) on t.ref_no=gtc.srno WHERE (t.atm_id=@atm_id and t.reason=@reason) and (t.[status]='OPEN' or t.[status]='approved') and gtc.srno is null order by created_date desc)        
        
    SELECT 1 sr_no,0 code, @tickets+' is already open for same atmid and reason' [message]        
        
   END        
   ELSE        
   BEGIN        
    SELECT 1 sr_no,1 code,'success' [message]         
   END        
 END        
 ELSE        
 BEGIN        
    SELECT 1 sr_no,1 code,'success' [message]         
 END        
END

--SELECT * FROM task WHERE (atm_id='APCN03620' and reason='Dispenser Fatal') and ([status]='OPEN' or [status]='approved') order by created_date desc 
--SELECT TOP 2* FROM task WHERE atm_id='APCN03620' and reason='Dispenser Fatal'  order by created_date desc
--select top 1 * from [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Close] 
--select top 1 * from task where ticket_number='CE_MANUAL241'
--SELECT  TOP 1 * FROM task t with (nolock) left join [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Close] gtc with (nolock) on t.ref_no=gtc.srno WHERE (atm_id='APCN03620' and reason='Dispenser Fatal') and (t.[status]='OPEN' or t.[status]='approved') and gtc.srno is null order by created_date desc