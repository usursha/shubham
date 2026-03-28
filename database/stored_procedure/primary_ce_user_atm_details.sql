  
-- exec primary_ce_user_atm_details 'mahesh.patil'

CREATE OR ALTER PROCEDURE [dbo].[primary_ce_user_atm_details]   
 @ce_user VARCHAR(100)   
AS   
BEGIN   
 SET NOCOUNT ON;  
 DECLARE @CEUserId INT;   
 SELECT @CEUserId = id FROM user_master WHERE username = @ce_user;  
-- ATMs currently mapped to this CE   
SELECT --ROW_NUMBER() OVER (ORDER BY atm.id) AS sr_no,  
 atm.id, 
 atm.atm_code AS atm_id,  
 atm.address, 
 atm.bank_name,  
 atm.city AS city,  
 '' AS dist_from_base,
 '' as assigned_ce,
 CAST(0 AS BIT) AS [status]
 FROM atm_master AS atm   
 INNER JOIN atm_ce_mappings AS map ON atm.id = map.atm_id   
 WHERE   
 -- Directly assigned and not temporarily reassigned   
 (map.ce_id = @CEUserId AND map.temporary_ce_id IS NULL)   
 OR   
 -- Temporarily mapped to this CE   
 (map.temporary_ce_id = @ce_user)   
END;