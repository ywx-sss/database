-- procedure.sql
-- 实验 3：存储过程定义与调用示例
-- 数据库：SCHOOL / model

USE model;

-- ============================================================
-- 存储过程一：按学号查询学生成绩单
-- ============================================================
DROP PROCEDURE IF EXISTS proc_student_transcript;

DELIMITER $$

CREATE PROCEDURE proc_student_transcript(
    IN p_sno CHAR(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci
)
BEGIN
    SELECT
        S.Sno,
        S.Sname,
        S.Sdept,
        C.Cno,
        C.Cname,
        C.Ccredit,
        SC.Grade
    FROM S
    JOIN SC ON S.Sno = SC.Sno
    JOIN C  ON SC.Cno = C.Cno
    WHERE S.Sno = p_sno
    ORDER BY C.Cno;
END$$

DELIMITER ;

-- ============================================================
-- 存储过程二：为学生办理选课（含存在性与重复性检查）
-- ============================================================
DROP PROCEDURE IF EXISTS proc_enroll_course;

DELIMITER $$

CREATE PROCEDURE proc_enroll_course(
    IN  p_sno  CHAR(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
    IN  p_cno  CHAR(3)  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
    OUT p_msg  VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci
)
BEGIN
    DECLARE v_student INT DEFAULT 0;
    DECLARE v_course  INT DEFAULT 0;
    DECLARE v_exists  INT DEFAULT 0;

    SELECT COUNT(*) INTO v_student FROM S  WHERE Sno = p_sno;
    SELECT COUNT(*) INTO v_course  FROM C  WHERE Cno = p_cno;
    SELECT COUNT(*) INTO v_exists
    FROM SC
    WHERE Sno = p_sno AND Cno = p_cno;

    IF v_student = 0 THEN
        SET p_msg = '选课失败：学号不存在';
    ELSEIF v_course = 0 THEN
        SET p_msg = '选课失败：课程号不存在';
    ELSEIF v_exists > 0 THEN
        SET p_msg = '选课失败：该生已选修此课程';
    ELSE
        INSERT INTO SC (Sno, Cno, Grade)
        VALUES (p_sno, p_cno, NULL);
        SET p_msg = '选课成功';
    END IF;
END$$

DELIMITER ;

-- ============================================================
-- 存储过程三：统计指定院系学生的平均成绩排名（前 N 名）
-- ============================================================
DROP PROCEDURE IF EXISTS proc_dept_top_students;

DELIMITER $$

CREATE PROCEDURE proc_dept_top_students(
    IN p_dept VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
    IN p_top  INT
)
BEGIN
    SELECT
        S.Sno,
        S.Sname,
        ROUND(AVG(SC.Grade), 2) AS AvgGrade
    FROM S
    JOIN SC ON S.Sno = SC.Sno
    WHERE S.Sdept = p_dept
      AND SC.Grade IS NOT NULL
    GROUP BY S.Sno, S.Sname
    ORDER BY AvgGrade DESC
    LIMIT p_top;
END$$

DELIMITER ;
