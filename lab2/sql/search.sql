-- search.sql
-- 实验 2：标准 SQL 查询与数据操作

USE model;

-- ============================================================
-- 查询请求一：查询计算机系年龄不满 20 岁的学生姓名和年龄
-- ============================================================
SELECT Sname, Sage
FROM S
WHERE Sdept = '计算机系' AND Sage < 20;

-- ============================================================
-- 查询请求二：查询“马莉”选修的课程号和成绩
-- ============================================================
SELECT SC.Cno, Grade
FROM SC
JOIN S ON SC.Sno = S.Sno
WHERE S.Sname = '马莉';

-- ============================================================
-- 查询请求三：查询同时选修 C01 和 C05 的学生姓名和所在系
-- ============================================================
SELECT Sname, Sdept
FROM S
WHERE Sno IN (SELECT Sno FROM SC WHERE Cno = 'C01')
  AND Sno IN (SELECT Sno FROM SC WHERE Cno = 'C05');

-- ============================================================
-- 查询请求四：查询选修“C++程序设计”的学生学号、姓名和成绩
-- ============================================================
SELECT S.Sno, S.Sname, SC.Grade
FROM SC
JOIN S ON SC.Sno = S.Sno
JOIN C ON SC.Cno = C.Cno
WHERE C.Cname = 'C++程序设计';

-- ============================================================
-- 查询请求五：查询“王一平”选修课程的总学分
-- ============================================================
SELECT SUM(C.Ccredit) AS TotalCredit
FROM SC
JOIN C ON SC.Cno = C.Cno
JOIN S ON SC.Sno = S.Sno
WHERE S.Sname = '王一平';

-- ============================================================
-- 查询请求六：查询既未选修 C01 也未选修 C05 的学生姓名和所在系
-- ============================================================
SELECT Sname, Sdept
FROM S
WHERE Sno NOT IN (
    SELECT Sno FROM SC WHERE Cno IN ('C01', 'C05')
);

-- ============================================================
-- 查询请求七：查询姓“欧阳”的学生姓名和所在系
-- ============================================================
SELECT Sname, Sdept
FROM S
WHERE Sname LIKE '欧阳%';

-- ============================================================
-- 查询请求八：查询选修课程与“张帆”完全相同的学生姓名
-- ============================================================
SELECT s.Sname
FROM S s
WHERE s.Sno <> (SELECT Sno FROM S WHERE Sname = '张帆')
  AND (SELECT COUNT(*) FROM SC WHERE Sno = s.Sno)
      = (SELECT COUNT(*) FROM SC WHERE Sno = (SELECT Sno FROM S WHERE Sname = '张帆'))
  AND (SELECT COUNT(*) FROM SC
       WHERE Sno = s.Sno
         AND Cno IN (SELECT Cno FROM SC WHERE Sno = (SELECT Sno FROM S WHERE Sname = '张帆')))
      = (SELECT COUNT(*) FROM SC WHERE Sno = (SELECT Sno FROM S WHERE Sname = '张帆'));

-- ============================================================
-- 查询请求九：插入选课记录——信息系“董南”选修 C12
-- ============================================================
INSERT INTO SC (Sno, Cno, Grade)
SELECT Sno, 'C12', NULL
FROM S
WHERE Sname = '董南'
  AND NOT EXISTS (
      SELECT 1 FROM SC
      WHERE SC.Sno = S.Sno AND SC.Cno = 'C12'
  );

-- ============================================================
-- 查询请求十：将“数据结构”课程的学分修改为 3.5
-- ============================================================
UPDATE C
SET Ccredit = 3.5
WHERE Cname = '数据结构';

-- ============================================================
-- 查询请求十一：删除电子系学生选修 C02 的选课记录
-- ============================================================
DELETE FROM SC
WHERE Cno = 'C02'
  AND Sno IN (SELECT Sno FROM S WHERE Sdept = '电子系');
