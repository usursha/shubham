
-- sp_helptext USP_allocation_eta_details_update
        
-- exec USP_allocation_eta_details'2025-6-API-06670259-S1','BPRH291701'     -- '2025-8-OPS-01000023','APCN03620'  
 

CREATE OR ALTER PROCEDURE [dbo].[USP_allocation_eta_details_update]
(
    @ticket_number varchar(100),
    @atm_id varchar(100)
)
AS
BEGIN
    DECLARE @ticket_ce varchar(100)

    IF EXISTS (SELECT TOP 1 username FROM task WITH (NOLOCK) WHERE ticket_number = @ticket_number)
    BEGIN
        SET @ticket_ce = (SELECT TOP 1 username FROM eta WITH (NOLOCK) WHERE ticket_number = @ticket_number)
    END
    ELSE
    BEGIN
        SET @ticket_ce = 'ATM MON'
    END

    IF EXISTS (SELECT TOP 1 username FROM task WITH (NOLOCK) WHERE ticket_number = @ticket_number)
    BEGIN
        SET @ticket_ce = (SELECT TOP 1 username FROM eta WITH (NOLOCK) WHERE ticket_number = @ticket_number)
    END
    ELSE
    BEGIN
        SET @ticket_ce = 'ATM MON'
    END

    -- Create temp table with the unioned data
    SELECT 
        ROW_NUMBER() OVER (ORDER BY created_date DESC) AS srno,
        *
    INTO #TEMP
    FROM (
        -- Ticket creation details
        SELECT 
            'Ticket created ' AS allocation_type,
            GOTD.calldate AS created_date,
            FORMAT(GOTD.calldate, 'dd MMMM, yyyy') AS createfilter,
            '' AS allocation_owner,
            '' AS subcall_type,
            '' AS follow_up,
            '' AS [status]
        FROM [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Open] GOTD WITH (NOLOCK)
        WHERE GOTD.srno = @ticket_number

        UNION ALL

        -- Allocation change from eta
        SELECT 
            'Allocation Change ' AS allocation_type,
            CASE 
                WHEN created_date IS NOT NULL THEN last_modified_date 
                ELSE created_date 
            END AS created_date,
            CASE 
                WHEN FORMAT(created_date, 'dd MMMM, yyyy') IS NOT NULL THEN FORMAT(last_modified_date, 'dd MMMM, yyyy') 
                ELSE FORMAT(created_date, 'dd MMMM, yyyy') 
            END AS createfilter,
            'Assigned to ' + [owner] + '' AS allocation_owner,
            subcall_type,
            '' AS follow_up,
            '' AS [status]
        FROM eta EH WITH (NOLOCK)
        WHERE EH.ticket_number = @ticket_number

        UNION ALL

        -- Allocation change from eta_hist
        SELECT 
            'Allocation Change ' AS allocation_type,
            CASE 
                WHEN created_date IS NOT NULL THEN last_modified_date 
                ELSE created_date 
            END AS created_date,
            CASE 
                WHEN FORMAT(created_date, 'dd MMMM, yyyy') IS NOT NULL THEN FORMAT(last_modified_date, 'dd MMMM, yyyy') 
                ELSE FORMAT(created_date, 'dd MMMM, yyyy') 
            END AS createfilter,
            'Assigned to ' + [owner] + '' AS allocation_owner,
            subcall_type,
            '' AS follow_up,
            '' AS [status]
        FROM eta_hist EH WITH (NOLOCK)
        WHERE ticket_number = @ticket_number AND last_modified_date IS NOT NULL

        UNION ALL

        -- Ticket closure details
        SELECT TOP 1 
            '' AS allocation_type,
            closure_date AS created_date,
            FORMAT(closure_date, 'dd MMMM, yyyy') AS createfilter,
            '' AS allocation_owner,
            '' AS subcall_type,
            '' AS follow_up,
            CASE 
                WHEN closure_date IS NOT NULL THEN 'Ticket Closed' 
                ELSE '' 
            END AS [status]
        FROM closure_ops EH WITH (NOLOCK)
        WHERE ticket_number = @ticket_number
    ) A

    -- Add firstcase column with dense_rank logic
    SELECT 
        *,
        CASE 
            WHEN DENSE_RANK() OVER (ORDER BY createfilter DESC) = 1 THEN 'Follow Up'
            WHEN DENSE_RANK() OVER (ORDER BY createfilter DESC) = 2 THEN 'Allocation Change '
            WHEN DENSE_RANK() OVER (ORDER BY createfilter DESC) > 2 THEN createfilter
        END AS firstcase
    INTO #TEMP2
    FROM #TEMP

    -- Final result with modified allocation_type
    SELECT 
        srno,
        CASE 
            WHEN allocation_type = 'Ticket created ' THEN 'The issue has been logged, and the ticket has been successfully created in the system.'
            ELSE firstcase
        END AS final_allocation_type,
        created_date,
        createfilter,
        allocation_owner,
        subcall_type,
        follow_up,
        [status]
    FROM #TEMP2

    -- Clean up temp tables
    DROP TABLE #TEMP
    DROP TABLE #TEMP2
END