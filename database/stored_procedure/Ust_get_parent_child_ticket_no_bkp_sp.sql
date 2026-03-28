CREATE   PROCEDURE [dbo].[Ust_get_parent_child_ticket_no]            
 @username VARCHAR(100),            
 @atmid VARCHAR(20),            
 @ticketid VARCHAR(100)            
AS            
BEGIN            
 DECLARE @parent_ticketid VARCHAR(100)            
 DECLARE @seperator INT            
 SET @seperator = LEN(@ticketid) - LEN(REPLACE(@ticketid,'-',''))            
            
 IF @seperator = 3            
  BEGIN            
   SELECT  ROW_NUMBER()over(order by createddate desc) as srno,           
    srno ticketid            
   FROM            
    get_open_ticket_data gotd (NOLOCK)    
 Left Join closure_ops co (NOLOCK)    
 ON gotd.srno=co.ticket_number    
   WHERE            
    atmid = @atmid            
   AND CHARINDEX(@ticketid,srno) = 1      
   AND co.ticket_number IS NULL    
  END            
            
 IF @seperator = 4            
  BEGIN            
   --SELECT REVERSE(SUBSTRING(REVERSE(@ticketid),CHARINDEX('-',@ticketid),LEN(@ticketid)-CHARINDEX('-',@ticketid)+1))            
            
   SELECT ROW_NUMBER()over(order by createddate desc) as srno,           
    srno ticketid            
   FROM            
    get_open_ticket_data gotd (NOLOCK)        
 Left Join closure_ops co (NOLOCK)    
 ON gotd.srno=co.ticket_number    
   WHERE            
    atmid = @atmid            
   AND CHARINDEX(REVERSE(SUBSTRING(REVERSE(@ticketid),CHARINDEX('-',@ticketid),LEN(@ticketid)-CHARINDEX('-',@ticketid)+1)),srno) = 1     
   AND co.ticket_number IS NULL    
  END            
             
 IF @seperator NOT IN (3,4)            
  BEGIN            
   SELECT ROW_NUMBER()over(order by @ticketid desc) as srno, @ticketid ticketid            
  END            
              
END   



