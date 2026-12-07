-- SQLQuery2 - SELECT.sql
USE P_418_Import;

--SELECT 
--	group_id		AS		N'ID',
--	group_name		AS		N'Группа', 
--	direction_name	AS	N'Направление обучения'
--FROM Groups, Directions 
--WHERE direction = direction_id;

SELECT 
		last_name + ' ' + first_name + ' ' + middle_name	AS		N'Студент', --Конкатенация строк
		birth_date		AS		N'Дата рождения',
		--CAST(DATEDIFF(DAY, birth_date, GETDATE())/365.25	AS	 INT)		AS		N'Возраст',
		CONVERT(INT, DATEDIFF(HOUR, birth_date, GETDATE())/365.25/24)		AS		N'Возраст',
		group_name		AS		N'Группа',
		direction_name	AS		N'Направление обучения'
FROM	Students, Groups, Directions
WHERE	direction = direction_id
AND		[group]	  = group_id
AND		CONVERT(INT, DATEDIFF(HOUR, birth_date, GETDATE())/365.25/24) BETWEEN 30 AND 40
ORDER BY birth_date DESC
--AND		CONVERT(INT, DATEDIFF(HOUR, birth_date, GETDATE())/365.25/24) >= 30
--AND		CONVERT(INT, DATEDIFF(HOUR, birth_date, GETDATE())/365.25/24) <= 40
--ORDER BY	group_name DESC,last_name 
--		ASC	 -	Ascending (В порядке возрастания)
--		DESC -  Desceding  (В порядке убывания)


--SELECT 

--    --CONCAT(last_name, ' ', first_name, ' ', middle_name) AS N'Преподаватель',
--    --discipline_name AS N'Дисциплина'
    
--    last_name       AS N'Фамилия',
--    first_name      AS N'Имя',
--    middle_name     AS N'Отчество',
--    discipline_name AS N'Дисциплина',
--    CONVERT(INT, DATEDIFF(HOUR, birth_date, GETDATE())/365.25/24)		AS		N'Возраст'

--FROM Teachers, Disciplines, TeachersDisciplinesRelation
--WHERE   teacher     = teacher_id
--AND     discipline  = discipline_id
--AND     last_name   = N'Глазунов' 
----ORDER BY discipline_name DESC, last_name;


	
