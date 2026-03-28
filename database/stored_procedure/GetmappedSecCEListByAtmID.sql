
 -- EXEC [GetmappedSecCEListByAtmID] 'nitin.waghmare', 'ganesh.devkule','APCN65209'

CREATE OR ALTER PROCEDURE [dbo].[GetmappedSecCEListByAtmID]
    @ManagerUsername VARCHAR(100),
    @ExcludeCEUsername VARCHAR(100),
    @atmId VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    -- Case 1: @atmId is NOT NULL - Filter by ATM and order by distance
    IF @atmId IS NOT NULL
    BEGIN
        SELECT
            ROW_NUMBER() OVER (
                ORDER BY
                    -- Ordering by the distance from the new table
                    rah.distance
            ) AS sr_no,
            um.id AS ce_id,
            um.username AS ce_user_id,
            um.full_name AS ce_full_name,
            um.home_address AS address,
            um.city AS city,
            rah.distance AS atm_distance,
            COUNT(DISTINCT temp_map.atm_id) AS mapped_atm,
            COUNT(DISTINCT assign_map.atm_id) AS assigned_atm,
            100 - (
                COUNT(DISTINCT temp_map.atm_id) + COUNT(DISTINCT assign_map.atm_id)
            ) AS remaining_atm,
            ISNULL(('https://ops360dev.hitachi-payments.com/ops/gateway/user-service/view/' + img.file_name), '') AS ce_profile
        FROM user_master AS um
        INNER JOIN user_mapping AS map ON um.id = map.user_id
        INNER JOIN user_master AS mgr ON map.manager_id = mgr.id
        LEFT JOIN image AS img ON um.username = img.username
        LEFT JOIN atm_ce_mappings AS temp_map ON temp_map.temporary_ce_id = um.id
        LEFT JOIN atm_ce_mappings AS assign_map ON assign_map.ce_id = um.id AND assign_map.temporary_ce_id IS NULL
        
        -- Join to the history table to get the distance for a specific ATM
        LEFT JOIN atm_reassignment_history_atm_wise AS rah 
            ON rah.atm_code = @atmId AND rah.new_ce_user_id = um.username
        
        WHERE
            mgr.username = @ManagerUsername
            AND um.username <> @ExcludeCEUsername
        GROUP BY
            um.id, um.username, um.full_name, um.home_address, img.file_name, um.city, rah.distance;
    END

    -- Case 2: @atmId IS NULL - Return a random list of all secondary CEs
    ELSE
    BEGIN
        SELECT
            ROW_NUMBER() OVER (ORDER BY NEWID()) AS sr_no, -- Orders randomly
            um.id AS ce_id,
            um.username AS ce_user_id,
            um.full_name AS ce_full_name,
            um.home_address AS address,
            um.city AS city,
            '' AS atm_distance,
            COUNT(DISTINCT temp_map.atm_id) AS mapped_atm,
            COUNT(DISTINCT assign_map.atm_id) AS assigned_atm,
            100 - (
                COUNT(DISTINCT temp_map.atm_id) + COUNT(DISTINCT assign_map.atm_id)
            ) AS remaining_atm,
            ISNULL(('https://ops360dev.hitachi-payments.com/ops/gateway/user-service/view/' + img.file_name), '') AS ce_profile
        FROM user_master AS um
        INNER JOIN user_mapping AS map ON um.id = map.user_id
        INNER JOIN user_master AS mgr ON map.manager_id = mgr.id
        LEFT JOIN image AS img ON um.username = img.username
        LEFT JOIN atm_ce_mappings AS temp_map ON temp_map.temporary_ce_id = um.id
        LEFT JOIN atm_ce_mappings AS assign_map ON assign_map.ce_id = um.id AND assign_map.temporary_ce_id IS NULL
        
        -- Added this join to provide the distance column, which will be NULL
        LEFT JOIN atm_reassignment_history_atm_wise AS rah 
            ON rah.id = um.id
        
        WHERE
            mgr.username = @ManagerUsername
            AND um.username <> @ExcludeCEUsername
        GROUP BY
            um.id, um.username, um.full_name, um.home_address, img.file_name, um.city, rah.distance;
    END
END