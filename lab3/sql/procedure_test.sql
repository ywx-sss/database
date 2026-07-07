-- procedure_test.sql
-- 实验 3：存储过程调用与测试

USE model;

-- 查询马莉的成绩单
CALL proc_student_transcript('2021001001');

-- 为信息系学生谢鹏（当前 4 门课）办理选课
CALL proc_enroll_course('2021002010', 'C19', @msg);
SELECT @msg AS enroll_result;

-- 查询计算机系平均成绩前 5 名
CALL proc_dept_top_students('计算机系', 5);
