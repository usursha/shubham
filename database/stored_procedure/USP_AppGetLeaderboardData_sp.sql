--EXEC USP_AppGetLeaderboardData 'Mar 25', 'CE', '', 'asc',null,null,null,1,10;    
    
CREATE OR ALTER PROCEDURE [USP_AppGetLeaderboardData]        
    @MonthYear VARCHAR(20),        
    @UserType VARCHAR(10),        
    @SearchKeyword VARCHAR(100) = '',        
    @SortOrder VARCHAR(10) = 'ASC',        
    @ZoneList VARCHAR(MAX) = NULL,        
    @StateList VARCHAR(MAX) = NULL,        
    @CityList VARCHAR(MAX) = NULL,        
    @PageIndex INT = 1,        
    @PageSize INT = 10        
AS        
BEGIN       
    SET NOCOUNT ON;        
    
	-- Normalize empty string parameters to NULL
    SET @ZoneList = NULLIF(LTRIM(RTRIM(ISNULL(@ZoneList, ''))), '');
    SET @StateList = NULLIF(LTRIM(RTRIM(ISNULL(@StateList, ''))), '');
    SET @CityList = NULLIF(LTRIM(RTRIM(ISNULL(@CityList, ''))), '');
	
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
        
    -- Pagination offset calculation        
   DECLARE @OffsetRows INT = (@PageIndex - 1) * @PageSize;        
  
   -- Step 1: Split the incoming ID lists  
  
    -- Step 1: Split the incoming ID lists with proper empty handling
    ;WITH ZoneList AS (  
        SELECT CAST(TRIM(value) AS INT) AS zone_id 
        FROM STRING_SPLIT(@ZoneList, ',') 
        WHERE @ZoneList IS NOT NULL 
        AND LTRIM(RTRIM(value)) <> ''
        AND ISNUMERIC(LTRIM(RTRIM(value))) = 1
    ),  
    StateList AS (  
        SELECT CAST(TRIM(value) AS INT) AS state_id 
        FROM STRING_SPLIT(@StateList, ',') 
        WHERE @StateList IS NOT NULL 
        AND LTRIM(RTRIM(value)) <> ''
        AND ISNUMERIC(LTRIM(RTRIM(value))) = 1
    ),  
    CityList AS (  
        SELECT CAST(TRIM(value) AS INT) AS city_id 
        FROM STRING_SPLIT(@CityList, ',') 
        WHERE @CityList IS NOT NULL 
        AND LTRIM(RTRIM(value)) <> ''
        AND ISNUMERIC(LTRIM(RTRIM(value))) = 1
    ),  
    
    -- Step 2: Map IDs to names  
    ZoneNames AS (  
        SELECT zm.zone_name  
        FROM Zone_master zm  
        INNER JOIN ZoneList zl ON zl.zone_id = zm.zone_id  
    ),  
    StateNames AS (  
        SELECT sm.state_name  
        FROM State_master sm  
        INNER JOIN StateList sl ON sl.state_id = sm.state_id  
    ),  
    CityNames AS (  
        SELECT cm.city_name  
        FROM City_master cm  
        INNER JOIN CityList cl ON cl.city_id = cm.city_id  
    ),  
   
  
    ---- Split comma-separated values into table variables        
    --DECLARE @ZoneTable TABLE (val VARCHAR(100));        
    --DECLARE @StateTable TABLE (val VARCHAR(100));        
    --DECLARE @CityTable TABLE (val VARCHAR(100));        
        
    --INSERT INTO @ZoneTable SELECT TRIM(value) FROM STRING_SPLIT(@ZoneList, ',') WHERE value <> '';        
    --INSERT INTO @StateTable SELECT TRIM(value) FROM STRING_SPLIT(@StateList, ',') WHERE value <> '';        
    --INSERT INTO @CityTable SELECT TRIM(value) FROM STRING_SPLIT(@CityList, ',') WHERE value <> '';        
        
    -- Step 1: Filter and Deduplicate        
    RawData AS (        
        SELECT     
   ROW_NUMBER() over (order by Rank ) as id,    
            inc.user_login_id AS username,        
            inc.rank AS all_india_Rank,        
            inc.user_display_name AS full_name,        
            inc.target AS Target,        
            inc.achieved AS Achieved,        
            (inc.achieved - inc.target) AS difference_target,        
            dbo.FormatIndianNumber(FLOOR(inc.incentive_amount)) AS incentive_amount,  
            dbo.FormatIndianNumber(FLOOR(inc.consistency_bonus_amount)) AS consistency_amount,  
            dbo.FormatIndianNumber(FLOOR(inc.total_incentive_amount)) AS Reward,   
            CAST(um.city AS VARCHAR) + ', ' + CAST(um.state AS VARCHAR) AS Location,        
        
            CASE         
                WHEN inc.role_id = 2 THEN map.cm_user_id        
                WHEN inc.role_id = 3 THEN map.scm_user_id        
                WHEN inc.role_id = 77 THEN map.rcm_user_id        
                ELSE 'No Senior'        
            END AS ReportsToId,        
        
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
            AND (@SearchKeyword = '' OR inc.user_display_name LIKE  '%' + @SearchKeyword + '%')        
      AND (  
                @ZoneList IS NULL   
                OR EXISTS (  
                    SELECT 1 FROM ZoneNames zn WHERE zn.zone_name = um.zone  
                )  
            )  
            AND (  
                @StateList IS NULL   
                OR EXISTS (  
                    SELECT 1 FROM StateNames sn WHERE sn.state_name = um.state  
                )  
            )  
            AND (  
                @CityList IS NULL   
                OR EXISTS (  
                    SELECT 1 FROM CityNames cn WHERE cn.city_name = um.city  
                )  
            )    
    ),        
    Deduped AS (        
        SELECT * FROM RawData WHERE rn = 1        
    ),        
    RankedData AS (        
        SELECT     
   id,    
            DENSE_RANK() OVER (        
                ORDER BY         
                    CASE WHEN @SortOrder = 'ASC' THEN all_india_Rank END ASC,        
                    CASE WHEN @SortOrder = 'DESC' THEN all_india_Rank END DESC        
            ) AS Rank,        
          all_india_Rank,        
            full_name,     
   username,    
            Target,        
            Achieved,        
            difference_target,        
            incentive_amount,        
            consistency_amount,        
            Reward,        
            Location,        
            ReportsToId AS reports_to        
        FROM Deduped        
    )        
        
    -- Final Output with Pagination        
    SELECT         
        ROW_NUMBER() OVER (ORDER BY Rank) AS srno,        
        *         
    FROM RankedData        
    ORDER BY Rank        
    OFFSET @OffsetRows ROWS FETCH NEXT @PageSize ROWS ONLY;        
END;