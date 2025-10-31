--STRING FUNCTIONS

SELECT LEN('Avanthi College') AS Length;

SELECT UPPER('kittu') AS UpperCase,
       LOWER('AVANTHI') AS LowerCase

SELECT SUBSTRING('ComputerScience', 1, 4) AS Part;

SELECT LEFT('Database', 6) AS LeftPart,  
       RIGHT('Database', 2) AS RightPart; 

SELECT LTRIM('   Avanthi') AS NoLeftSpaces,
       RTRIM('College   ') AS NoRightSpaces;

SELECT REPLACE('I like Java', 'Java', 'Python') AS Result;

SELECT CHARINDEX('thi', 'Avanthi Institute of Technology') AS Position;

SELECT CONCAT('Hello ', 'Kittu ', 'from Avanthi!') AS Message;

SELECT REVERSE('Avanthi') AS Reversed;

SELECT FORMAT(1234.567, 'N2') AS Formatt

SELECT UPPER(REPLACE('kittu venukumar', 'kittu', 'D')) AS Output;

SELECT SUBSTRING('AvanthiCollege', 9, 9) AS Result;

--NUMBER FUNCTIONS

SELECT ABS(-25) AS Result;

SELECT CEILING(12.3) AS Result;

SELECT FLOOR(12.9) AS Result;

SELECT ROUND(123.4567, 2) AS Result;

SELECT POWER(5, 3) AS Result;

SELECT SQRT(49) AS Result;

SELECT EXP(1) AS Result;

SELECT LOG(10) AS Result;

SELECT LOG(100, 10) AS Base10Log;

SELECT SIGN(-23) AS Negative,
       SIGN(0) AS Zero,
       SIGN(15) AS Positive;

SELECT SQUARE(9) AS Result;

--DATE AND TIME FUNCTIONS

SELECT GETDATE() AS CurrentDateTime;

SELECT CURRENT_TIMESTAMP AS NowTime;

SELECT SYSDATETIME() AS SystemDateTime;

SELECT GETUTCDATE() AS UTCDateTime;

SELECT 
  DATEPART(YEAR, GETDATE()) AS Year,
  DATEPART(MONTH, GETDATE()) AS Month,
  DATEPART(DAY, GETDATE()) AS Day;

SELECT 
  DAY(GETDATE()) AS Day,
  MONTH(GETDATE()) AS Month,
  YEAR(GETDATE()) AS Year;

SELECT 
  DATENAME(MONTH, GETDATE()) AS MonthName,
  DATENAME(WEEKDAY, GETDATE()) AS DayName;

SELECT 
  GETDATE() AS Today,
  DATEADD(DAY, 5, GETDATE()) AS After5Days,
  DATEADD(MONTH, -1, GETDATE()) AS OneMonthAgo;

SELECT 
  DATEDIFF(DAY, '2025-01-01', GETDATE()) AS DaysPassed,
  DATEDIFF(YEAR, '2005-05-23', GETDATE()) AS YearsOld;

SELECT 
  EOMONTH(GETDATE()) AS MonthEnd,
  EOMONTH('2025-02-10') AS FebEnd;

SELECT SWITCHOFFSET(SYSDATETIMEOFFSET(), '+05:30') AS IndiaTime;

SELECT FORMAT(GETDATE(), 'dd-MM-yyyy') AS DateFormat1,
       FORMAT(GETDATE(), 'MMM dd, yyyy hh:mm tt') AS DateFormat2;

SELECT 
  GETDATE() AS CurrentDateTime,
  DATEPART(YEAR, GETDATE()) AS Year,
  DATEPART(MONTH, GETDATE()) AS Month,
  DATEPART(DAY, GETDATE()) AS Day,
  DATEPART(WEEKDAY, GETDATE()) AS WeekDayNumber;

SELECT 
  DATENAME(MONTH, GETDATE()) AS MonthName,
  DATENAME(WEEKDAY, GETDATE()) AS DayName,
  DATENAME(QUARTER, GETDATE()) AS QuarterText;

SELECT 
  GETDATE() AS CurrentDateTime,
  DATETRUNC(YEAR, GETDATE()) AS StartOfYear,
  DATETRUNC(MONTH, GETDATE()) AS StartOfMonth,
  DATETRUNC(DAY, GETDATE()) AS StartOfDay,
  DATETRUNC(HOUR, GETDATE()) AS StartOfHour;

SELECT CAST('2025-10-27' AS DATE) AS DateValue;
SELECT CAST(123 AS VARCHAR(10)) AS TextValue;

SELECT CONVERT(VARCHAR(20), GETDATE(), 103) AS DateFormatDDMMYYYY;
SELECT CONVERT(VARCHAR(20), GETDATE(), 101) AS DateFormatMMDDYYYY;

SELECT ISDATE('2025-10-27') AS ValidDate1,     
       ISDATE('27-10-2025') AS ValidDate2,     
       ISDATE('2025-15-45') AS InvalidDate,    
       ISDATE('Hello') AS NotADate;            