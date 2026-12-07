/*
Project: IT143 - Assignment 6.2
Student: Carlos Ruiz
Section: Fun with Functions - First Name
Step 5
Database: EC_IT143_DA
*/
USE EC_IT143_DA;
GO
CREATE OR ALTER FUNCTION dbo.ufn_GetFirstName (@ContactName NVARCHAR(100))
RETURNS NVARCHAR(100)
AS
BEGIN
    -- Return the first word from a full contact name.
    DECLARE @CleanName NVARCHAR(100) = LTRIM(RTRIM(@ContactName));
    DECLARE @SpacePosition INT = CHARINDEX(N' ', @CleanName);
    DECLARE @FirstName NVARCHAR(100);

    SET @FirstName =
        CASE
            WHEN @CleanName IS NULL OR @CleanName = N'' THEN NULL
            WHEN @SpacePosition = 0 THEN @CleanName
            ELSE LEFT(@CleanName, @SpacePosition - 1)
        END;
    RETURN @FirstName;
END;
GO
SELECT dbo.ufn_GetFirstName(N'Maria Anders') AS FirstName;
GO
