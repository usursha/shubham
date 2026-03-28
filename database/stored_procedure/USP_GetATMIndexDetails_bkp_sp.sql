CREATE    procedure  [dbo].[USP_GetATMIndexDetails]          
(          
@atm_id varchar(100)          
)          
as          
begin          
          
select distinct top 1 1 sr_no,equipmentid as atm_id,'' atm_vpi_id,site_code_3 psid,'' paid,          
'' serial_no,C_ATM.customer bank_account,'' sourcing_strategy,          
'' site_type,'' site_classification,site site_category,           
'' project_type,'' atm_crm_upi,'' atm_oem,site_live_date tech_live_date,''cash_live_date,'' atm_handover_date, site_close_date closure_date,          
address,city,  
--'' pincode,   
ISNULL(RS.pin_code, '') AS pincode,  
city district,state,site_lat site_latitude,site_long  site_longitude,state circle          
from get_open_ticket_data C_ATM with(nolock)          
join ref_asset RA with(nolock) on RA.atm_code=C_ATM.equipmentid          
join ref_site RS with(nolock) on RS.site_id=RA.site_id   
--JOIN crm_ATMMaster CAM WITH(NOLOCK) ON CAM.[ATM ID] = C_ATM.equipmentid  
          
  -- WHERE C_ATM.equipmentid = @atm_id        
where equipmentid= @atm_id          
          
end 