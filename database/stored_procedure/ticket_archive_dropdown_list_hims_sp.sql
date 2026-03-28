CREATE or ALTER PROCEDURE [dbo].[ticket_archive_dropdown_list]   
    @cm_user_id     VARCHAR(50) = NULL,   
    @bankname       VARCHAR(50) = NULL,   
    @atmcode        VARCHAR(50) = NULL,   
    @ticket_number  VARCHAR(50) = NULL,   
    @ce_user_id     VARCHAR(50) = NULL    
AS   
BEGIN         
    SET NOCOUNT ON;  
    -- Step 1: Create and populate temp table   
    SELECT DISTINCT    
        am.bank_name,    
        am.atm_code,    
        gtd.srno AS ticket_number,    
        acm.ce_user_id   
    INTO #data   
    FROM getticketdetails_close_history gtd with (nolock)  
    LEFT JOIN atm_ce_mapping acm with (nolock) ON acm.atm_id = gtd.equipmentid   
    LEFT JOIN atm_master am with (nolock) ON am.atm_code = acm.atm_id   
    WHERE   
        (@bankname IS NULL OR am.bank_name = @bankname)   
        AND (@atmcode IS NULL OR am.atm_code = @atmcode)    
        AND (@ticket_number IS NULL OR gtd.srno = @ticket_number)    
        AND (@ce_user_id IS NULL OR acm.ce_user_id = @ce_user_id)    
        AND (@cm_user_id IS NULL OR acm.cm_user_id = @cm_user_id);  
  
    -- Step 2: Return formatted result  
    SELECT DISTINCT   
        ROW_NUMBER() OVER (ORDER BY ticket_number) AS srno,   
        bank_name,   
        atm_code,   
        ticket_number,   
        ce_user_id   
    FROM #data with (nolock);  
  
    -- Step 3: Clean up temp table  
    DROP TABLE #data;  
END  
--exec ticket_archive_dropdown_list 'nitin.waghmare','Money Spot WLA',null,null,'rakesh.tambe'  
--exec ticket_archive_dropdown_list 'nitin.waghmare','Axis Bank Non DFS','BPRH292501',null,null