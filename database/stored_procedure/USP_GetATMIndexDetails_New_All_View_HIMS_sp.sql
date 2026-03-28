  
--------------------------------------------------------------------------------------------------  
  
    
CREATE or ALTER  PROCEDURE [dbo].[USP_GetATMIndexDetails_New]    
(    
    @atm_id varchar(100)    
)    
AS    
BEGIN    
    -- Trim and validate ATM ID    
    IF @atm_id IS NULL OR LTRIM(RTRIM(@atm_id)) = ''    
    BEGIN    
        SELECT TOP 0    
            NULL AS sr_no, '' AS atm_id, '' AS atm_vpi_id, '' AS psid, '' AS paid,    
            '' AS serial_no, '' AS bank_account, '' AS sourcing_strategy,    
            '' AS site_type, '' AS site_classification, '' AS site_category,    
            '' AS project_type, '' AS atm_crm_upi, '' AS atm_oem,     
            NULL AS tech_live_date, NULL AS cash_live_date, NULL AS atm_handover_date, NULL AS closure_date,    
            '' AS address, '' AS city, '' AS pincode, '' AS district,    
            '' AS state, '' AS site_latitude, '' AS site_longitude, '' AS circle,    
            '' AS site_name, '' AS atm_status, '' AS parent_branch,    
            '' AS site_access_hours, '' AS landlord_name, '' AS contact_number,    
            '' AS landlord_city, '' AS landlord_email_id,    
            '' AS parent_city, '' AS parent_pin_code, '' AS parent_district,    
            '' AS parent_address, '' AS parent_state, '' AS parent_circle;    
        RETURN;    
    END    
        
    DECLARE @source VARCHAR(50);    
        
    SELECT @source = source FROM atm_master WHERE atm_code = @atm_id;    
        
    IF @source IS NULL    
    BEGIN    
        SELECT TOP 0    
            NULL AS sr_no, '' AS atm_id, '' AS atm_vpi_id, '' AS psid, '' AS paid,    
            '' AS serial_no, '' AS bank_account, '' AS sourcing_strategy,    
            '' AS site_type, '' AS site_classification, '' AS site_category,    
            '' AS project_type, '' AS atm_crm_upi, '' AS atm_oem,     
            NULL AS tech_live_date, NULL AS cash_live_date, NULL AS atm_handover_date, NULL AS closure_date,    
            '' AS address, '' AS city, '' AS pincode, '' AS district,    
            '' AS state, '' AS site_latitude, '' AS site_longitude, '' AS circle,    
            '' AS site_name, '' AS atm_status, '' AS parent_branch,    
            '' AS site_access_hours, '' AS landlord_name, '' AS contact_number,    
            '' AS landlord_city, '' AS landlord_email_id,    
            '' AS parent_city, '' AS parent_pin_code, '' AS parent_district,    
            '' AS parent_address, '' AS parent_state, '' AS parent_circle;    
        RETURN;    
    END    
        
    IF @source = 'synergy'    
    BEGIN    
        SELECT DISTINCT TOP 1     
            1 AS sr_no,    
            equipmentid AS atm_id,    
            '' AS atm_vpi_id,    
            site_code_3 AS psid,    
            '' AS paid,    
            '' AS serial_no,    
            C_ATM.customer AS bank_account,    
            '' AS sourcing_strategy,    
            '' AS site_type,    
            '' AS site_classification,    
            site AS site_category,    
            '' AS project_type,    
            '' AS atm_crm_upi,    
            '' AS atm_oem,    
            CASE WHEN ISDATE(site_live_date) = 1 THEN CAST(site_live_date AS DATE) ELSE NULL END AS tech_live_date,    
            '' AS cash_live_date,    
            '' AS atm_handover_date,    
            ISNULL(CASE WHEN ISDATE(site_close_date) = 1 THEN CAST(site_close_date AS DATE) END, '') AS closure_date,    
            address,    
            city,    
            ISNULL(RS.pin_code, '') AS pincode,    
            city AS district,    
            state,    
            site_lat AS site_latitude,    
            site_long AS site_longitude,    
            state AS circle,    
            '' AS site_name,    
            '' AS atm_status,    
            '' AS parent_branch,    
            '' AS site_access_hours,    
            '' AS landlord_name,    
            '' AS contact_number,    
            '' AS landlord_city,    
            '' AS landlord_email_id,    
            '' AS parent_city,    
            '' AS parent_pin_code,    
            '' AS parent_district,    
            '' AS parent_address,    
            '' AS parent_state,    
            '' AS parent_circle    
        FROM get_open_ticket_data C_ATM WITH(NOLOCK)    
        JOIN ref_asset RA WITH(NOLOCK) ON RA.atm_code = C_ATM.equipmentid    
        JOIN ref_site RS WITH(NOLOCK) ON RS.site_id = RA.site_id    
        WHERE C_ATM.equipmentid = @atm_id    
    END    
    ELSE    
    BEGIN    
        SELECT DISTINCT TOP 1     
            1 AS sr_no,    
            equipmentid AS atm_id,    
            '' AS atm_vpi_id,    
            site_code_3 AS psid,    
            '' AS paid,    
            '' AS serial_no,    
            C_ATM.customer AS bank_account,    
            '' AS sourcing_strategy,    
            '' AS site_type,    
            '' AS site_classification,    
            site AS site_category,    
            '' AS project_type,    
            '' AS atm_crm_upi,    
            '' AS atm_oem,    
            CASE WHEN ISDATE(site_live_date) = 1 THEN CAST(site_live_date AS DATE) ELSE NULL END AS tech_live_date,    
            '' AS cash_live_date,    
            '' AS atm_handover_date,    
            ISNULL(CASE WHEN ISDATE(site_close_date) = 1 THEN CAST(site_close_date AS DATE) END, '') AS closure_date,    
            address,    
            city,    
            ISNULL(RS.pin_code, '') AS pincode,    
            city AS district,    
            state,    
            site_lat AS site_latitude,    
            site_long AS site_longitude,    
            state AS circle,    
            '' AS site_name,    
            '' AS atm_status,    
            '' AS parent_branch,    
            '' AS site_access_hours,    
            '' AS landlord_name,    
            '' AS contact_number,    
            '' AS landlord_city,    
            '' AS landlord_email_id,    
            '' AS parent_city,    
            '' AS parent_pin_code,    
            '' AS parent_district,    
            '' AS parent_address,    
            '' AS parent_state,    
            '' AS parent_circle    
        FROM  all_ticket_details_hims C_ATM WITH(NOLOCK)    
        JOIN ref_asset RA WITH(NOLOCK) ON RA.atm_code = C_ATM.equipmentid    
        JOIN ref_site RS WITH(NOLOCK) ON RS.site_id = RA.site_id    
        WHERE C_ATM.equipmentid = @atm_id    
    END    
END  
  
-------------------------------------------------------------------------------------------------------------  
  