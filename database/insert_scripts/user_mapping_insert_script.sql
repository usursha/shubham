-- Insert ce mapping
--truncate table user_mapping
--14/07/25
--ce - cm (297 rows affected)

-- cm - scm (44 rows affected)

--scm -rcm (14 rows affected)
INSERT INTO user_mapping (user_id, manager_id, created_by, created_date, last_modified_by, last_modified_date)
SELECT distinct
    um_ce.id AS user_id, 
    um_cm.id AS manager_id, 
    'system' AS created_by, 
    GETDATE() AS created_date,
	'sachin.sonawane' AS last_modified_by, 
    GETDATE() AS last_modified_date
FROM atm_ce_mapping acm
JOIN user_master um_ce ON acm.ce_user_id = um_ce.username
JOIN user_master um_cm ON acm.cm_user_id = um_cm.username
WHERE um_ce.designation = 'Channel Executive' AND um_cm.designation = 'Channel Manager';

--Insert Cm mapping
INSERT INTO user_mapping (user_id, manager_id, created_by, created_date, last_modified_by, last_modified_date)
SELECT distinct
    um_cm.id AS user_id, 
    um_scm.id AS manager_id, 
    'system' AS created_by, 
    GETDATE() AS created_date,
	'sachin.sonawane' AS last_modified_by, 
    GETDATE() AS last_modified_date
FROM atm_ce_mapping acm
JOIN user_master um_cm ON acm.cm_user_id = um_cm.username
JOIN user_master um_scm ON acm.scm_user_id = um_scm.username
WHERE um_cm.designation = 'Channel Manager' AND um_scm.designation = 'State Channel Manager';

--Insert scm mapping
INSERT INTO user_mapping (user_id, manager_id, created_by, created_date, last_modified_by, last_modified_date)
SELECT distinct
    um_scm.id AS user_id, 
    um_rcm.id AS manager_id, 
    'system' AS created_by, 
    GETDATE() AS created_date,
	'sachin.sonawane' AS last_modified_by, 
    GETDATE() AS last_modified_date
FROM atm_ce_mapping acm
JOIN user_master um_scm ON acm.scm_user_id = um_scm.username
JOIN user_master um_rcm ON acm.rcm_user_id = um_rcm.username
WHERE um_scm.designation = 'State Channel Manager' AND um_rcm.designation = 'Zonal Head';
