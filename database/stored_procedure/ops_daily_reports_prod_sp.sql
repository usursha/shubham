                
            
--exec ops_daily_reports            
            
 CREATE procedure [dbo].[ops_daily_reports]                
 as                
 begin                
                
              
 exec OPS_SYNC_DB.dbo.[Usp_SYNC_CRM_servicerequest]                
         
 exec OPS_SYNC_DB.dbo. Usp_SYNC_CRM_sr_details   
  
 exec OPS_SYNC_DB.dbo.usp_syn_ops_closedate  
                 
                
 SELECT  distinct          
 SR.srno AS [Ticket Number],                
 GOTD.customer AS [BANK as per Synergy],                
 MBD.required_in_Ops360 AS [BANK as per Ops360],                
 GOTD.atmid AS [ATM ID],               
 GOTD.atmcategory as [ATM Category],              
 GOTD.Site AS [Site Type],                
 GOTD.Address AS [Address],                
 GOTD.City,                
 GOTD.State,                
 ACM.[zone] AS [Zone],                
 UMrc.display_name AS [Zonal Head],                
 UMsc.display_name AS [State Head],                
 UMcm.display_name AS [Channel Manager],                
 UMce.display_name AS [Channel Executive],                
 UMhd.display_name AS [Field Service Coordinator],                
 --E.[owner] AS [Owner],                
 case        
   when ISNULL(E.subcall_type,'')='' and GOTD.subcalltype ='BLM' then 'Pending for Dispatch'                    
   when ISNULL(E.subcall_type,'')='' and GOTD.subcalltype='HD;PENDING' then 'Pending for Dispatch'                    
   when ISNULL(E.subcall_type,'')='' and GOTD.subcalltype ='HD;PENDING;' then 'Pending for Dispatch'                    
   when ISNULL(E.subcall_type,'')='' and GOTD.subcalltype='HD;BLM-Reallocation pending' then 'Verification Pending'                    
   when ISNULL(E.subcall_type,'')='' and GOTD.subcalltype='HD;Reallocation Pending;' then 'Verification Pending'                    
   when ISNULL(E.subcall_type,'')='' and GOTD.subcalltype='HD-SLM; Reallocation Pending' then 'Verification Pending'                    
 else E.[owner] end as [Owner],        
 --CASE WHEN ISNULL(E.subcall_type,'')='' THEN GOTD.subcalltype ELSE E.subcall_type END AS SubCall,          
 GOTD.subcalltype AS SubCall,    
 EM.eventcode AS  [Event Code],                
 GOTD.vendor AS Vendor,                
 DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE())) [Downtime (Hours/Min)],                
 CASE                 
  WHEN DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE()))< 2 THEN '0-2 Hours'                 
  WHEN DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE()))>= 2 AND  DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE())) < 4 THEN '2-4 Hours'                
  WHEN DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE()))>= 4 AND  DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE())) < 6 THEN '4-6 Hours'                
  WHEN DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE()))>= 6 AND  DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE())) < 8 THEN '6-8 Hours'                
  WHEN DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE()))>= 8 AND  DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE())) < 12 THEN '8-12 Hours'                
  WHEN DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE()))>= 12 AND  DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE())) < 24 THEN '12-24 Hours'                
  WHEN DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE()))>= 24 AND  DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE())) < 28 THEN '24-28 Hours'                
  WHEN DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE()))>= 28 AND  DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE())) < 48 THEN '28-48 Hours'                
  WHEN DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE()))>= 48 AND  DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE())) < 72 THEN '48-72 Hours'                
  WHEN DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,GETDATE()))>= 72 THEN '72 Hours'                
  ELSE NULL END AS [Downtime (Bucket)],                
 FORMAT(CAST(SR.OpenDate AS DATETIME),'dd-MM-yyyy HH:mm') AS [Ticket Created Date & Time],                
 4 [Expected TaT],                
 SR.ActualStartDate AS [First Dispatch Date & Time],            
 '' [Re-allocated Docket No],            
 SRD.Lastsubcltypeby AS [Last Allocated By],            
 SRD.Lastsubcltypedt AS [Last Allocated Date & Time],            
    FORMAT(CAST(case                 
 when created_date<=last_modified_date then last_modified_date                
 else created_date end as datetime),'dd-MM-yyyy HH:mm')  AS [CE's Action Date & Time],                
    ISNULL(FORMAT(CAST(E.eta_date_time AS DATETIME),'dd-MM-yyyy HH:mm'),'Not Available') AS [CE ETA Updated Date & Time],                
 isnull(FORMAT(CAST(SR.CloseDate AS DATETIME),'dd-MM-yyyy HH:mm'),'') AS [Call Close Date & Time],                
 CASE                 
 WHEN DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,''))<=4 THEN 'Within TaT'                
 WHEN DATEDIFF(hh,SR.OpenDate,isnull(SR.CloseDate,''))>=4 THEN 'Out of TaT'                
 ELSE NULL END AS [Call Close within TaT/Out of TaT],                
 ISNULL(E.customer_remark,'') AS [Customer Remarks],                
 ISNULL(e.internal_remark,'') AS [CE Internal Remarks],                
 SRD.Act_CreatedDate AS [Last Activity Date & Time],            
 GOTD.lastcomment_curr AS [Last comment as per Synergy],             
 convert(varchar,SR.flag,120) AS [Next Follow up Date & Time],            
 --GOTD.lastcomment_all AS [Synergy-History of Comments],              
 [dbo].[udf_StripHTML](SRD.AllAct_Comments) AS [Action Taken],            
            
 CASE                
  --WHEN SR.Status='Open' AND E.atm_id IS NOT NULL AND ISNULL(E.eta_date_time,GETDATE()) > GETDATE() THEN 'Updated'                
  --WHEN SR.Status='Open' AND T.atm_id IS NOT NULL AND ISNULL(E.eta_date_time,GETDATE()) > GETDATE() THEN 'Updated'                
  --WHEN SR.Status='Open' AND E.atm_id IS NOT NULL AND E.subcall_type='Data;ATM Transacting;' THEN 'Updated'                
  --WHEN SR.Status='Open' AND ISNULL(E.eta_date_time,GETDATE()) < GETDATE() THEN 'Time Out'                
           
   WHEN SR.Status='Open' AND E.atm_id IS NOT NULL AND E.eta_date_time IS NULL OR E.eta_date_time > GETDATE() THEN 'Updated'                
   WHEN SR.Status='Open' AND T.atm_id IS NOT NULL AND E.eta_date_time IS NULL OR E.eta_date_time > GETDATE() THEN 'Updated'                                     
   WHEN SR.Status='Open' AND E.atm_id IS NOT NULL AND E.eta_date_time IS NULL and SCT.[is_updated]=1 THEN 'Updated'                      
   WHEN SR.Status='Open' AND T.atm_id IS NOT NULL AND E.eta_date_time IS NULL and SCT.[is_updated]=1 THEN 'Updated'                                 
   WHEN SR.Status='Open' AND E.eta_date_time < GETDATE() THEN 'Time Out'                      
   ELSE SR.Status        
   END AS [Ticket Status (Open/Updated/Time Out/Close)]                
                
                 
 FROM OPS_SYNC_DB.dbo.servicerequest SR WITH(NOLOCK)            
 JOIN OPS_SYNC_DB.dbo.sr_details SRD with(NOLOCK) ON SRD.srno_det=SR.SrNo              
 JOIN atm_ce_mapping ACM WITH(NOLOCK) ON ACM.atm_id=SR.EquipID              
 JOIN get_open_ticket_data GOTD  WITH(NOLOCK) ON GOTD.atmid=ACM.atm_id AND GOTD.srno=SR.SrNo                
 LEFT join eventcode_mast EM WITH(NOLOCK) ON REPLACE(LTRIM(RTRIM(EM.eventcode)),'  ',' ')=REPLACE(LTRIM(RTRIM(GOTD.eventcode)),'  ',' ')         
 LEFT JOIN eta E WITH(NOLOCK) ON E.ticket_number=GOTD.srno and E.atm_id= GOTD.atmid        
 left JOIN master_bank_details MBD WITH(NOLOCK) ON MBD.as_per_Synergy=GOTD.customer                
 LEFT JOIN  travel (NOLOCK) T ON T.atm_id = GOTD.atmid AND T.ticket_no = GOTD.srno                 
 LEFT JOIN user_mast UMce WITH(NOLOCK) ON UMce.username=ACM.ce_user_id                
 LEFT JOIN user_mast UMcm WITH(NOLOCK) ON UMcm.username=ACM.cm_user_id                
 LEFT JOIN user_mast UMsc WITH(NOLOCK) ON UMsc.username=ACM.scm_user_id                
 LEFT JOIN user_mast UMrc WITH(NOLOCK) ON UMrc.username=ACM.rcm_user_id                
 LEFT JOIN user_mast UMhd WITH(NOLOCK) ON UMhd.username=ACM.hd_user_id              
 LEFT JOIN sub_call_type SCT (NOLOCk) ON SCT.owner_name=E.subcall_type            
        
                
                
 where GOTD.calltype='Complaint'        
 AND EM.isbreakdown=1         
  AND SR.OpenDate >=cast('2024-07-01' as datetime)        
 and SR.[Status]!='Close'          
 and GOTD.srno not like '%-S%'         
 and ACM.ce_user_id in (select distinct(ce_user_id)  from atm_ce_mapping where insert_time = cast('2025-01-07 19:03:00.000'  as datetime))      
 --- and E.[owner]!='Pending for Dispatch'        
 --and SR.srno like '2024-10-API-09357006'                
                 
        
             
             
 end