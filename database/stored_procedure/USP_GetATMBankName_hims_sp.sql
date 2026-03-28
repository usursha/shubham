CREATE or ALTER  PROCEDURE USP_GetATMBankName        
(        
@atm_id VARCHAR(100),        
@ticket_number VARCHAR(100)        
)        
AS        
BEGIN        
 SELECT TOP 1 1 sr_no, COALESCE(aot.customer,gct.customer,'') as Account         
 FROM atm_ce_mapping ATC        
 left JOIN get_open_ticket_data aot WITH(NOLOCK)  on aot.equipmentid=ATC.atm_id  
 left join [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Open] got WITH(NOLOCK)  on got.equipmentid=ATC.atm_id
 left JOIN [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Close] gct WITH(NOLOCK)  on gct.equipmentid=ATC.atm_id         
 WHERE ATC.atm_id=@atm_id      
END