-- SQLQuery0 - Check procedures.sql
SET DATEFIRST 1;
USE P_418_Import;

--DELETE FROM Schedule;

EXEC sp_InsertSchedule N'P_418', N'Процедурное%C++',N'Олег', N'2025-03-03'
EXEC sp_InsertSchedule N'P_418', N'Объектно%C++',  N'Олег', N'2025-06-06'
EXEC sp_InsertSchedule N'P_418', N'%UML%',  N'Олег', N'2025-08-29'
EXEC sp_InsertSchedule N'P_418', N'Язык%C#',  N'Олег', N'2025-09-19'
EXEC sp_InsertSchedule N'P_418', N'%Windows%C++',  N'Олег', N'2025-10-27'
EXEC sp_InsertSchedule N'P_418', N'%Windows%C#',  N'Олег', N'2025-11-17'
EXEC sp_InsertSchedule N'P_418', N'%MS SQL Server',  N'Олег', N'2025-12-08'
--EXEC sp_InsertSchedule N'PU_211', N'Процедурное%C++',N'Олег', N'2022-09-05'


--DELETE FROM Schedule WHERE [group] = 2;
--EXEC sp_InsertSchedule N'PV_211', N'Процедурное%C++',N'Олег', DEFAULT
EXEC sp_SelectSchedule

--SELECT COUNT(*) FROM Schedule;

EXEC sp_AddAllHolidaysFor 2025;

SELECT 
		[date]			AS	N'Дата',
		holiday_name	AS	N'Праздник'
FROM	DaysOFF
JOIN	Holidays		ON	(holiday = holiday_id);
