-- trigger.sql
-- 实验 3：触发器定义
-- 数据库：SCHOOL / model

USE model;

-- ============================================================
-- 辅助表：课程选课统计（供触发器维护）
-- ============================================================
DROP TABLE IF EXISTS CourseStat;

CREATE TABLE CourseStat (
    Cno         CHAR(3)       NOT NULL COMMENT '课程号',
    EnrollCount INT           NOT NULL DEFAULT 0 COMMENT '选课人数',
    AvgGrade    DECIMAL(5, 2) NULL     COMMENT '平均成绩',
    PRIMARY KEY (Cno),
    FOREIGN KEY (Cno) REFERENCES C(Cno)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程选课统计表';

INSERT INTO CourseStat (Cno, EnrollCount, AvgGrade)
SELECT
    SC.Cno,
    COUNT(*) AS EnrollCount,
    ROUND(AVG(SC.Grade), 2) AS AvgGrade
FROM SC
GROUP BY SC.Cno;

-- ============================================================
-- 触发器一：AFTER INSERT ON SC
-- 新增选课后自动更新 CourseStat 中的选课人数与平均成绩
-- ============================================================
DROP TRIGGER IF EXISTS trig_update_course_stat;

DELIMITER $$

CREATE TRIGGER trig_update_course_stat
AFTER INSERT ON SC
FOR EACH ROW
BEGIN
    DECLARE v_exists INT DEFAULT 0;

    SELECT COUNT(*) INTO v_exists
    FROM CourseStat
    WHERE Cno = NEW.Cno;

    IF v_exists = 0 THEN
        INSERT INTO CourseStat (Cno, EnrollCount, AvgGrade)
        VALUES (
            NEW.Cno,
            1,
            CASE WHEN NEW.Grade IS NULL THEN NULL ELSE NEW.Grade END
        );
    ELSE
        UPDATE CourseStat
        SET
            EnrollCount = EnrollCount + 1,
            AvgGrade = (
                SELECT ROUND(AVG(Grade), 2)
                FROM SC
                WHERE Cno = NEW.Cno
                  AND Grade IS NOT NULL
            )
        WHERE Cno = NEW.Cno;
    END IF;
END$$

DELIMITER ;

-- ============================================================
-- 触发器二：BEFORE INSERT ON SC
-- 选课前检查该生已选课程数是否达到上限（5 门）
-- ============================================================
DROP TRIGGER IF EXISTS trig_check_enroll_limit;

DELIMITER $$

CREATE TRIGGER trig_check_enroll_limit
BEFORE INSERT ON SC
FOR EACH ROW
BEGIN
    DECLARE v_count INT DEFAULT 0;

    SELECT COUNT(*) INTO v_count
    FROM SC
    WHERE Sno = NEW.Sno;

    IF v_count >= 5 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = '选课门数已达上限（5 门），无法继续选课';
    END IF;
END$$

DELIMITER ;
