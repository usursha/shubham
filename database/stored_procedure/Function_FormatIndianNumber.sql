CREATE FUNCTION dbo.FormatIndianNumber  
(  
    @Number BIGINT  
)  
RETURNS VARCHAR(50)  
AS  
BEGIN  
    DECLARE @Formatted VARCHAR(50)  
  
    IF @Number IS NULL  
        RETURN NULL  
  
    DECLARE @Str VARCHAR(50) = CAST(@Number AS VARCHAR)  
  
    IF LEN(@Str) <= 3  
        SET @Formatted = @Str  
    ELSE IF LEN(@Str) = 4  
        SET @Formatted = STUFF(@Str, 2, 0, ',')  
    ELSE IF LEN(@Str) = 5  
        SET @Formatted = STUFF(@Str, 3, 0, ',')  
    ELSE IF LEN(@Str) = 6  
        SET @Formatted = STUFF(STUFF(@Str, 4, 0, ','), 2, 0, ',')  
    ELSE IF LEN(@Str) = 7  
        SET @Formatted = STUFF(STUFF(@Str, 5, 0, ','), 2, 0, ',')  
    ELSE IF LEN(@Str) = 8  
        SET @Formatted = STUFF(STUFF(@Str, 6, 0, ','), 3, 0, ',')  
    ELSE IF LEN(@Str) = 9  
        SET @Formatted = STUFF(STUFF(@Str, 7, 0, ','), 3, 0, ',')  
    ELSE  
        SET @Formatted = @Str  
  
    RETURN @Formatted  
END  