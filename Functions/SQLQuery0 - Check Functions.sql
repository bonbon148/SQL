-- SQLQuery0 - Check Functions.sql
SET DATEFIRST 1;
USE P_418_Import;

--PRINT dbo.GetStartDateFor(N'P_418');
--PRINT dbo.GetLastLearningDate(N'P_418')
--PRINT dbo.GetLastLearningDate(N'PV_211')

----SELECT MAX([date]) FROM Schedule WHERE [group] = 2;
--PRINT dbo.GetNextLearningDay(N'P_418', N'2026-12-21');
--PRINT dbo.GetNextLearningDate(N'PV_211', DEFAULT);

PRINT dbo.GetNewYearHolidaysStartDate(2027);
PRINT dbo.GetSummerHolidaysStartDate(2023);
PRINT dbo.GetEasterDate(2023);
PRINT '--------------------------------------'
PRINT dbo.GetHolidaysStartDate(2023, N'Новогодние праздники');
PRINT dbo.GetHolidaysStartDate(2023, N'23 февраля');
PRINT dbo.GetHolidaysStartDate(2023, N'8 марта');
PRINT dbo.GetHolidaysStartDate(2023, N'Пасха');
PRINT dbo.GetHolidaysStartDate(2023, N'Майские праздники');
PRINT dbo.GetHolidaysStartDate(2023, N'Летние каникулы');
