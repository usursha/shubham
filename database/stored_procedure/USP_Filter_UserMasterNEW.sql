--EXEC USP_Filter_UserMasterNEW '5','', '';    
    
CREATE PROCEDURE [USP_Filter_UserMasterNEW]    
    @zoneList NVARCHAR(MAX) = NULL,    
    @stateList NVARCHAR(MAX) = NULL,    
    @cityList NVARCHAR(MAX) = NULL    
AS    
BEGIN    
    SET NOCOUNT ON;    
    
    -- Wrap inner union query    
    SELECT     
        ROW_NUMBER() OVER (ORDER BY record_type, name) AS srno,    
        record_type,    
        id,    
        name    
    FROM (    
        -- Zones    
        SELECT     
            'ZONE' AS record_type,    
            CAST(zone_id AS VARCHAR) AS id,    
            zone_name AS name    
        FROM Zone_master    
    
        UNION ALL    
    
        -- Filtered states    
        SELECT     
            'STATE' AS record_type,    
            CAST(s.state_id AS VARCHAR),    
            s.state_name    
        FROM State_master s    
        WHERE (@zoneList IS NULL OR @zoneList = 'ALL' OR @zoneList = '')    
           OR s.zone_id IN (SELECT TRY_CAST(value AS INT) FROM STRING_SPLIT(@zoneList, ','))    
    
        UNION ALL    
    
        -- Filtered cities    
        SELECT     
            'CITY' AS record_type,    
            CAST(c.city_id AS VARCHAR),    
            c.city_name    
        FROM City_master c    
        WHERE (    
            @stateList IS NOT NULL AND @stateList != 'ALL' AND     
            c.state_id IN (SELECT TRY_CAST(value AS INT) FROM STRING_SPLIT(@stateList, ','))    
        )    
        OR (    
            (@stateList IS NULL OR @stateList = 'ALL' OR @stateList = '') AND     
            @zoneList IS NOT NULL AND @zoneList != 'ALL' AND     
            EXISTS (    
                SELECT 1 FROM State_master s     
                WHERE s.state_id = c.state_id     
                  AND s.zone_id IN (SELECT TRY_CAST(value AS INT) FROM STRING_SPLIT(@zoneList, ','))    
            )    
        )    
        OR (    
            (@stateList IS NULL OR @stateList = 'ALL' OR @stateList = '') AND     
            (@zoneList IS NULL OR @zoneList = 'ALL' OR @zoneList = '')    
        )    
    ) AS CombinedData    
END 