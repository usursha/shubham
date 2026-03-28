  
CREATE or ALTER procedure [dbo].[USP_GetCeTaskDetails]  
(  
 @user_id VARCHAR(100),  
 @ticket_number VARCHAR(100),  
 @atm_id VARCHAR(100)  
)  
AS  
BEGIN  
  
 SELECT   
  ROW_NUMBER()over(order by atm_id) AS sr_no,   
  atm_id,  
  comment,  
  created_by,  
  diagnosis,  
  document,  
  document_name,  
  reason,  
  ticket_number,  
  [status],  
  ref_no,  
  document1  
  ,document1_name  
  ,document2  
  ,document2_name  
  ,document3  
  ,document3_name  
  ,document4  
  ,document4_name  
  ,username
 FROM   
  task T WITH(NOLOCK)  
 WHERE   
  ticket_number=@ticket_number   
 AND created_by=@user_id   
 AND atm_id=@atm_id  
  
END  

--select top 10 * from task order by created_date desc