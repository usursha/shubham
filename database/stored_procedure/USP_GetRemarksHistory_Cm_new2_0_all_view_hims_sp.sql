    
ALTER  PROCEDURE [dbo].[USP_GetRemarksHistory_Cm_new2.0]    
(    
    @user_id VARCHAR(100),    
    @ticket_number VARCHAR(100),    
    @atm_id VARCHAR(100)    
)    
AS    
BEGIN    
    SET NOCOUNT ON;    
    
    -- First temporary table for eta    
    SELECT    
        eta.created_by AS [user],    
        eta.[owner],    
        eta.subcall_type,    
        eta.internal_remark,    
        CONVERT(NVARCHAR, FORMAT(ISNULL(eta.last_modified_date, eta.created_date), 'dd/MM/yyyy HH:mm')) AS created_date,    
        CONVERT(NVARCHAR, FORMAT(ISNULL(eta.eta_date_time, ''), 'dd') + ' ' + FORMAT(ISNULL(eta.eta_date_time, ''), 'MMM') + ' ' + '''' + FORMAT(ISNULL(eta.eta_date_time, ''), 'yy') + ', ' + FORMAT(ISNULL(eta.eta_date_time, ''), 'hh:mm tt')) AS eta_time, 
  
   
        T2.vendor    
    INTO #ONE    
    FROM eta WITH (NOLOCK)    
    LEFT JOIN all_ticket_details_hims AS T2 ON eta.ticket_number = T2.srno    
    WHERE eta.ticket_number = @ticket_number AND eta.atm_id = @atm_id    
    ORDER BY eta.last_modified_date DESC;    
    
    -- Second temporary table for eta_hist    
    SELECT    
        eta_hist.created_by AS [user],    
        eta_hist.[owner],    
        eta_hist.subcall_type,    
        eta_hist.internal_remark,    
        CONVERT(NVARCHAR, FORMAT(ISNULL(eta_hist.last_modified_date, eta_hist.created_date), 'dd/MM/yyyy HH:mm')) AS created_date,    
        CONVERT(NVARCHAR, FORMAT(ISNULL(eta_hist.eta_date_time, ''), 'dd') + ' ' + FORMAT(ISNULL(eta_hist.eta_date_time, ''), 'MMM') + ' ' + '''' + FORMAT(ISNULL(eta_hist.eta_date_time, ''), 'yy') + ', ' + FORMAT(ISNULL(eta_hist.eta_date_time, ''), 'hh:mm
 tt')) AS eta_time,    
        T2.vendor    
    INTO #TWO    
    FROM eta_hist WITH (NOLOCK)    
    LEFT JOIN all_ticket_details_hims AS T2 ON eta_hist.ticket_number = T2.srno    
    WHERE eta_hist.ticket_number = @ticket_number AND eta_hist.atm_id = @atm_id    
    ORDER BY eta_hist.last_modified_date DESC;    
    
    SELECT    
        ROW_NUMBER() OVER (ORDER BY [user]) AS sr_no,    
        [user],    
        [owner],    
        subcall_type,    
        internal_remark,    
        created_date,    
        eta_time,    
        vendor    
    FROM (    
        SELECT DISTINCT * FROM #ONE    
        UNION    
        SELECT DISTINCT * FROM #TWO    
    ) a;    
    
    DROP TABLE #ONE, #TWO;    
END