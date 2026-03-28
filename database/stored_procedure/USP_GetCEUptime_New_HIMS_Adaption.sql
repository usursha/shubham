CREATE OR ALTER PROCEDURE [dbo].[USP_GetCEUptime]    
(    
    @ce_user_id VARCHAR(100)    
)    
AS    
BEGIN    
    -- Check if CE exists
    IF EXISTS(
        SELECT 1 
        FROM atm_ce_mapping acm WITH (NOLOCK)
        WHERE acm.ce_user_id = @ce_user_id 
    )
    BEGIN
        -- Check if there's uptime data for yesterday
        IF EXISTS(
            SELECT 1
            FROM atm_uptime_data aud WITH (NOLOCK) 
            JOIN atm_ce_mapping acm WITH (NOLOCK) ON aud.atmid = acm.atm_id
            WHERE acm.ce_user_id = @ce_user_id 
                AND aud.date = CONVERT(DATE, DATEADD(DAY, -1, GETDATE()))
                AND aud.monthtotilldateuptime IS NOT NULL
        )
        BEGIN
            -- Return average uptime
            SELECT 
                1 AS sr_no, 
                ISNULL(AVG(TRY_CAST(aud.monthtotilldateuptime AS DECIMAL(10,2))), 0.0) AS uptime 
            FROM atm_uptime_data aud WITH (NOLOCK) 
            JOIN atm_ce_mapping acm WITH (NOLOCK) ON aud.atmid = acm.atm_id
            WHERE acm.ce_user_id = @ce_user_id 
                AND aud.date = CONVERT(DATE, DATEADD(DAY, -1, GETDATE()));
        END
        ELSE
        BEGIN
            -- CE exists but no uptime data for yesterday
            SELECT 
                1 AS sr_no,
                NULL AS uptime;  -- NULL indicates "no data"
        END
    END
    ELSE
    BEGIN
        -- CE doesn't exist
        SELECT 
            1 AS sr_no,
            NULL AS uptime;
    END
END

--EXEC USP_GetCEUptime 'mujawar.hossain'
