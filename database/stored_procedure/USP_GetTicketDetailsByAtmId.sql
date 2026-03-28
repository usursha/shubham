
-- EXEC USP_GetTicketDetailsByAtmId 'APCN03631'
-- sp_helptext USP_GetTicketDetailsByAtmId

--  exec [USP_GetTicketDetailsByAtmId] 'APCN03620'  

  
CREATE OR ALTER  PROCEDURE [dbo].[USP_GetTicketDetailsByAtmId]  
   
   @atm_id VARCHAR(50)  
AS  
BEGIN  
    SET NOCOUNT ON;  
  
    -- Validate input  
    IF @atm_id IS NULL OR LTRIM(RTRIM(@atm_id)) = ''  
    BEGIN  
        RETURN;  
    END  
  
    -- Create optimized indexes if they don't exist (run once)  
    /*  
    IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_eta_atm_id_opt')  
    BEGIN  
        CREATE NONCLUSTERED INDEX IX_eta_atm_id_opt ON eta (atm_id, created_date DESC)   
        INCLUDE (id, ticket_number, internal_remark, document, document1, document2, document3, document4);  
    END  
  
    IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_task_atm_id_opt')  
    BEGIN  
        CREATE NONCLUSTERED INDEX IX_task_atm_id_opt ON task (atm_id, status, created_date DESC)   
        INCLUDE (id, ref_no, comment, document, document1, document2, document3, document4);  
    END  
    */  
  
    -- Extremely optimized approach - separate queries with TOP 4 each  
    DECLARE @results TABLE (  
        id INT,  
        atm_id VARCHAR(50),  
        ticket_number VARCHAR(50),  
        created_date DATETIME,  
        error VARCHAR(50),  
        remark NVARCHAR(MAX),  
        document NVARCHAR(MAX)  
    );  
  
    -- Get TOP 4 from ETA table first  
    INSERT INTO @results (id, atm_id, ticket_number, created_date, error, remark, document)  
    SELECT TOP 4  
        e.id,  
        e.atm_id,  
        e.ticket_number,  
        e.created_date,  
        ISNULL(g.eventcode, '') AS error,  
        ISNULL(e.internal_remark, '') AS remark,  
        -- Fast document selection  
        COALESCE(  
            CASE WHEN LEN(RTRIM(ISNULL(e.document, ''))) > 0 THEN RTRIM(e.document) END,  
            CASE WHEN LEN(RTRIM(ISNULL(e.document1, ''))) > 0 THEN RTRIM(e.document1) END,  
            CASE WHEN LEN(RTRIM(ISNULL(e.document2, ''))) > 0 THEN RTRIM(e.document2) END,  
            CASE WHEN LEN(RTRIM(ISNULL(e.document3, ''))) > 0 THEN RTRIM(e.document3) END,  
            CASE WHEN LEN(RTRIM(ISNULL(e.document4, ''))) > 0 THEN RTRIM(e.document4) END  
        ) AS document  
    FROM eta e WITH (NOLOCK)  
    LEFT JOIN dbo.all_open_ticket_views g WITH (NOLOCK) ON e.ticket_number = g.srno  
    WHERE e.atm_id = @atm_id  
        AND (  
            ISNULL(e.document, '') <> '' OR  
            ISNULL(e.document1, '') <> '' OR  
            ISNULL(e.document2, '') <> '' OR  
            ISNULL(e.document3, '') <> '' OR  
            ISNULL(e.document4, '') <> ''  
        )  
    ORDER BY e.created_date DESC;  
  
    -- Get TOP 4 from TASK table if we need more records  
    IF (SELECT COUNT(*) FROM @results) < 4  
    BEGIN  
        INSERT INTO @results (id, atm_id, ticket_number, created_date, error, remark, document)  
        SELECT TOP (4 - (SELECT COUNT(*) FROM @results))  
            t.id,  
            t.atm_id,  
            t.ref_no AS ticket_number,  
            t.created_date,  
            ISNULL(g.srno, '') AS error,  
            ISNULL(t.comment, '') AS remark,  
            -- Fast document selection  
            COALESCE(  
                CASE WHEN LEN(RTRIM(ISNULL(t.document, ''))) > 0 THEN RTRIM(t.document) END,  
                CASE WHEN LEN(RTRIM(ISNULL(t.document1, ''))) > 0 THEN RTRIM(t.document1) END,  
                CASE WHEN LEN(RTRIM(ISNULL(t.document2, ''))) > 0 THEN RTRIM(t.document2) END,  
                CASE WHEN LEN(RTRIM(ISNULL(t.document3, ''))) > 0 THEN RTRIM(t.document3) END,  
                CASE WHEN LEN(RTRIM(ISNULL(t.document4, ''))) > 0 THEN RTRIM(t.document4) END  
            ) AS document  
        FROM task t WITH (NOLOCK)  
        LEFT JOIN dbo.all_open_ticket_views g WITH (NOLOCK) ON t.ticket_number = g.srno  
        WHERE t.atm_id = @atm_id  
            AND t.status = 'approved'  
            AND (  
                ISNULL(t.document, '') <> '' OR  
                ISNULL(t.document1, '') <> '' OR  
                ISNULL(t.document2, '') <> '' OR  
                ISNULL(t.document3, '') <> '' OR  
                ISNULL(t.document4, '') <> ''  
            )  
        ORDER BY t.created_date DESC;  
    END  
  
    -- Return final results  
    SELECT TOP 4  
        id, atm_id, ticket_number, created_date, error, remark, document  
    FROM @results  
    WHERE document IS NOT NULL  
    ORDER BY created_date DESC;  
  
END;