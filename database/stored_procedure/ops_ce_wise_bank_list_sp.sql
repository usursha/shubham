CREATE PROCEDURE ops_ce_wise_bank_list(
    @ce_user_id VARCHAR(50)
)
AS
BEGIN
    WITH DistinctBanks AS (
        SELECT DISTINCT am.bank_name as bank_name
        FROM atm_ce_mappings acms
        JOIN atm_master am ON acms.atm_id = am.id
        JOIN user_mapping um ON acms.ce_id = um.user_id
        JOIN user_master umm ON um.user_id = umm.id
        WHERE umm.username = @ce_user_id
    )
    --SELECT ROW_NUMBER() OVER (ORDER BY bank_name) AS sr_no, bank_name
		--select distinct am.bank_name as bank_name
		--from atm_ce_mapping acm left join atm_master am 
		--on  acm.atm_id=am.atm_code 
		--where ce_user_id=@ce_user_id
	--)
    
	SELECT ROW_NUMBER() OVER (ORDER BY bank_name) AS sr_no, bank_name
    FROM DistinctBanks;
END;


--exec ops_ce_wise_bank_list 'mahesh.patil'
--select acm.atm_id,am.bank_name from atm_ce_mapping acm left join atm_master am on  acm.atm_id=am.atm_code where ce_user_id='mahesh.patil'
--	select acm.atm_id,am.atm_code from atm_ce_mapping acm left join atm_master am on  acm.atm_id=am.atm_code where atm_code is null --ce_user_id='mahesh.patil'
--		select distinct acm.hd_user_id,am.username from atm_ce_mapping acm left join user_master am on  acm.hd_user_id=am.username where username is null and hd_user_id not like 'TBH%'--ce_user_id='mahesh.patil'
--		select top 1 * from user_master 