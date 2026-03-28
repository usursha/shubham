--EXEC USP_GetCountHierarchyStats 'madhavan.n';

ALTER PROCEDURE USP_GetCountHierarchyStats  
    @username VARCHAR(100)  
AS  
BEGIN  
    SET NOCOUNT ON;  
  
    DECLARE @user_level VARCHAR(50) = NULL;  
    DECLARE @superior_user_id VARCHAR(100) = NULL;  
  
    -- Detect the user level  
    IF EXISTS (SELECT 1 FROM atm_ce_mapping WITH (NOLOCK) WHERE ce_user_id = @username)  
        SET @user_level = 'CE';  
    ELSE IF EXISTS (SELECT 1 FROM atm_ce_mapping WITH (NOLOCK) WHERE cm_user_id = @username)  
        SET @user_level = 'CM';  
    ELSE IF EXISTS (SELECT 1 FROM atm_ce_mapping WITH (NOLOCK) WHERE scm_user_id = @username)  
        SET @user_level = 'SCM';  
    ELSE IF EXISTS (SELECT 1 FROM atm_ce_mapping WITH (NOLOCK) WHERE rcm_user_id = @username)  
        SET @user_level = 'RCM';  
  
    -- Fetch superior user and counts based on level  
    IF @user_level = 'CE'  
    BEGIN  
        SELECT TOP 1 @superior_user_id = cm_user_id   
        FROM atm_ce_mapping WITH (NOLOCK)  
        WHERE ce_user_id = @username;  
  
        SELECT   
            '1' AS srno,  
            'CE' AS level,  
            @superior_user_id AS superior_user_id,  
            (SELECT COUNT(DISTINCT ce_user_id) FROM atm_ce_mapping WITH (NOLOCK) WHERE cm_user_id = @superior_user_id) AS team_count,  
            (SELECT COUNT(DISTINCT ce_user_id) FROM atm_ce_mapping WITH (NOLOCK)) AS total_count;  
    END  
    ELSE IF @user_level = 'CM'  
    BEGIN  
        SELECT TOP 1 @superior_user_id = scm_user_id   
        FROM atm_ce_mapping WITH (NOLOCK)  
        WHERE cm_user_id = @username;  
  
        SELECT   
            '1' AS srno,  
            'CM' AS level,  
            (SELECT TOP 1 scm_user_id FROM atm_ce_mapping WITH (NOLOCK) WHERE scm_user_id = @superior_user_id) AS superior_user_id,  
            (SELECT COUNT(DISTINCT cm_user_id) FROM atm_ce_mapping WITH (NOLOCK) WHERE scm_user_id = @superior_user_id) AS team_count,  
            (SELECT COUNT(DISTINCT cm_user_id) FROM atm_ce_mapping WITH (NOLOCK)) AS total_count;  
    END  
    ELSE IF @user_level = 'SCM'  
    BEGIN  
        SELECT TOP 1 @superior_user_id = rcm_user_id   
        FROM atm_ce_mapping WITH (NOLOCK)  
        WHERE scm_user_id = @username;  
  
        SELECT  
            '1' AS srno,  
            'SCM' AS level,  
            (SELECT TOP 1 rcm_user_id FROM atm_ce_mapping WITH (NOLOCK) WHERE rcm_user_id = @superior_user_id) AS superior_user_id,  
            (SELECT COUNT(DISTINCT scm_user_id) FROM atm_ce_mapping WITH (NOLOCK) WHERE rcm_user_id = @superior_user_id) AS team_count,  
            (SELECT COUNT(DISTINCT scm_user_id) FROM atm_ce_mapping WITH (NOLOCK)) AS total_count;  
    END  
    ELSE IF @user_level = 'RCM'  
    BEGIN  
        SELECT   
            '1' AS srno,  
            'RCM' AS level,  
            'No Superior' AS superior_user_id,  
            (SELECT COUNT(DISTINCT rcm_user_id) FROM atm_ce_mapping WITH (NOLOCK)) AS team_count,  
            (SELECT COUNT(DISTINCT rcm_user_id) FROM atm_ce_mapping WITH (NOLOCK)) AS total_count;  
    END  
END  
