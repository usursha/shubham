--EXEC [USP_GetLeaderboardData_Download] 'Feb 25','ZH'

CREATE PROCEDURE [USP_GetLeaderboardData_Download]  
    @MonthYear VARCHAR(20),           -- e.g., 'Feb 25'  
    @UserType VARCHAR(10)            -- CE, CM, SCM, ZH  
AS  
BEGIN  
    SET NOCOUNT ON;  

    DECLARE @MonthStartDate DATE = TRY_CAST('01 ' + @MonthYear AS DATE);  
    DECLARE @RoleId INT;  

    SET @RoleId =   
        CASE   
            WHEN @UserType = 'CE' THEN 2  
            WHEN @UserType = 'CM' THEN 3  
            WHEN @UserType = 'SCM' THEN 77  
            WHEN @UserType = 'ZH' THEN 78  
            ELSE NULL  
        END;  

    ;WITH RawData AS (  
        SELECT
		
			inc.user_display_name AS full_name,
            inc.user_login_id AS user_login_id,
            @UserType AS role,
			um.zone AS zone,
            inc.target AS Target,  
            inc.achieved AS Achieved,  
            (inc.achieved - inc.target) AS difference_target,  
            inc.incentive_amount AS incentive_amount,  
            inc.consistency_bonus_amount AS consistency_amount,  
            inc.total_incentive_amount AS Reward, 
            CASE   
                WHEN @UserType IN ('CE', 'CM', 'SCM') THEN map.rcm_user_id  
                ELSE NULL  
            END AS zonal_head,  
            CASE   
                WHEN @UserType IN ('CE', 'CM') THEN map.scm_user_id  
                ELSE NULL  
            END AS state_head,  
            CASE   
                WHEN @UserType = 'CE' THEN map.cm_user_id  
                ELSE NULL  
            END AS channel_manager,
            
			ROW_NUMBER() OVER (PARTITION BY inc.user_login_id ORDER BY inc.total_incentive_amount DESC) AS rn  
        FROM [OPS360].[dbo].[ref_atmceo_monthly_incentive] inc  
        LEFT JOIN User_master um ON inc.user_login_id = um.username 
		LEFT JOIN atm_ce_mapping map ON   
            (inc.user_login_id = map.ce_user_id AND inc.role_id = 2) OR  
            (inc.user_login_id = map.cm_user_id AND inc.role_id = 3) OR  
            (inc.user_login_id = map.scm_user_id AND inc.role_id = 77) OR  
            (inc.user_login_id = map.rcm_user_id AND inc.role_id = 78) 
          
        WHERE   
            MONTH(inc.month) = MONTH(@MonthStartDate)  
            AND YEAR(inc.month) = YEAR(@MonthStartDate)  
            AND inc.role_id = @RoleId  
    ),  
    Deduped AS (  
        SELECT * FROM RawData WHERE rn = 1  
    ),  
    RankedData AS (  
        SELECT   
			DENSE_RANK() OVER (ORDER BY Reward DESC) AS Rank,
			full_name,
			role,
			Target,
			Achieved,
			difference_target AS 'Overage/Shortage', 
			Reward,
			channel_manager,
			state_head,
			zonal_head
              
        FROM Deduped  
    )  
    SELECT   
        ROW_NUMBER() OVER (ORDER BY Rank) AS srno,  
        *   
    FROM RankedData  
    ORDER BY Reward DESC  
END  


