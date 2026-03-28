CREATE or ALTER  procedure [dbo].[OPS_GetAtmDetailFromUser_hims]          
(      
 @user_login_id nvarchar(200)            
)        
AS            
BEGIN            
      
 --SELECT        
 -- ROW_NUMBER()over(order by atm_code) sr_no,       
 -- * from(       
 -- SELECT DISTINCT        
 --  acm.atm_id AS atm_code,      
 --  ru.user_login_id AS [user_id],      
 --  ru.user_display_name,      
 --  ru.user_login_id      
 -- from       
 --  atm_ce_mapping (NOLOCK) acm      
 -- LEFT JOIN OPS_SYNC_DB.DBO.ref_user (NOLOCK) ru ON acm.ce_user_id = ru.user_login_id       
  SELECT        
  ROW_NUMBER() OVER (ORDER BY atm_code) AS sr_no,       
  *     
FROM (       
  SELECT DISTINCT        
    am.atm_code AS atm_code,      
    um.username AS [user_id],      
    um.full_name AS user_display_name,      
    um.username AS user_login_id,    
    am.source AS source    
  FROM       
    atm_ce_mappings acm with(NOLOCK)       
  LEFT JOIN user_master um with(NOLOCK)  ON acm.ce_id = um.id       
  LEFT JOIN atm_master am with(NOLOCK)  ON acm.atm_id = am.id   
  WHERE        
    um.username = @user_login_id    
    --AND ru.acitve_user = 1 from user_mast     
) addsa    
      
END 

--EXEC [OPS_GetAtmDetailFromUser_hims] 'mahesh.patil'
