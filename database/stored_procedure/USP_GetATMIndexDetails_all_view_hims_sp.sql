--EXEC [USP_GetATMIndexDetails] 'CPRH69803';    
ALTER      procedure  [dbo].[USP_GetATMIndexDetails]              
(              
@atm_id varchar(100)              
)              
as              
begin         
    
-- Trim and validate ATM ID    
    IF @atm_id IS NULL OR LTRIM(RTRIM(@atm_id)) = ''    
    BEGIN    
        -- Return empty result set    
        SELECT TOP 0    
            '' AS sr_no, '' AS atm_id, '' AS atm_vpi_id, '' AS psid, '' AS paid,    
            '' AS serial_no, '' AS bank_account, '' AS sourcing_strategy,    
            '' AS site_type, '' AS site_classification, '' AS site_category,    
            '' AS project_type, '' AS atm_crm_upi, '' AS atm_oem, '' AS tech_live_date,    
            '' AS cash_live_date, '' AS atm_handover_date, '' AS closure_date,    
            '' AS address, '' AS city, '' AS pincode, '' AS district,    
            '' AS state, '' AS site_latitude, '' AS site_longitude, '' AS circle;    
        RETURN;    
    END    
    
    DECLARE @source VARCHAR(50);    
    
    SELECT @source = source FROM atm_master WHERE atm_code = @atm_id;    
    
    IF @source IS NULL    
    BEGIN    
        -- Return empty result set    
        SELECT TOP 0    
            '' AS sr_no, '' AS atm_id, '' AS atm_vpi_id, '' AS psid, '' AS paid,    
            '' AS serial_no, '' AS bank_account, '' AS sourcing_strategy,    
            '' AS site_type, '' AS site_classification, '' AS site_category,    
            '' AS project_type, '' AS atm_crm_upi, '' AS atm_oem, '' AS tech_live_date,    
            '' AS cash_live_date, '' AS atm_handover_date, '' AS closure_date,    
            '' AS address, '' AS city, '' AS pincode, '' AS district,    
            '' AS state, '' AS site_latitude, '' AS site_longitude, '' AS circle;    
        RETURN;    
    END    
select @source= source from atm_master where atm_code=@atm_id;    
IF @source= 'synergy'    
BEGIN    
 select distinct top 1 1 sr_no,equipmentid as atm_id,'' atm_vpi_id,site_code_3 psid,'' paid,              
 '' serial_no,C_ATM.customer bank_account,'' sourcing_strategy,              
 '' site_type,'' site_classification,site site_category,               
 '' project_type,'' atm_crm_upi,'' atm_oem,site_live_date tech_live_date,''cash_live_date,'' atm_handover_date, ISNULL(site_close_date,'') closure_date,              
 address,city,      
 --'' pincode,       
 ISNULL(RS.pin_code, '') AS pincode,      
 city district,state,site_lat site_latitude,site_long  site_longitude,state circle              
 from get_open_ticket_data C_ATM with(nolock)              
 join ref_asset RA with(nolock) on RA.atm_code=C_ATM.equipmentid              
 join ref_site RS with(nolock) on RS.site_id=RA.site_id       
 --JOIN crm_ATMMaster CAM WITH(NOLOCK) ON CAM.[ATM ID] = C_ATM.equipmentid      
              
 WHERE C_ATM.equipmentid = @atm_id               
end    
ELSE    
begin    
 --For atm source hims    
 select distinct top 1 1 sr_no,equipmentid as atm_id,'' atm_vpi_id,site_code_3 psid,'' paid,              
 '' serial_no,C_ATM.customer bank_account,'' sourcing_strategy,              
 '' site_type,'' site_classification,site site_category,               
 '' project_type,'' atm_crm_upi,'' atm_oem,site_live_date tech_live_date,''cash_live_date,'' atm_handover_date, ISNULL(site_close_date,'') closure_date,              
 address,city,      
 --'' pincode,       
 ISNULL(RS.pin_code, '') AS pincode,      
 city district,state,site_lat site_latitude,site_long  site_longitude,state circle              
 from all_ticket_details_hims C_ATM with(nolock)              
 join ref_asset RA with(nolock) on RA.atm_code=C_ATM.equipmentid              
 join ref_site RS with(nolock) on RS.site_id=RA.site_id       
 --JOIN crm_ATMMaster CAM WITH(NOLOCK) ON CAM.[ATM ID] = C_ATM.equipmentid      
              
 WHERE C_ATM.equipmentid = @atm_id       
end    
end    