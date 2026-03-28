
-- sp_helptext USP_FindOpenTicketsDetails

-- EXEC USP_FindOpenTicketsDetails 'BPCN196508'  
  
CREATE or Alter PROCEDURE USP_FindOpenTicketsDetails
    @atmid NVARCHAR(50) -- Define a parameter for the equipment ID.
AS
BEGIN
    -- Select all columns from the specified view
    SELECT *
    FROM [172.16.15.36].[FLM_CRM_UAT].[dbo].[GetTicketDetails_Open]
    WHERE equipmentid = @atmid ; 
END;