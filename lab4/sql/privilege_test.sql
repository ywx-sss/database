-- privilege_test.sql
-- 实验4：以 STU 用户测试 SELECT / UPDATE 权限
-- 请在 Navicat 中以 STU@localhost 连接后分别执行各段

USE model;

-- 测试 1：查询 SC 表（应成功）
SELECT Sno, Cno, Grade
FROM SC
WHERE Sno = '2021001001'
ORDER BY Cno;

-- 测试 2：更新 Grade 字段（应成功）
UPDATE SC
SET Grade = 95
WHERE Sno = '2021001001' AND Cno = 'C01';

SELECT Sno, Cno, Grade
FROM SC
WHERE Sno = '2021001001' AND Cno = 'C01';

-- 测试 3：尝试更新非授权列（应失败）
-- UPDATE SC SET Cno = 'C99' WHERE Sno = '2021001001' AND Cno = 'C01';

-- 测试 4：尝试查询 S 表（应失败，未授权）
-- SELECT * FROM S LIMIT 5;
