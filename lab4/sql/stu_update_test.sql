-- stu_update_test.sql
USE model;
UPDATE SC SET Grade = 95 WHERE Sno = '2021001001' AND Cno = 'C01';
SELECT Sno, Cno, Grade FROM SC WHERE Sno = '2021001001' AND Cno = 'C01';
