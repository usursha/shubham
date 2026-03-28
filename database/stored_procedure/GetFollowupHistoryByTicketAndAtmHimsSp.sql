 --EXEC GetFollowupHistoryByTicketAndAtm '2025-7-API-09548586','DPRH413301'
CREATE or ALTER PROCEDURE [dbo].[GetFollowupHistoryByTicketAndAtm]  
    @TicketNo VARCHAR(50),  
    @AtmId VARCHAR(50)  
AS  
BEGIN  
    SET NOCOUNT ON;  
      
    SELECT  
		ROW_NUMBER() over (order by ticketno desc) srno,
        ticketno,  
        atmid,  
        date,  
        comments,  
        remarks,  
        subcalltype,  
        username,  
        etadatetime,  
        owner,  
        customerRemark  
    FROM [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetFollowup_History_Details]   
    WHERE ticketno = @TicketNo   
      AND atmid = @AtmId   
    ORDER BY date DESC;  
END  