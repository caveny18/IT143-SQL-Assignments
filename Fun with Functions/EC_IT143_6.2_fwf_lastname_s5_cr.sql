/*
Project: IT143 - Assignment 6.2
Student: Carlos Ruiz
Section: Fun with Functions - Last Name
Step 5
Database: EC_IT143_DA
*/
USE EC_IT143_DA;
GO
CREATE OR ALTER FUNCTION dbo.ufn_GetLastName (@ContactName NVARCHAR(100))
RETURNS NVARCHAR(100)
AS
BEGIN
    -- Return the final word from a full contact name.
    DECLARE @CleanName NVARCHAR(100) = LTRIM(RTRIM(@ContactName));
    DECLARE @SpaceFromRight INT = CHARINDEX(N' ', REVERSE(@CleanName));
    DECLARE @LastName NVARCHAR(100);

    SET @LastName =
        CASE
            WHEN @CleanName IS NULL OR @CleanName = N'' THEN NULL
            WHEN @SpaceFromRight = 0 THEN @CleanName
            ELSE RIGHT(@CleanName, @SpaceFromRight - 1)
        END;
    RETURN @LastName;
END;
GO
SELECT dbo.ufn_GetLastName(N'Maria Anders') AS LastName;
GO
