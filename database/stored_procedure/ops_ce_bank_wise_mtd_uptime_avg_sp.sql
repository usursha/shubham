CREATE PROCEDURE ops_ce_bank_wise_mtd_uptime_avg  
(  
    @ce_user_id VARCHAR(50),  
    @bank_name VARCHAR(50) = NULL  
)  
AS  
BEGIN  
    WITH BankATMs AS (  
        SELECT DISTINCT am.atm_code  as atm_id
        FROM atm_ce_mappings acms  
        JOIN atm_master am ON acms.atm_id = am.id   
        JOIN user_master umm ON acms.ce_id = umm.id  
        WHERE umm.username =  @ce_user_id 
        AND (@bank_name IS NULL OR @bank_name = '' OR am.bank_name = @bank_name)  
		--select atm_id
		--from atm_ce_mapping acm left join atm_master am
		--on acm.atm_id = am.atm_code
		--where ce_user_id=@ce_user_id and (@bank_name IS NULL OR @bank_name = '' OR am.bank_name = @bank_name)
    )  
    SELECT   
        1 AS sr_no,  
        AVG(CAST(aud.monthtotilldateuptime AS DECIMAL(10,2))) AS mtd_uptime  
    FROM atm_uptime_data aud  
    JOIN BankATMs ba ON aud.atmid = ba.atm_id  
    WHERE aud.date = CONVERT(DATE, DATEADD(DAY, -1, GETDATE()));  
END;

--exec ops_ce_wise_bank_list 'mahesh.patil'
--exec ops_ce_bank_wise_mtd_uptime_avg 'mahesh.patil','Axis Bank Non DFS'