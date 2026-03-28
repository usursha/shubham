CREATE OR ALTER PROCEDURE ops_get_eventcode_manual_ticket (
    @ticket_number VARCHAR(50),
    @atmid VARCHAR(50)
)
AS
BEGIN
    -- Trim inputs
    SET @ticket_number = TRIM(@ticket_number)
    SET @atmid = TRIM(@atmid)

    -- Handle missing parameters
    IF @ticket_number = '' OR @ticket_number IS NULL OR @atmid = '' OR @atmid IS NULL
    BEGIN
        SELECT 1 AS srno, '' AS eventcode;
    END
    ELSE IF EXISTS (
        SELECT 1 FROM task WITH (NOLOCK)
        WHERE ticket_number = @ticket_number AND atm_id = @atmid
    )
    BEGIN
        SELECT 1 AS srno, reason AS eventcode
        FROM task WITH (NOLOCK)
        WHERE ticket_number = @ticket_number AND atm_id = @atmid;
    END
    ELSE
    BEGIN
        SELECT 1 AS srno, '' AS eventcode;
    END
END

--select top 10 * from task where ticket_number='' and atm_id='T1NH006240388' order by created_date desc
--EXEC ops_get_eventcode_manual_ticket 'CE_MANUAL272','T1NH006240388'
