--  GetTicketDetails_Open is also updated for each eta, subcall, comment, customerRemarks insert/update         
ALTER   PROCEDURE [dbo].[Usp_update_ETA]            
 @atm_id varchar(50)=NULL,            
 @customer_remark varchar(255)=NULL,            
 @document nvarchar(max)=NULL,            
 @document_name varchar(500)=NULL,            
 @eta_date_time datetime=null,            
 @internal_remark varchar(1000)=NULL,            
 @owner varchar(255),            
 @subcall_type varchar(255),            
 @ticket_number varchar(100),            
 @username varchar(200)=NULL,            
 @document1 nvarchar(max)=NULL,            
 @document1_name nvarchar(200)=NULL,            
 @document2 nvarchar(max)=NULL,            
 @document2_name nvarchar(200)=NULL,            
 @document3 nvarchar(max)=NULL,            
 @document3_name nvarchar(200)=NULL,            
 @document4 nvarchar(max)=NULL,            
 @document4_name nvarchar(200)=NULL            
AS            
BEGIN            
SET NOCOUNT ON            
            
SET @atm_id = LTRIM(RTRIM(@atm_id))            
SET @ticket_number = LTRIM(RTRIM(@ticket_number))            
SET @username = LTRIM(RTRIM(@username))            
          
        
        
if not exists(select top 1 *  from eta with(nolock) where atm_id=@atm_id and ticket_number=@ticket_number) and (@eta_date_time is null)        
begin        
  INSERT INTO eta            
 (            
  [atm_id]            
  ,[created_by]            
  ,[customer_remark]            
  ,[document]            
  ,[document_name]            
  ,[eta_date_time]            
  ,[internal_remark]            
  ,[owner]            
  ,subcall_type            
  ,[ticket_number]            
  ,[username]            
  ,document1            
  ,document1_name            
  ,document2            
  ,document2_name            
  ,document3            
  ,document3_name            
  ,document4            
  ,document4_name            
 )            
 VALUES            
 (            
   @atm_id            
  ,@username            
  ,@customer_remark            
  ,@document            
  ,LTRIM(RTRIM(@document_name))            
  ,@eta_date_time            
  ,@internal_remark            
  ,LTRIM(RTRIM(@owner))            
  ,LTRIM(RTRIM(@subcall_type))            
  ,@ticket_number            
  ,@username            
  ,@document1            
  ,@document1_name            
  ,@document2            
  ,@document2_name            
  ,@document3            
  ,@document3_name            
  ,@document4            
  ,@document4_name            
 )            
   
 UPDATE GetTicketDetails_Open 
 SET 
 username= @username, 
 subcalltype = @subcall_type, 
 etadatetime = CAST(@eta_date_time AS DATETIME) , 
 comment= @internal_remark, 
 lastmodifieddatetime= GETDATE(), 
 customerRemark = @customer_remark
 where
 srno = @ticket_number and 
 equipmentid = @atm_id;
end        
        
--if(@eta_date_time is null)       
IF @eta_date_time IS NULL OR     (trim(TRY_CONVERT(VARCHAR, @eta_date_time, 120)) = '')  
begin           
update eta set owner=@owner,subcall_type=@subcall_type,customer_remark=@customer_remark,internal_remark=@internal_remark,last_modified_by=@username,eta_date_time=@eta_date_time,           
   last_modified_date=GETDATE() where atm_id=@atm_id and ticket_number=@ticket_number

UPDATE GetTicketDetails_Open 
 SET 
 username= @username, 
 subcalltype = @subcall_type,  
 comment= @internal_remark, 
 lastmodifieddatetime= GETDATE(), 
 customerRemark = @customer_remark
 where
 srno = @ticket_number and 
 equipmentid = @atm_id; 

end          
else          
begin          
            
