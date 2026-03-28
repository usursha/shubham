CREATE or ALTER PROCEDURE usp_GetAtmSourceCode  
    @atmCodeList NVARCHAR(MAX)  
AS  
BEGIN  
    SET NOCOUNT ON;  
  
    -- Convert comma-separated string into a table of values  
    ;WITH AtmCodeCTE AS (  
        SELECT TRIM(value) AS atm_code  
        FROM STRING_SPLIT(@atmCodeList, ',')  
        WHERE TRIM(value) <> ''  
    )  
      
    SELECT   
        ROW_NUMBER() OVER (ORDER BY m.id) AS srno,  
        m.atm_code atm_code,  
        CASE   
            WHEN LOWER(m.source) = 'hims' THEN 1  
            WHEN LOWER(m.source) = 'synergy' THEN 0  
            ELSE NULL  
        END AS source_code  
    FROM atm_master m  with (nolock)
    INNER JOIN AtmCodeCTE a ON m.atm_code = a.atm_code;  
END

--EXEC usp_GetAtmSourceCode 'CPRH70205'