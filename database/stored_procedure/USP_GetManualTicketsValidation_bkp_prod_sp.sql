Alter  PROCEDURE [dbo].[USP_GetManualTicketsValidation]          
(          
@atm_id varchar(100),          
@reason varchar(500)          
)          
AS          
BEGIN          
IF EXISTS(SELECT TOP 1* FROM task with (nolock) WHERE atm_id=@atm_id and reason=@reason  order by created_date desc)          
          
 BEGIN          
          
  IF EXISTS(SELECT  TOP 1 * FROM task t with (nolock) left join closure_ops co with (nolock) on t.ref_no=co.ticket_number WHERE (t.atm_id=@atm_id and t.reason=@reason) and (t.[status]='OPEN' or t.[status]='approved') and co.ticket_number is null order by created_date desc)          
   BEGIN          
    DECLARE @tickets VARCHAR(100)          
          
    SET @tickets = (SELECT TOP 1 t.ticket_number FROM task t with (nolock) left join closure_ops co with (nolock) on t.ref_no=co.ticket_number WHERE (t.atm_id=@atm_id and t.reason=@reason) and (t.[status]='OPEN' or t.[status]='approved') and co.ticket_number is null order by created_date desc)          
          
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