if not exists(select top 1 *  from eta with(nolock) where atm_id=@atm_id and ticket_number=@ticket_number)            
 begin            
 --print '1'            
            
 INSERT INTO eta            
 (            
  [atm_id]            
  ,[created_by]            
  ,[customer_remark]            
  ,[document]            
  ,[document_name]            
  ,[eta_date_time]            
  ,[internal_remark]            
  ,[owner]            
  ,subcall_type            
  ,[ticket_number]            
  ,[username]            
  ,document1            
  ,document1_name            
  ,document2            
  ,document2_name            
  ,document3            
  ,document3_name            
  ,document4            
  ,document4_name        
  ,last_modified_by      
  ,last_modified_date      
 )            
 VALUES            
 (            
   @atm_id            
  ,@username            
  ,@customer_remark            
  ,@document            
  ,LTRIM(RTRIM(@document_name))            
  ,@eta_date_time            
  ,@internal_remark            
  ,LTRIM(RTRIM(@owner))            
  ,LTRIM(RTRIM(@subcall_type))            
  ,@ticket_number            
  ,@username            
  ,@document1            
  ,@document1_name            
  ,@document2            
  ,@document2_name            
  ,@document3            
  ,@document3_name            
  ,@document4            
  ,@document4_name         
  ,@username      
  ,GETDATE()      
 )  
 
 UPDATE GetTicketDetails_Open 
 SET 
 username= @username, 
 subcalltype = @subcall_type, 
 etadatetime = CAST(@eta_date_time AS DATETIME) , 
 comment= @internal_remark, 
 lastmodifieddatetime= GETDATE(), 
 customerRemark = @customer_remark
 where
 srno = @ticket_number and 
 equipmentid = @atm_id;
 end            
else            
 begin            
 --print '2'            
 update eta set            
   customer_remark=@customer_remark,            
   document=@document,            
   document_name=@document_name,            
   eta_date_time=@eta_date_time,            
   internal_remark=@internal_remark,            
   last_modified_by=@username,            
   last_modified_date=GETDATE(),            
   owner=@owner,            
   subcall_type=@subcall_type,            
   username=@username,            
   document1=@document1,            
   document1_name=@document1_name,            
   document2=@document2,            
   document2_name=@document2_name,            
   document3=@document3,            
   document3_name=@document3_name,            
   document4=@document4,            
   document4_name=@document4_name            
            
   where atm_id=@atm_id and ticket_number=@ticket_number  
   
 UPDATE GetTicketDetails_Open 
 SET 
 username= @username, 
 subcalltype = @subcall_type,  
 comment= @internal_remark, 
 lastmodifieddatetime= GETDATE(), 
 customerRemark = @customer_remark
 where
 srno = @ticket_number and 
 equipmentid = @atm_id; 
   

 end            
 ---dbo.[Ufn_Convert2Date](LEFT(@eta_date_time,10),'DD/MM/YYYY')+dbo.[Ufn_Convert2Time](RIGHT(@eta_date_time,5)+':00','HH:MM:SS')            
        
end            
            
 if not exists(select top 1 *  from eta_ce with(nolock) where ce_user_id = @username)            
 begin            
 --print '3'            
  INSERT INTO eta_ce            
  (            
   ce_user_id            
   ,eta_date_time            
   ,atmid            
   ,ticket_number            
  )            
  VALUES            
  (            
   @username            
   ,@eta_date_time            
   ,@atm_id            
   ,@ticket_number            
  )            
            
 end            
 else            
 begin            
 --print '4'            
  UPDATE eta_ce SET            
   eta_date_time = @eta_date_time            
   ,last_modified_date = GETDATE()            
   ,atmid = LTRIM(RTRIM(@atm_id))            
   ,ticket_number = @ticket_number            
  WHERE             
   ce_user_id = @username            
 end            
            
 EXEC Usp_UPDATE_crm_ticket_fetch             
  @updated_by = @username,            
  @atm_id = @atm_id,            
  @ticket_number = @ticket_number            
          
 SELECT 0 ErrorCode            
END 