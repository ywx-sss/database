-- trigger_test.sql
-- 实验 3：触发器测试脚本
-- 注意：trig_check_enroll_limit 限制每人最多 5 门课，测试 trig_update_course_stat 须选用未满 5 门的学生

USE model;

-- ============================================================
-- 查看 SC 表上的触发器
-- ============================================================
SHOW TRIGGERS WHERE `Table` = 'sc';

-- ============================================================
-- 触发器 trig_update_course_stat 测试
-- 使用张帆（2021001002）：初始数据仅 4 门课，可再选第 5 门
-- ============================================================

-- 确认该生当前选课门数（应小于 5）
SELECT S.Sname, COUNT(*) AS course_count
FROM SC
JOIN S ON SC.Sno = S.Sno
WHERE SC.Sno = '2021001002'
GROUP BY S.Sname;

-- 测试前：查看 C13 课程统计
SELECT * FROM CourseStat WHERE Cno = 'C13';

-- 插入选课记录（张帆选修 C13，成绩 88；若已存在则跳过）
INSERT INTO SC (Sno, Cno, Grade)
SELECT '2021001002', 'C13', 88
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM SC WHERE Sno = '2021001002' AND Cno = 'C13'
);

-- 测试后：CourseStat 中 C13 的选课人数与平均分应已更新
SELECT * FROM CourseStat WHERE Cno = 'C13';

-- ============================================================
-- 触发器 trig_check_enroll_limit 测试
-- 使用马莉（2021001001）：初始数据已有 5 门课，第 6 次选课应被拒绝
-- 请单独选中下面 INSERT 语句执行，预期报错
-- ============================================================
INSERT INTO SC (Sno, Cno, Grade)
SELECT '2021001002', 'C02', NULL
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM SC WHERE Sno = '2021001002' AND Cno = 'C02'
);

SELECT SC.Sno, S.Sname, COUNT(*) AS course_count
FROM SC
JOIN S ON SC.Sno = S.Sno
WHERE S.Sname IN ('马莉', '张帆')
GROUP BY SC.Sno, S.Sname;
