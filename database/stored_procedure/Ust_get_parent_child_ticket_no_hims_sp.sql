CREATE or ALTER  PROCEDURE [dbo].[Ust_get_parent_child_ticket_no_hims]            
 @username VARCHAR(100),            
 @atmid VARCHAR(20),            
 @ticketid VARCHAR(100)            
AS            
BEGIN            
 DECLARE @parent_ticketid VARCHAR(100)            
 DECLARE @seperator INT            
 SET @seperator = LEN(@ticketid) - LEN(REPLACE(@ticketid,'-',''))            
 IF EXISTS(select 1 from atm_master where atm_code=@atmid and source='synergy')
 BEGIN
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
  ELSE IF EXISTS(select 1 from atm_master where atm_code=@atmid and source='hims')
  BEGIN
	IF @seperator = 3            
	  BEGIN            
	   SELECT  ROW_NUMBER()over(order by gtdo.createddate desc) as srno,           
		gtdo.srno ticketid            
	   FROM            
		[172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Open] gtdo (NOLOCK)    
	 Left Join [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Close] gtdc (NOLOCK)    
	 ON gtdo.srno=gtdc.srno    
	   WHERE            
		gtdo.equipmentid = @atmid            
	   AND CHARINDEX(@ticketid,gtdo.srno) = 1      
	   AND gtdc.srno IS NULL    
	  END 

	IF @seperator = 4            
	  BEGIN            
	   --SELECT REVERSE(SUBSTRING(REVERSE(@ticketid),CHARINDEX('-',@ticketid),LEN(@ticketid)-CHARINDEX('-',@ticketid)+1))            
            
		   SELECT ROW_NUMBER()over(order by gtdo.createddate desc) as srno,           
			gtdo.srno ticketid                       
			FROM            
			[172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Open] gtdo with (NOLOCK)    
			Left Join [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Close] gtdc with (NOLOCK)    
			ON gtdo.srno=gtdc.srno    
		   WHERE            
			gtdo.equipmentid = @atmid            
		   AND CHARINDEX(REVERSE(SUBSTRING(REVERSE(@ticketid),CHARINDEX('-',@ticketid),LEN(@ticketid)-CHARINDEX('-',@ticketid)+1)),gtdo.srno) = 1     
		   AND gtdc.srno IS NULL    
	  END            
             
	IF @seperator NOT IN (3,4)            
	  BEGIN            
	   SELECT ROW_NUMBER()over(order by @ticketid desc) as srno, @ticketid ticketid            
	  END
  END
  ELSE
  BEGIN
	   SELECT 1 as srno, @ticketid ticketid
  END
END   

--EXEC Ust_get_parent_child_ticket_no_hims '','APCN16320','2024-11-API-01873052-S1'
--select * from [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Open] where srno like '2024-11-API-01873052%'


