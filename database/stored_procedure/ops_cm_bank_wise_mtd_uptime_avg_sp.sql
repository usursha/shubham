ALTER PROCEDURE ops_cm_bank_wise_mtd_uptime_avg  
(  
    @cm_user_id VARCHAR(50),  
    @bank_name VARCHAR(50) = NULL  
)  
AS  
BEGIN  
    WITH BankATMs AS (  
        SELECT DISTINCT am.atm_code  
        FROM atm_ce_mappings acms  
        JOIN atm_master am ON acms.atm_id = am.id  
        JOIN user_mapping um ON acms.ce_id = um.user_id  
        JOIN user_master umm ON um.manager_id = umm.id  
        WHERE umm.username =  @cm_user_id 
        AND (@bank_name IS NULL OR @bank_name = '' OR am.bank_name = @bank_name)  
    )  
    SELECT   
        1 AS sr_no,  
        AVG(CAST(aud.monthtotilldateuptime AS DECIMAL(10,2))) AS mtd_uptime  
    FROM atm_uptime_data aud  
    JOIN BankATMs ba ON aud.atmid = ba.atm_code  
    WHERE aud.date = CONVERT(DATE, DATEADD(DAY, -1, GETDATE()));  
END;

select * from atm_ce_mapping order by insert_time,create_time
select * from atm_ce_mappings


--exec ops_cm_wise_bank_list 'nitin.waghmare'
--exec ops_cm_bank_wise_mtd_uptime_avg 'nitin.waghmare',''

--SELECT DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS 
--WHERE TABLE_NAME = 'atm_uptime_data' AND COLUMN_NAME = 'date';

--SELECT 
--    AVG(CAST(aud.monthtotilldateuptime AS DECIMAL(10,2))) AS avg_mtd_uptime
--FROM atm_uptime_data aud
--WHERE aud.atmid IN (
--    SELECT DISTINCT am.atm_code
--    FROM atm_ce_mappings acms
--    JOIN atm_master am ON acms.atm_id = am.id
--    JOIN user_mapping um ON acms.ce_id = um.user_id
--    JOIN user_master umm ON um.manager_id = umm.id
--    WHERE umm.username = 'nitin.waghmare'
--    AND am.bank_name = 'Axis Bank Non DFS'
--)
--AND aud.date = CONVERT(DATE, DATEADD(DAY, -1, GETDATE()));





		


