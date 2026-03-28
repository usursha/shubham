CREATE or ALTER  PROCEDURE [dbo].[USP_GetAtmTicketEvent]                                      
(                                                
 @username VARCHAR(100),                                                
 @atm_ticket_eventcode NVARCHAR(MAX)                                                
)                                                
AS                                                
BEGIN                                                
                                       
 SET NOCOUNT ON                                              
 DECLARE @Cnt INT                                                  
 DECLARE @Row INT                                                 
                                              
 CREATE TABLE #TEMP                                                  
 (                                                  
  iCNT INT IDENTITY(1,1),                                                  
  TICKET_ATM VARCHAR(200),                                                  
  atm_id VARCHAR(20),                                                  
  ticket_id VARCHAR(50),                                                  
  eventcode VARCHAR(100),                                                
  crm_eta_char VARCHAR(20),                                              
  crm_eta_time DATETIME,                                              
  priority_score DECIMAL(12,2),                                                
  ticket_time_char VARCHAR(20),                                              
  ticket_time_time DATETIME                                              
 )                                                  
                                                
                                                
 INSERT INTO #TEMP (TICKET_ATM)                                                  
 SELECT value FROM string_Split(@atm_ticket_eventcode,',')                                                  
 SET @Row = @@ROWCOUNT                                                  
 SET @Cnt = 1                                                  
                                              
 DECLARE @TICKET_ATM VARCHAR(200)                                              
 DECLARE @atm_id VARCHAR(20)                                                
 DECLARE @ticket_id VARCHAR(50)                                                 
 DECLARE @eventcode VARCHAR(100)                                              
 DECLARE @crm_eta_char VARCHAR(20)                                              
 DECLARE @ticket_time_char VARCHAR(20)                                              
                                                  
 WHILE @Cnt <= @Row                                               
  BEGIN                                              
   SET @TICKET_ATM = NULL                                              
   SET @atm_id = NULL                                              
   SET @ticket_id = NULL                                              
   SET @eventcode = NULL                                              
   SET @crm_eta_char = NULL                                              
   SET @ticket_time_char = NULL                                              
                                              
   SELECT                                              
    @TICKET_ATM = TICKET_ATM                                              
   FROM                                              
    #TEMP                                               
   WHERE                                              
    iCNT = @Cnt                                              
                                              
   SELECT                                              
    @atm_id = MAX(CASE WHEN ItemNumber = 1 THEN ItemValue END),                                              
    @ticket_id = MAX(CASE WHEN ItemNumber = 2 THEN ItemValue END),                                              
    @eventcode = MAX(CASE WHEN ItemNumber = 3 THEN ItemValue END),            
    @crm_eta_char = MAX(CASE WHEN ItemNumber = 4 THEN ItemValue END),          
    @ticket_time_char = MAX(CASE WHEN ItemNumber = 5 THEN ItemValue END)                                              
   FROM                                               
    dbo.DelimitedSplit8k(@TICKET_ATM, '|')                                    
                                
 PRINT 'CRM ETA | ' + @crm_eta_char                                  
                                              
   UPDATE #TEMP                                              
   SET                                              
    atm_id = @atm_id,               
    ticket_id = @ticket_id,                                                
    eventcode = REPLACE(LTRIM(RTRIM(@eventcode)),'  ',' '),                           
    crm_eta_char = @crm_eta_char,                                              
    ticket_time_char = @ticket_time_char                                              
  WHERE                                              
    iCNT = @Cnt                                              
                                              
   SET @Cnt = @Cnt + 1                         
  END                                              
                                              
 --UPDATE #TEMP                                                
 --SET atm_id = REVERSE(PARSENAME(REPLACE(REVERSE(TICKET_ATM),'|','.'),1)),                                                
 -- ticket_id = REVERSE(PARSENAME(REPLACE(REVERSE(TICKET_ATM),'|','.'),2)),                                                
 -- eventcode = REVERSE(PARSENAME(REPLACE(REVERSE(TICKET_ATM),'|','.'),3)),                                              
 -- crm_eta_char = REVERSE(PARSENAME(REPLACE(REVERSE(TICKET_ATM),'|','.'),4)),                                              
 -- ticket_time_char = REVERSE(PARSENAME(REPLACE(REVERSE(TICKET_ATM),'|','.'),5))                                              
                                             
 UPDATE #TEMP                                              
 SET                                               
  crm_eta_time = dbo.Ufn_Convert2Date(LEFT(crm_eta_char,10),'DD/MM/YYYY') +  dbo.Ufn_Convert2Time(RIGHT(crm_eta_char,5)+':00','HH:MM:SS'),                                              
  ticket_time_time = dbo.Ufn_Convert2Date(LEFT(ticket_time_char,10),'DD/MM/YYYY') +  dbo.Ufn_Convert2Time(RIGHT(ticket_time_char,5)+':00','HH:MM:SS')                                              
                                              
 INSERT INTO crm_ticket_fetch_log                                              
 (                                              
  username                                              
  ,atm_id                                              
  ,ticket_id                                              
  ,eventcode                                              
  ,ticket_start_time                                              
 )                                              
 SELECT                                              
  @username                                              
  ,atm_id                                              
  ,ISNULL(ticket_id, 'UNKNOWN')                                              
  ,eventcode                                              
  ,ticket_time_time                                              
 FROM                                              
  #TEMP  
    
  select * into #himsOpenTickets from [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Open];  
  select * into #himsCloseTickets from [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Close];  
                                              
 SELECT   distinct                                              
  D.atm_id atm_id,                                                
  D.ticket_id ticket_id,                       
  E.internal_remark,                      
 CASE WHEN TK.atm_id IS NULL THEN D.eventcode ELSE TK.Reason END eventcode,             
  ISNULL(ACTM.priority_score,5)*ISNULL(CM.priority_Score,5)*ISNULL(EC.priority_score,5) [priority_score],                                                
  ISNULL(EC.eventgroup,'Others') eventgroup,                                                
  ISNULL(EC.isbreakdown,0) isbreakdown,                     
  --CASE                                               
  -- --WHEN E.atm_id IS NOT NULL AND ISNULL(ISNULL(E.eta_date_time,crm_eta_time),GETDATE()) > GETDATE() THEN 1                                            
  -- WHEN E.atm_id IS NOT NULL AND ISNULL(E.eta_date_time,GETDATE()) > GETDATE() THEN 1                                             
  -- ---WHEN T.atm_id IS NOT NULL AND ISNULL(E.eta_date_time,GETDATE()) > GETDATE() THEN 1                                          
  -- WHEN E.atm_id IS NOT NULL AND ISNULL(E.eta_date_time,GETDATE()) > GETDATE() AND SCT.[is_updated]=1 THEN 1                                     
  -- ---WHEN T.atm_id IS NOT NULL AND ISNULL(E.eta_date_time,GETDATE()) > GETDATE()  AND SCT.[is_updated]=1 THEN 1                                       
  -- ELSE 0 END [is_updated],                             
                               
     CASE                                             
   --WHEN E.atm_id IS NOT NULL AND ISNULL(ISNULL(E.eta_date_time,crm_eta_time),GETDATE()) > GETDATE() THEN 1                                          
   WHEN E.atm_id IS NOT NULL AND E.eta_date_time IS NULL OR E.eta_date_time > GETDATE() THEN 1                             
   WHEN  T.atm_id IS NOT NULL AND E.eta_date_time IS NULL OR E.eta_date_time > GETDATE() THEN 1                                            
                            
  --- WHEN T.atm_id IS NOT NULL AND ISNULL(E.eta_date_time,GETDATE()) > GETDATE() THEN 1                         
   WHEN E.atm_id IS NOT NULL AND E.eta_date_time IS NULL and SCT.[is_updated]=1 THEN 1                                   
   WHEN T.atm_id IS NOT NULL AND E.eta_date_time IS NULL and SCT.[is_updated]=1 THEN 1                                     
   ELSE 0 END [is_updated],                            
                          
  --CASE WHEN ISNULL(ISNULL(E.eta_date_time,crm_eta_time),GETDATE()) > GETDATE() THEN 0 ELSE 1 END [is_updated],                                                
  CASE                                          
  --WHEN ISNULL(E.eta_date_time,GETDATE()) < GETDATE() THEN 1                                   
  --WHEN ISNULL(E.eta_date_time,GETDATE()) = GETDATE() THEN 0                                          
  --WHEN ISNULL(E.eta_date_time,GETDATE()) = GETDATE() OR SCT.[is_timed_out]=0  THEN 0                                       
                          
  WHEN E.eta_date_time is null and E.eta_date_time ='' THEN 0                                          
  WHEN E.eta_date_time is null and E.eta_date_time ='' and  SCT.[is_timed_out]=0  THEN 0                                       
  WHEN E.eta_date_time < GETDATE() THEN 1                                      
  ELSE 0 END [is_timed_out],                                                
  --CASE WHEN ISNULL(ISNULL(E.eta_date_time,crm_eta_time),GETDATE()) < GETDATE() THEN 1 ELSE 0 END [is_timed_out],                                              
  CASE WHEN isnull(T.travelling_to_site,0) = 1 or isnull(T.at_site,0) = 1 THEN 1 ELSE 0 END [is_travelling],                                                
  T.insert_time travel_time,                            
  ISNULL(DATEDIFF(hh,T.insert_time,T.travel_eta_datetime),0) travel_eta,                                              
 -- CASE WHEN (EC.ReportDisplay='Yes' OR TK.atm_id IS NOT NULL) THEN 1 ELSE 0 END as down_call,                     
                     
 ISNULL(EC.isbreakdown,0) as down_call,                    
 -- CONVERT(varchar(19),ISNULL(E.eta_date_time,crm_eta_time),121) as eta_date_time,                           
 --convert(nvarchar, FORMAT(ISNULL(E.eta_date_time,crm_eta_time), 'dd') + ' ' +FORMAT(ISNULL(E.eta_date_time,crm_eta_time), 'MMM') + ' ' + '''' + FORMAT(ISNULL(E.eta_date_time,crm_eta_time), 'yyyy')+ ', ' + FORMAT(ISNULL(E.eta_date_time,crm_eta_time), 'hh:mm tt')  ) as eta_date_time,       
 --FORMAT(ISNULL(E.eta_date_time, crm_eta_time), 'dd MMM yyyy, hh:mm tt') as eta_date_time,     
 convert(nvarchar, FORMAT(ISNULL(E.eta_date_time,crm_eta_time), 'dd') + ' ' +FORMAT(ISNULL(E.eta_date_time,crm_eta_time), 'MMM') + ' ' + '''' + FORMAT(ISNULL(E.eta_date_time,crm_eta_time), 'yyyy')+ ', ' + FORMAT(ISNULL(E.eta_date_time,crm_eta_time), 'hh:mm tt')  ) as eta_date_time,                           
  ISNULL(e.owner,'') as [owner],                                              
  --ISNULL(e.subcall_type,'') as subcall_type,                                              
  --CASE WHEN(am.source='synergy') then ISNULL(e.owner,'') WHEN am.source = 'hims' THEN COALESCE(GTDO.owner, GTDC.owner, '') else '' END as [owner],           
  CASE WHEN(am.source='synergy') then ISNULL(e.subcall_type,'') ELSE COALESCE(GTDO.subcalltype, GTDC.subcalltype, '') END as subcall_type,          
  CASE WHEN E.eta_date_time < GETDATE() THEN CONVERT(VARCHAR,DATEDIFF(minute, ISNULL(E.eta_date_time,crm_eta_time),GETDATE())/60)                                              
   + ':' + RIGHT('00'+CONVERT(VARCHAR,DATEDIFF(minute, ISNULL(E.eta_date_time,crm_eta_time),GETDATE())%60),2) + ' Hrs'                                   
   ELSE '' END eta_timeout,                      
  acm.ce_user_id ce_name,
  ISNULL(am.source,'') source,          
  Case when source='hims' then coalesce(GTDO.calltype,GTDC.calltype,'') end as calltype,
    um.full_name ce_full_name
 INTO                                               
  #SELECT                                              
 FROM                                                 
  #TEMP D               
 LEFT JOIN                                                
  eta (NOLOCK) E ON E.atm_id = D.atm_id AND E.ticket_number = D.ticket_id                                            
  LEFT  JOIN                                         
 sub_call_type SCT (NOLOCk) ON SCT.owner_name=E.subcall_type          
 LEFT JOIN          
 #himsOpenTickets GTDO (NOLOCK) ON GTDO.equipmentid = D.atm_id AND GTDO.srno=D.ticket_id          
 LEFT JOIN          
 #himsCloseTickets GTDC (NOLOCK) ON GTDC.equipmentid = D.atm_id AND GTDC.srno=D.ticket_id          
 LEFT JOIN          
 atm_master am (NOLOCK) ON am.atm_code=D.atm_id          
 LEFT JOIN                                                
  travel (NOLOCK) T ON T.atm_id = D.atm_id AND T.ticket_no = D.ticket_id                                                
 LEFT JOIN                                                
  eventcode_mast (NOLOCK) EC ON LTRIM(RTRIM(EC.eventcode)) = D.eventcode                                                
 LEFT JOIN                                                
  crm_ATMMaster (NOLOCK) CA ON CA.[ATM ID] = D.atm_id                                                
 LEFT JOIN                                                
  [ATMCategoryMast] (NOLOCK) ACTM ON ACTM.ATMCategoryName = CA.[ATM Category]                                                
 LEFT JOIN                                                
  [customer_mast] (NOLOCK) CM ON CM.account = CA.account                                               
 LEFT JOIN                                              
  [task] (NOLOCK) TK ON D.atm_id = TK.atm_id AND D.ticket_id = TK.ref_no                         
 Left JOIN                        
  [atm_ce_mapping] acm (NOLOCK) ON acm.atm_id = D.atm_id
 LEFT JOIN
  user_master um (nolock) on um.username = acm.ce_user_id                                               
                                       
SELECT                                               
 ROW_NUMBER()over(order by flag_status,atm_id)as sr_no,                                            
 atm_id,ticket_id,S.eventcode,priority_score,eventgroup,isbreakdown,is_updated,is_timed_out,is_travelling,travel_time,travel_eta,CASE                 
    WHEN ISNULL(S.down_call, 0) = 1 AND GOTD.calltype = 'Complaint' THEN 1          
 WHEN ISNULL(S.down_call, 0) = 1 AND S.calltype = 'Complaint' THEN 1          
    ELSE 0                
END AS down_call,eta_date_time,internal_remark,                                  
 case when S.source='synergy' and iif(subcall_type='',GOTD.subcalltype,subcall_type) ='BLM' then 'Pending for Dispatch'                                  
   when S.source='synergy' and subcall_type='' and GOTD.subcalltype='HD;PENDING' then 'Pending for Dispatch'                                  
   when S.source='synergy' and subcall_type='' and GOTD.subcalltype ='HD;PENDING;' then 'Pending for Dispatch'                                  
   when S.source='synergy' and subcall_type='' and GOTD.subcalltype='HD;BLM-Reallocation pending' then 'Verification Pending'                                  
   when S.source='synergy' and subcall_type='' and GOTD.subcalltype='HD;Reallocation Pending;' then 'Verification Pending'                                  
   when S.source='synergy' and subcall_type='' and GOTD.subcalltype='HD-SLM; Reallocation Pending' then 'Verification Pending'           
   when S.source='hims' and S.owner='' and S.subcall_type='BLM' then 'Pending for Dispatch'          
   when S.source='hims' and S.owner='' and S.subcall_type='HD;PENDING' then 'Pending for Dispatch'          
   when S.source='hims' and S.owner='' and S.subcall_type='HD;PENDING;' then 'Pending for Dispatch'          
   when S.source='hims' and S.owner='' and S.subcall_type='HD;BLM-Reallocation pending' then 'Verification Pending'          
   when S.source='hims' and S.owner='' and S.subcall_type='HD;Reallocation Pending;' then 'Verification Pending'          
   when S.source='hims' and S.owner='' and S.subcall_type='HD-SLM; Reallocation Pending' then 'Verification Pending'          
 else owner end as [owner],subcall_type,eta_timeout,                                            
 ISNULL(flag_status,0) AS flag_status,flag_status_inserttime,                        
 S.ce_name,S.ce_full_name                        
 INTO #ORDER                                          
                                               
FROM                                           
 #SELECT S WITH(NOLOCK)                 
--LEFT JOIN  get_open_ticket_data GOTD with(nolock) on S.atm_id=GOTD.equipmentid and S.ticket_id=GOTD.srno              
LEFT JOIN  get_open_ticket_data GOTD with(nolock) on S.atm_id=GOTD.equipmentid and S.ticket_id=GOTD.srno          
LEFT JOIN ticket_flag_status TFS WITH(NOLOCK) ON  TFS.ticket_number=S.ticket_id                                            
                                  
ORDER BY TFS.flag_status_inserttime DESC                                            
                                          
SELECT * FROM  #ORDER ORDER BY flag_status DESC                                          
                                          
                                             
DROP TABLE #TEMP ,#SELECT,#ORDER,#himsOpenTickets,#himsCloseTickets                                               
                                                
                                                      
END     
    
  
--EXEC USP_GetAtmTicketEvent '','DPRH294701|2024-11-API-01642724-S8|Card Reader Attention Required|null|2024-11-22 18:31:45.837,DPRH294701|2024-11-API-01642724-S8|good|null|2024-11-22 18:31:45.837,DPRH294701|2024-11-API-01642724-S8|Card Reader Attention Required|null|2024-11-22 18:31:45.837,DPRH294701|2024-11-API-01642724-S8|good|null|2024-11-22 18:31:45.837,APCN16344|2024-11-API-01767427-S10|Cassette 2 : Cash OUT|null|2024-11-22 18:51:00.05,APCN16344|2024-11-API-01767427-S10|Cassette 2 : Cash OUT|null|2024-11-22 18:51:00.05,APCN16335|2024-11-API-01870050-S2|Card Reader Attention Required|null|2024-11-20 09:36:14.2,APCN16335|2024-11-API-01870050-S2|Card Reader Attention Required|null|2024-11-20 09:36:14.2,APCN16324|2024-11-API-01859649-S2|Card Reader Attention Required|null|2024-11-20 11:21:34.897,APCN16324|2024-11-API-01859649-S2|Card Reader Attention Required|null|2024-11-20 11:21:34.897,APCN16320|2024-11-API-01873052-S1|Cassette 3 : Cash OUT|null|2024-11-20 06:44:10.88,APCN16320|2024-11-API-01873052-S2|Card Reader Attention Required|null|2024-11-20 10:29:34.367,APCN16320|2024-11-API-01873052-S2|Card Reader Attention Required|null|2024-11-20 10:29:34.367'  