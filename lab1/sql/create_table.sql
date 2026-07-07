-- create_table.sql
-- 在 model 模式下定义学生选课数据库基本表及组合表

USE model;

-- 删除已存在的表（按外键依赖顺序）
DROP TABLE IF EXISTS BC;
DROP TABLE IF EXISTS RC;
DROP TABLE IF EXISTS TC;
DROP TABLE IF EXISTS SC;
DROP TABLE IF EXISTS S;
DROP TABLE IF EXISTS T;
DROP TABLE IF EXISTS R;
DROP TABLE IF EXISTS B;
DROP TABLE IF EXISTS C;

-- ===================== 基本表 =====================

-- 学生表 S
CREATE TABLE S (
    Sno     CHAR(10)      NOT NULL COMMENT '学号',
    Sname   VARCHAR(20)   NOT NULL COMMENT '姓名',
    Sage    INT           NOT NULL COMMENT '年龄',
    Ssex    CHAR(2)       NOT NULL COMMENT '性别',
    Sdept   VARCHAR(20)   NOT NULL COMMENT '所在系',
    PRIMARY KEY (Sno),
    CHECK (Sage >= 15 AND Sage <= 40),
    CHECK (Ssex IN ('男', '女'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学生表';

-- 课程表 C
CREATE TABLE C (
    Cno     CHAR(3)       NOT NULL COMMENT '课程号',
    Cname   VARCHAR(40)   NOT NULL COMMENT '课程名',
    Ccredit DECIMAL(3,1)  NOT NULL COMMENT '学分',
    PRIMARY KEY (Cno),
    CHECK (Ccredit > 0 AND Ccredit <= 10)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程表';

-- 教师表 T
CREATE TABLE T (
    Tno     CHAR(4)       NOT NULL COMMENT '教师编号',
    Tname   VARCHAR(20)   NOT NULL COMMENT '姓名',
    Ttitle  VARCHAR(20)   NOT NULL COMMENT '职称',
    Tdept   VARCHAR(20)   NOT NULL COMMENT '所在系',
    Tphone  VARCHAR(20)   NULL     COMMENT '联系电话',
    PRIMARY KEY (Tno),
    CHECK (Ttitle IN ('教授', '副教授', '讲师', '助教'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='教师表';

-- 教室表 R
CREATE TABLE R (
    Rno       CHAR(6)     NOT NULL COMMENT '教室编号',
    Rbuilding VARCHAR(30) NOT NULL COMMENT '所在教学楼',
    Rcapacity INT         NOT NULL COMMENT '容纳人数',
    Rtype     VARCHAR(20) NOT NULL COMMENT '教室类型',
    PRIMARY KEY (Rno),
    CHECK (Rcapacity > 0),
    CHECK (Rtype IN ('普通教室', '多媒体教室', '实验室'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='教室表';

-- 参考书籍表 B
CREATE TABLE B (
    Bno        CHAR(13)    NOT NULL COMMENT '书号(ISBN)',
    Bname      VARCHAR(80) NOT NULL COMMENT '书名',
    Bauthor    VARCHAR(50) NOT NULL COMMENT '作者',
    Bpublisher VARCHAR(50) NOT NULL COMMENT '出版社',
    Bprice     DECIMAL(8,2) NOT NULL COMMENT '定价',
    PRIMARY KEY (Bno),
    CHECK (Bprice >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='参考书籍表';

-- ===================== 组合表（联系表） =====================

-- 选课表 SC：学生—课程
CREATE TABLE SC (
    Sno     CHAR(10)      NOT NULL COMMENT '学号',
    Cno     CHAR(3)       NOT NULL COMMENT '课程号',
    Grade   INT           NULL     COMMENT '成绩',
    PRIMARY KEY (Sno, Cno),
    CHECK (Grade IS NULL OR (Grade >= 0 AND Grade <= 100)),
    FOREIGN KEY (Sno) REFERENCES S(Sno)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (Cno) REFERENCES C(Cno)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='选课表';

-- 授课表 TC：教师—课程
CREATE TABLE TC (
    Tno     CHAR(4)       NOT NULL COMMENT '教师编号',
    Cno     CHAR(3)       NOT NULL COMMENT '课程号',
    Semester VARCHAR(20)  NOT NULL COMMENT '开课学期',
    PRIMARY KEY (Tno, Cno, Semester),
    FOREIGN KEY (Tno) REFERENCES T(Tno)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (Cno) REFERENCES C(Cno)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='教师授课表';

-- 排课表 RC：课程—教室
CREATE TABLE RC (
    Cno      CHAR(3)      NOT NULL COMMENT '课程号',
    Rno      CHAR(6)      NOT NULL COMMENT '教室编号',
    Weekday  TINYINT      NOT NULL COMMENT '星期(1-7)',
    TimeSlot VARCHAR(20)  NOT NULL COMMENT '节次',
    PRIMARY KEY (Cno, Rno, Weekday, TimeSlot),
    CHECK (Weekday >= 1 AND Weekday <= 7),
    FOREIGN KEY (Cno) REFERENCES C(Cno)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (Rno) REFERENCES R(Rno)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程教室排课表';

-- 参考书表 BC：课程—参考书籍
CREATE TABLE BC (
    Cno        CHAR(3)    NOT NULL COMMENT '课程号',
    Bno        CHAR(13)   NOT NULL COMMENT '书号',
    IsRequired CHAR(2)    NOT NULL COMMENT '是否必购',
    PRIMARY KEY (Cno, Bno),
    CHECK (IsRequired IN ('是', '否')),
    FOREIGN KEY (Cno) REFERENCES C(Cno)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (Bno) REFERENCES B(Bno)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程参考书表';
