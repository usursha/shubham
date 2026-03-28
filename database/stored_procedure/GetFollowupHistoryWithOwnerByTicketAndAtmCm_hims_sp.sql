--EXEC GetFollowupHistoryWithOwnerByTicketAndAtmCm '2025-7-API-09548586','DPRH413301' 
CREATE or ALTER PROCEDURE [dbo].[GetFollowupHistoryWithOwnerByTicketAndAtmCm]      
    @ticketno VARCHAR(50),      
    @atmId VARCHAR(50)      
AS      
BEGIN      
    SET NOCOUNT ON;      

    -- Step 1: Create temp table
	SELECT * INTO #FollowupHistory FROM [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetFollowup_History_Details] WHERE ticketno = @ticketno AND atmid = @atmId

    -- Step 2: Query from temp table with owner logic
    SELECT
        ROW_NUMBER() OVER (ORDER BY fh.ticketno DESC) AS srno,
        fh.ticketno,
        fh.atmid,
        fh.date,
        fh.comments,
        fh.remarks,
        fh.subcalltype,
        fh.username,
        fh.etadatetime,
        ISNULL(ownerInfo.owner, '') AS owner,
        fh.customerRemark AS customer_remark
    FROM #FollowupHistory fh
    OUTER APPLY (
        SELECT
            CASE 
                WHEN fh.subcalltype IN (
                    'HD;PENDING', 
                    'HD;PENDING;',
                    'HD;BLM-Reallocation pending', 
                    'HD;Reallocation Pending;', 
                    'HD-SLM; Reallocation Pending'
                ) THEN 
                    CASE 
                        WHEN fh.subcalltype IN ('HD;PENDING', 'HD;PENDING;') THEN 'Pending for Dispatch'
                        ELSE 'Verification Pending'
                    END
                ELSE bc.broad_category
            END AS owner
        FROM broad_category bc
        INNER JOIN sub_call_type sct ON bc.broad_category_id = sct.broad_category_id
        WHERE sct.owner_name = fh.subcalltype
    ) AS ownerInfo
    ORDER BY fh.date DESC;

    -- Step 3: Clean up
    DROP TABLE #FollowupHistory;
END
