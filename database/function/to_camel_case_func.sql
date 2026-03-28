CREATE FUNCTION dbo.ToCamelCase (@input NVARCHAR(MAX))
RETURNS NVARCHAR(MAX)
AS
BEGIN
    DECLARE @output NVARCHAR(MAX) = ''
    DECLARE @word NVARCHAR(100)
    DECLARE @pos INT = 1
    DECLARE @space INT

    WHILE @pos <= LEN(@input)
    BEGIN
        SET @space = CHARINDEX(' ', @input, @pos)
        IF @space = 0
            SET @space = LEN(@input) + 1

        SET @word = SUBSTRING(@input, @pos, @space - @pos)
        SET @output = @output + UPPER(LEFT(@word, 1)) + LOWER(SUBSTRING(@word, 2, LEN(@word))) + ' '

        SET @pos = @space + 1
    END

    RETURN RTRIM(@output)
END

--UPDATE city_master
--SET city_name = dbo.ToCamelCase(city_name)
--WHERE city_name IS NOT NULL;

--select * from city_master
--update city_master set city_name='Ugarkhurd(Athani)' where city_id=350

