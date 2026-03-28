CREATE or ALTER  PROCEDURE ops_get_open_or_close_tickets_search_suggestion
(  
    @cm_user_id VARCHAR(50),  
    @flag VARCHAR(10) = NULL,
)  
AS  
BEGIN  
    SET NOCOUNT ON;  
    DECLARE @sql NVARCHAR(MAX);  
    DECLARE @remoteTable NVARCHAR(200);  
      
    -- Determine remote table  
    IF LOWER(@flag) = 'open'  
	BEGIN
        select * into #remote_open from [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Open];

		--select DISTINCT
		--ROW_NUMBER() OVER (ORDER BY r.srno DESC) AS srno, r.srno
		--from #remote_open r with (nolock) 
		------left join atm_master am with (nolock) on r.equipmentid= am.atm_code
		------right join atm_ce_mappings acm with (nolock) on acm.atm_id = am.id
		------left join user_mapping ump with (nolock) on acm.ce_id= ump.user_id
		------left join user_master um with (nolock) on um.id = ump.manager_id
		--left join atm_ce_mapping acm with (nolock) on acm.atm_id = r.equipmentid
		--left join eventcode_mast em with (nolock) on em.eventcode=r.eventcode
		----WHERE username= @cm_user_id and em.isbreakdown=1 and r.calltype='Complaint' and (@ticketno IS NULL OR r.srno LIKE '%' + @ticketno + '%') ;
		--WHERE acm.cm_user_id= @cm_user_id and em.isbreakdown=1 and r.calltype='Complaint' and (@ticketno IS NULL OR r.srno LIKE '%' + @ticketno + '%') ;
	WITH UniqueTickets AS (
		SELECT DISTINCT r.srno
		FROM #remote_open r
		LEFT JOIN atm_ce_mapping acm ON acm.atm_id = r.equipmentid
		LEFT JOIN eventcode_mast em ON em.eventcode = r.eventcode
		WHERE 
			acm.cm_user_id = 'nitin.waghmare' 
			AND em.isbreakdown = 1 
			AND r.calltype = 'Complaint'
	)

		SELECT 
		ROW_NUMBER() OVER (ORDER BY srno DESC) AS srno,
		srno ticket_number
		FROM UniqueTickets;

	END	
    ELSE IF LOWER(@flag) = 'close'  
	BEGIN
        select * into #remote_close from [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Close];  
		--select DISTINCT
		--ROW_NUMBER() OVER (ORDER BY r.srno DESC) AS srno, r.srno
		--from #remote_close r with (nolock) 
		----left join atm_master am with (nolock) on r.equipmentid= am.atm_code
		----right join atm_ce_mappings acm with (nolock) on acm.atm_id = am.id
		----left join user_mapping ump with (nolock) on acm.ce_id= ump.user_id
		----left join user_master um with (nolock) on um.id = ump.manager_id
		--left join atm_ce_mapping acm with (nolock) on acm.atm_id = r.equipmentid
		--left join eventcode_mast em with (nolock) on em.eventcode=r.eventcode
		----WHERE username= @cm_user_id and em.isbreakdown=1 and r.calltype='Complaint' and (@ticketno IS NULL OR r.srno LIKE '%' + @ticketno + '%') ;
	 --   WHERE acm.cm_user_id= @cm_user_id and em.isbreakdown=1 and r.calltype='Complaint' and (@ticketno IS NULL OR r.srno LIKE '%' + @ticketno + '%') ;
	 WITH UniqueTickets AS (
			SELECT DISTINCT r.srno
			FROM #remote_close r
			LEFT JOIN atm_ce_mapping acm ON acm.atm_id = r.equipmentid
			LEFT JOIN eventcode_mast em ON em.eventcode = r.eventcode
			WHERE 
				acm.cm_user_id = @cm_user_id 
				AND em.isbreakdown = 1 
				AND r.calltype = 'Complaint'
		)

	 SELECT 
		ROW_NUMBER() OVER (ORDER BY srno DESC) AS srno,
		srno ticket_number
		FROM UniqueTickets;

	END
    ELSE  
    BEGIN  
        RAISERROR('Invalid flag value. Use ''open'' or ''close''.', 16, 1);  
        RETURN;  
    END; 
END
--EXEC ops_get_open_or_close_tickets_search_suggestion 'nitin.waghmare','open'

