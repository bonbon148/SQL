-- SQLQuery7 - AddAllHolidaysFor.sql
SET DATEFIRST 1;
USE P_418_Import;
GO

CREATE OR ALTER PROCEDURE sp_AddAllHolidaysFor @year	AS	SMALLINT
AS
BEGIN
	EXEC sp_InsertHolidays @year, N'Новогодние праздники';
	EXEC sp_InsertHolidays @year, N'23 февраля';
	EXEC sp_InsertHolidays @year, N'8 марта';
	EXEC sp_InsertHolidays @year, N'Пасха';
	EXEC sp_InsertHolidays @year, N'Майские праздники';
	EXEC sp_InsertHolidays @year, N'Летние каникулы';
END