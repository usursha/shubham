          
  --exec OPS_GetATMDetails 'mahesh.patil'          
CREATE   PROCEDURE [dbo].[OPS_GetATMDetails]              
(              
@user_login_id nvarchar(200)                
)              
AS              
BEGIN              
SET NOCOUNT ON          
          
DECLARE @maxdate DATETIME          
SELECT @maxdate = (SELECT MAX([date]) FROM ASPState..atm_trend (NOLOCK))          
      
      
          
          
          
CREATE TABLE #temp1 (sr_no INT, atm_code VARCHAR(50),[user_id] VARCHAR(100), user_display_name VARCHAR(100), user_login_id VARCHAR(100))          
          
INSERT INTO #temp1          
EXEC OPS_GetAtmDetailFromUser  @user_login_id          
          
          
          
SELECT  DISTINCT          
 --ROW_NUMBER()over(order by atmid )sr_no,           
 --ROW_NUMBER()over(order by atmid )id,           
 t.atm_code as  [ATM ID],          
 ca.atmcategory  as [Grade],          
 ca.customer as [Bank],           
 ca.City as [Location],          
 mtd_performance [MTD Performance],            
 0.0 [Uptime Trend],          
 trendcash as [Transaction trend],          
 ca.[address],      
 ca.insert_date      
 INTO #TMPSELECT          
FROM           
 #temp1 t with(NOLOCK)          
--LEFT JOIN get_open_ticket_data ca (NOLOCK) ON ca.equipmentid = t.atm_code    
LEFT JOIN all_open_ticket_views ca (NOLOCK) ON ca.equipmentid = t.atm_code  
LEFT JOIN all_close_ticket_views ct (NOLOCK) ON ct.atm_id = t.atm_code  
LEFT JOIN ASPState..atm_trend tr with(NOLOCK) ON t.atm_code=tr.atmid and  [date] = @maxdate           
--where atmid in (select * from #temp1  with(nolock)) AND [date] = @maxdate           
      
      
select ROW_NUMBER()over(order by [ATM ID] )sr_no,id,[ATM ID],[Grade],[Bank],[Location],[MTD Performance],[Uptime Trend],[Transaction trend],[address] from (      
SELECT ROW_NUMBER()over(partition by [ATM ID] order by insert_date desc )id,             
* FROM #TMPSELECT    ) a where a.id=1      
          
DROP TABLE #temp1,#TMPSELECT          
          
END 