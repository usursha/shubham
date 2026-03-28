CREATE PROCEDURE ops_cm_wise_bank_list(
    @cm_user_id VARCHAR(50)
)
AS
BEGIN
    WITH DistinctBanks AS (
        SELECT DISTINCT am.bank_name
        FROM atm_ce_mappings acms
        JOIN atm_master am ON acms.atm_id = am.id
        JOIN user_mapping um ON acms.ce_id = um.user_id
        JOIN user_master umm ON um.manager_id = umm.id
        WHERE umm.username = @cm_user_id
    )
    SELECT ROW_NUMBER() OVER (ORDER BY bank_name) AS sr_no, bank_name
    FROM DistinctBanks;
END;



--exec ops_cm_wise_bank_list 'nitin.waghmare'