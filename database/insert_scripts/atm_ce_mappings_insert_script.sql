--select * from atm_ce_mappings
--truncate table atm_ce_mappings
--14/07/23 -(14687 rows affected)
INSERT INTO atm_ce_mappings (atm_id, ce_id, created_by, created_date, last_modified_by, last_modified_date)
SELECT
    am.id AS atm_id,
    um_ce.id AS ce_id,
    'system' AS created_by,
    GETDATE() AS created_date,
    'sachin.sonawane' AS last_modified_by,
    GETDATE() AS last_modified_date
FROM atm_ce_mapping acm
left JOIN atm_master am ON acm.atm_id = am.atm_code
left JOIN user_master um_ce ON acm.ce_user_id = um_ce.username order by atm_id;



