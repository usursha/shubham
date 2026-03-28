CREATE PROCEDURE ops_get_zone_state_city_filter_data
    @selectedZone NVARCHAR(255),
    @selectedState NVARCHAR(255),
    @selectedCity NVARCHAR(255),
    @designation NVARCHAR(255)
AS
BEGIN
    SET NOCOUNT ON;

    -- Map short forms to full designation names
    DECLARE @fullDesignation NVARCHAR(255);
    SET @fullDesignation = CASE @designation
        WHEN 'CE' THEN 'Channel Executive'
        WHEN 'CM' THEN 'Channel Manager'
        WHEN 'SCM' THEN 'State Channel Manager'
        WHEN 'ZH' THEN 'Zonal Head'
        ELSE @designation -- Default to the input if no match is found
    END;

    -- Wrap inner union query  
    SELECT   
        record_type,  
        id,  
        name,
        user_count
    FROM (  
        -- Zones  
        SELECT   
            'ZONE' AS record_type,  
            CAST(zone_id AS VARCHAR) AS id,  
            zone_name AS name,
            (SELECT COUNT(*) FROM user_master WHERE REPLACE(zone, ' ', '') = REPLACE(zone_name, ' ', '') AND designation = @fullDesignation) AS user_count
        FROM Zone_master
  
        UNION ALL
  
        -- Filtered states  
        SELECT   
            'STATE' AS record_type,  
            CAST(s.state_id AS VARCHAR),  
            s.state_name,
            (SELECT COUNT(*) FROM user_master WHERE REPLACE(state, ' ', '') = REPLACE(s.state_name, ' ', '') AND designation = @fullDesignation) AS user_count
        FROM State_master s  
        WHERE (@selectedZone IS NULL OR @selectedZone = 'ALL' OR @selectedZone = '')  
           OR s.zone_id IN (SELECT TRY_CAST(value AS INT) FROM STRING_SPLIT(@selectedZone, ','))  
  
        UNION ALL
  
        -- Filtered cities  
        SELECT   
            'CITY' AS record_type,  
            CAST(c.city_id AS VARCHAR),  
            c.city_name,
            (SELECT COUNT(*) FROM user_master WHERE REPLACE(city, ' ', '') = REPLACE(c.city_name, ' ', '') AND designation = @fullDesignation) AS user_count
        FROM City_master c  
        WHERE (  
            @selectedState IS NOT NULL AND @selectedState != 'ALL' AND   
            c.state_id IN (SELECT TRY_CAST(value AS INT) FROM STRING_SPLIT(@selectedState, ','))  
        )  
        OR (  
            (@selectedState IS NULL OR @selectedState = 'ALL' OR @selectedState = '') AND   
            @selectedZone IS NOT NULL AND @selectedZone != 'ALL' AND   
            EXISTS (  
                SELECT 1 FROM State_master s   
                WHERE s.state_id = c.state_id   
                  AND s.zone_id IN (SELECT TRY_CAST(value AS INT) FROM STRING_SPLIT(@selectedZone, ','))  
            )  
        )  
        OR (  
            (@selectedState IS NULL OR @selectedState = 'ALL' OR @selectedState = '') AND   
            (@selectedZone IS NULL OR @selectedZone = 'ALL' OR @selectedZone = '')  
        )  
    ) AS CombinedData  
END;

--EXEC ops_get_zone_state_city_filter_data '', '','','cm';
--EXEC ops_get_zone_state_city_filter_data '4,5', '','','ce';
--EXEC ops_get_zone_state_city_filter_data '4,5', '6,7','','ce';
--EXEC ops_get_zone_state_city_filter_data 'west', '','','ce';
