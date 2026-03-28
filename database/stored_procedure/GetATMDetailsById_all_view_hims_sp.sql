  
--api: /atm/getAtmDetails  
  
ALTER   PROCEDURE GetATMDetailsById  
    @atmIdParam VARCHAR(50)  
AS  
BEGIN  
    SET NOCOUNT ON;  
  
    WITH LatestTicket AS (  
        SELECT  
            gthd.atmid AS equipmentid,  
            gthd.ticketno AS latestticketNo,  
            MAX(gthd.date) AS lastVisited  
        FROM GetFollowup_History_Details gthd  
        GROUP BY gthd.atmid, gthd.ticketno  
    ),  
    TicketCategoryCount AS (  
        SELECT  
            gta.equipmentid,  
            COUNT(*) AS total,  
            COUNT(CASE WHEN gta.subcalltype = 'Cash' THEN 1 END) AS cash,  
            COUNT(CASE WHEN gta.subcalltype = 'Communication' THEN 1 END) AS communication,  
            COUNT(CASE WHEN gta.subcalltype = 'Hardware Fault' THEN 1 END) AS hardwareFault,  
            COUNT(CASE WHEN gta.subcalltype = 'Supervisory' THEN 1 END) AS supervisory,  
            COUNT(CASE WHEN gta.subcalltype NOT IN ('Cash', 'Communication', 'Hardware Fault', 'Supervisory') THEN 1 END) AS others  
        FROM all_ticket_details_hims gta  
        GROUP BY gta.equipmentid  
    ),  
    MaxDowntime AS (  
        SELECT  
            gta.equipmentid,  
            MAX(downtimeinmins) AS machineMaxDowntime  
        FROM all_ticket_details_hims gta  
        GROUP BY gta.equipmentid  
    ),  
    TicketHistories AS (  
        SELECT  
            gta.equipmentid,  
            gta.srno AS ticketNumber,  
            gta.owner,  
            gta.diagnosis AS issue,  
            gta.calldate,  
            gta.downtimeinmins AS downTime,  
            gta.subcalltype AS subcall  
        FROM all_ticket_details_hims gta  
    ),  
    Uptime AS (  
        SELECT  
            atmid AS equipmentid,  
            monthtotilldateuptime AS mtdUptime,  
            lastmonthuptime  
        FROM GetATM_UptimeDetails  
    ),  
    ATMDetails AS (  
        SELECT DISTINCT  
            gta.equipmentid,  
            gta.address  
        FROM all_ticket_details_hims gta  
    )  
  
    SELECT  
        a.equipmentid AS atmId,  
        a.address,  
        u.mtdUptime,  
        l.latestticketNo,  
        l.lastVisited,  
        COUNT(CASE WHEN gta.status = 'Breakdown' THEN 1 END) AS isBreakdownCount,  
         CAST(m.machineMaxDowntime AS VARCHAR(10)) AS machineMaxDowntime,  
        (  
            SELECT  
                t.total,  
                t.cash,  
                t.communication,  
                t.hardwareFault,  
                t.supervisory,  
                t.others  
            FOR JSON PATH, WITHOUT_ARRAY_WRAPPER  
        ) AS ticketCategoryCount,  
        (  
            SELECT  
                th.equipmentid,  
                th.ticketNumber,  
                th.owner,  
                th.issue,  
                th.calldate,  
                th.downTime,  
                th.subcall  
            FROM TicketHistories th  
            WHERE th.equipmentid = a.equipmentid  
            FOR JSON PATH  
        ) AS ticketHistories  
    FROM ATMDetails a  
    LEFT JOIN LatestTicket l ON a.equipmentid = l.equipmentid  
    LEFT JOIN Uptime u ON a.equipmentid = u.equipmentid  
    LEFT JOIN TicketCategoryCount t ON a.equipmentid = t.equipmentid  
    LEFT JOIN MaxDowntime m ON a.equipmentid = m.equipmentid  
    LEFT JOIN all_ticket_details_hims gta ON a.equipmentid = gta.equipmentid  
    WHERE a.equipmentid = @atmIdParam  
    GROUP BY  
        a.equipmentid, a.address, u.mtdUptime, l.latestticketNo, l.lastVisited,  
        m.machineMaxDowntime, t.total, t.cash, t.communication,  
        t.hardwareFault, t.supervisory, t.others;  
END;  