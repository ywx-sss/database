-- complex_query.sql
-- 实验 3：复杂查询（视图、嵌套查询、集合运算、分组聚合）

USE model;

-- ============================================================
-- 复杂查询一（教材第 8 题）：建立计算机系学生选课视图
-- ============================================================
DROP VIEW IF EXISTS V_CS_SC;

CREATE VIEW V_CS_SC AS
SELECT
    S.Sno   AS 学号,
    S.Sname AS 姓名,
    C.Cname AS 课程名,
    SC.Grade AS 成绩
FROM SC
JOIN S  ON SC.Sno = S.Sno
JOIN C  ON SC.Cno = C.Cno
WHERE S.Sdept = '计算机系';

-- ============================================================
-- 复杂查询二（教材第 8 题）：利用视图查询成绩 70~85 的记录
-- ============================================================
SELECT 姓名, 课程名
FROM V_CS_SC
WHERE 成绩 BETWEEN 70 AND 85
ORDER BY 姓名, 课程名;

-- ============================================================
-- 复杂查询三：查询从未选修"数据库原理"的计算机系学生
-- ============================================================
SELECT S.Sno, S.Sname, S.Sdept
FROM S
WHERE S.Sdept = '计算机系'
  AND NOT EXISTS (
      SELECT 1
      FROM SC
      JOIN C ON SC.Cno = C.Cno
      WHERE SC.Sno = S.Sno
        AND C.Cname = '数据库原理'
  );

-- ============================================================
-- 复杂查询四：查询平均成绩超过 85 分的学生学号、姓名及平均分
-- ============================================================
SELECT S.Sno, S.Sname, ROUND(AVG(SC.Grade), 2) AS AvgGrade
FROM S
JOIN SC ON S.Sno = SC.Sno
WHERE SC.Grade IS NOT NULL
GROUP BY S.Sno, S.Sname
HAVING AVG(SC.Grade) > 85
ORDER BY AvgGrade DESC;

-- ============================================================
-- 复杂查询五：查询"马莉"选修而"张帆"未选修的课程信息
-- ============================================================
SELECT C.Cno, C.Cname, C.Ccredit
FROM SC
JOIN S ON SC.Sno = S.Sno
JOIN C ON SC.Cno = C.Cno
WHERE S.Sname = '马莉'
  AND C.Cno NOT IN (
      SELECT SC2.Cno
      FROM SC SC2
      JOIN S s2 ON SC2.Sno = s2.Sno
      WHERE s2.Sname = '张帆'
  );

-- ============================================================
-- 复杂查询六：查询计算机系选修"数据结构"且由教授授课的排课信息
-- ============================================================
SELECT DISTINCT
    S.Sname,
    C.Cname,
    T.Tname,
    T.Ttitle,
    R.Rbuilding,
    RC.Weekday,
    RC.TimeSlot
FROM SC
JOIN S  ON SC.Sno = S.Sno
JOIN C  ON SC.Cno = C.Cno
JOIN TC ON TC.Cno = C.Cno
JOIN T  ON TC.Tno = T.Tno
JOIN RC ON RC.Cno = C.Cno
JOIN R  ON RC.Rno = R.Rno
WHERE S.Sdept = '计算机系'
  AND C.Cname = '数据结构'
  AND T.Ttitle = '教授'
ORDER BY S.Sname, RC.Weekday;
