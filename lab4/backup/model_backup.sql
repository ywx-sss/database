-- MySQL dump 10.13  Distrib 9.7.0, for Win64 (x86_64)
--
-- Host: localhost    Database: model
-- ------------------------------------------------------
-- Server version	9.7.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `b`
--

DROP TABLE IF EXISTS `b`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `b` (
  `Bno` char(13) NOT NULL COMMENT '书号(ISBN)',
  `Bname` varchar(80) NOT NULL COMMENT '书名',
  `Bauthor` varchar(50) NOT NULL COMMENT '作者',
  `Bpublisher` varchar(50) NOT NULL COMMENT '出版社',
  `Bprice` decimal(8,2) NOT NULL COMMENT '定价',
  PRIMARY KEY (`Bno`),
  CONSTRAINT `b_chk_1` CHECK ((`Bprice` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='参考书籍表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `b`
--

LOCK TABLES `b` WRITE;
/*!40000 ALTER TABLE `b` DISABLE KEYS */;
INSERT INTO `b` VALUES ('9787111213826','数据结构（C语言版）','严蔚敏','清华大学出版社',35.00),('9787111213827','高等数学（上册）','同济大学','高等教育出版社',47.30),('9787111213828','高等数学（下册）','同济大学','高等教育出版社',43.50),('9787111215936','编译原理（第2版）','Aho','机械工业出版社',89.00),('9787111544937','数据库系统概论（第6版）','王珊','高等教育出版社',49.80),('9787111544938','计算机组成与设计','Patterson','机械工业出版社',99.00),('9787111547426','操作系统概念（原书第9版）','Silberschatz','机械工业出版社',99.00),('9787111630807','线性代数（第2版）','居余马','清华大学出版社',42.00),('9787111638438','概率论与数理统计（第4版）','盛骤','高等教育出版社',38.60),('9787115351530','计算机网络（第7版）','谢希仁','电子工业出版社',45.00),('9787115351531','大学物理（上册）','马文蔚','高等教育出版社',44.00),('9787115351532','大学物理（下册）','马文蔚','高等教育出版社',41.00),('9787115417304','软件工程：实践者的研究方法','Pressman','机械工业出版社',79.00),('9787115428028','C++ Primer Plus（第6版）','Stephen Prata','人民邮电出版社',128.00),('9787115471658','Java核心技术 卷I','Cay Horstmann','机械工业出版社',119.00),('9787115545380','人工智能：一种现代的方法','Russell','人民邮电出版社',139.00),('9787115546608','Web前端开发技术','黑马程序员','人民邮电出版社',59.80),('9787115546615','机器学习','周志华','清华大学出版社',88.00),('9787115546622','信息安全原理与实践','Stallings','电子工业出版社',65.00),('9787115546639','Python编程：从入门到实践','Matthes','人民邮电出版社',89.00),('9787115546646','算法导论（第3版）','Cormen','机械工业出版社',128.00),('9787115546653','深入理解计算机系统','Bryant','机械工业出版社',139.00),('9787115546660','设计模式：可复用面向对象软件的基础','GoF','机械工业出版社',45.00),('9787115546667','SQL必知必会','Ben Forta','人民邮电出版社',49.00),('9787115546674','MySQL必知必会','Ben Forta','人民邮电出版社',39.00),('9787115546681','数据库设计与实现','施伯乐','高等教育出版社',55.00),('9787115546688','大数据技术原理与应用','林子雨','人民邮电出版社',59.00),('9787121310929','数字电路与逻辑设计','白中英','电子工业出版社',52.00),('9787302123456','数据库系统实现','Garcia-Molina','机械工业出版社',88.00),('9787302255659','离散数学及其应用','Rosen','清华大学出版社',76.00);
/*!40000 ALTER TABLE `b` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bc`
--

DROP TABLE IF EXISTS `bc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bc` (
  `Cno` char(3) NOT NULL COMMENT '课程号',
  `Bno` char(13) NOT NULL COMMENT '书号',
  `IsRequired` char(2) NOT NULL COMMENT '是否必购',
  PRIMARY KEY (`Cno`,`Bno`),
  KEY `Bno` (`Bno`),
  CONSTRAINT `bc_ibfk_1` FOREIGN KEY (`Cno`) REFERENCES `c` (`Cno`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `bc_ibfk_2` FOREIGN KEY (`Bno`) REFERENCES `b` (`Bno`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `bc_chk_1` CHECK ((`IsRequired` in (_utf8mb4'是',_utf8mb4'否')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='课程参考书表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bc`
--

LOCK TABLES `bc` WRITE;
/*!40000 ALTER TABLE `bc` DISABLE KEYS */;
INSERT INTO `bc` VALUES ('C01','9787111213827','是'),('C01','9787111213828','是'),('C01','9787115546646','否'),('C02','9787115351531','是'),('C02','9787115351532','是'),('C03','9787115428028','是'),('C03','9787115546639','否'),('C03','9787115546660','否'),('C04','9787111213826','是'),('C04','9787115546646','是'),('C04','9787115546653','否'),('C05','9787111544937','是'),('C05','9787115546674','是'),('C05','9787115546681','否'),('C05','9787302123456','否'),('C06','9787111547426','是'),('C06','9787115546653','否'),('C07','9787115351530','是'),('C07','9787115546667','否'),('C08','9787115417304','是'),('C08','9787115546660','否'),('C09','9787115546646','否'),('C09','9787302255659','是'),('C10','9787111630807','是'),('C10','9787111638438','否'),('C11','9787115471658','是'),('C11','9787115546639','否'),('C12','9787115545380','是'),('C12','9787115546615','是'),('C13','9787111215936','是'),('C13','9787115546646','否'),('C14','9787115546653','否'),('C14','9787121310929','是'),('C15','9787111638438','是'),('C15','9787302255659','否'),('C16','9787111544938','是'),('C16','9787115546653','是'),('C17','9787115546608','是'),('C17','9787115546667','否'),('C18','9787115545380','否'),('C18','9787115546615','是'),('C19','9787115546622','是'),('C19','9787115546688','否'),('C20','9787115428028','否'),('C20','9787115546639','是');
/*!40000 ALTER TABLE `bc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `c`
--

DROP TABLE IF EXISTS `c`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `c` (
  `Cno` char(3) NOT NULL COMMENT '课程号',
  `Cname` varchar(40) NOT NULL COMMENT '课程名',
  `Ccredit` decimal(3,1) NOT NULL COMMENT '学分',
  PRIMARY KEY (`Cno`),
  CONSTRAINT `c_chk_1` CHECK (((`Ccredit` > 0) and (`Ccredit` <= 10)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='课程表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `c`
--

LOCK TABLES `c` WRITE;
/*!40000 ALTER TABLE `c` DISABLE KEYS */;
INSERT INTO `c` VALUES ('C01','高等数学',4.0),('C02','大学物理',3.5),('C03','C++程序设计',3.0),('C04','数据结构',3.5),('C05','数据库原理',4.0),('C06','操作系统',3.5),('C07','计算机网络',3.0),('C08','软件工程',2.5),('C09','离散数学',3.0),('C10','线性代数',3.0),('C11','Java程序设计',3.0),('C12','人工智能导论',2.5),('C13','编译原理',3.5),('C14','数字电路',3.0),('C15','概率论与数理统计',3.0),('C16','计算机组成原理',3.5),('C17','Web开发技术',2.5),('C18','机器学习',3.0),('C19','信息安全概论',2.5),('C20','Python程序设计',2.5);
/*!40000 ALTER TABLE `c` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coursestat`
--

DROP TABLE IF EXISTS `coursestat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coursestat` (
  `Cno` char(3) NOT NULL COMMENT '课程号',
  `EnrollCount` int NOT NULL DEFAULT '0' COMMENT '选课人数',
  `AvgGrade` decimal(5,2) DEFAULT NULL COMMENT '平均成绩',
  PRIMARY KEY (`Cno`),
  CONSTRAINT `coursestat_ibfk_1` FOREIGN KEY (`Cno`) REFERENCES `c` (`Cno`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='课程选课统计表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coursestat`
--

LOCK TABLES `coursestat` WRITE;
/*!40000 ALTER TABLE `coursestat` DISABLE KEYS */;
INSERT INTO `coursestat` VALUES ('C01',25,84.04),('C02',13,82.15),('C03',19,84.32),('C04',12,84.83),('C05',20,86.65),('C06',12,84.00),('C07',13,81.15),('C08',7,83.14),('C09',16,81.75),('C10',16,86.50),('C11',9,84.89),('C12',4,79.75),('C13',5,83.40),('C14',5,86.60),('C15',10,84.10),('C16',5,82.00),('C17',2,81.50),('C18',2,82.00),('C19',2,82.00),('C20',1,90.00);
/*!40000 ALTER TABLE `coursestat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `r`
--

DROP TABLE IF EXISTS `r`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `r` (
  `Rno` char(6) NOT NULL COMMENT '教室编号',
  `Rbuilding` varchar(30) NOT NULL COMMENT '所在教学楼',
  `Rcapacity` int NOT NULL COMMENT '容纳人数',
  `Rtype` varchar(20) NOT NULL COMMENT '教室类型',
  PRIMARY KEY (`Rno`),
  CONSTRAINT `r_chk_1` CHECK ((`Rcapacity` > 0)),
  CONSTRAINT `r_chk_2` CHECK ((`Rtype` in (_utf8mb4'普通教室',_utf8mb4'多媒体教室',_utf8mb4'实验室')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='教室表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `r`
--

LOCK TABLES `r` WRITE;
/*!40000 ALTER TABLE `r` DISABLE KEYS */;
INSERT INTO `r` VALUES ('A10101','教学楼A',120,'多媒体教室'),('A10102','教学楼A',120,'多媒体教室'),('A10201','教学楼A',80,'普通教室'),('A10202','教学楼A',80,'普通教室'),('A10301','教学楼A',60,'普通教室'),('A20101','教学楼A',150,'多媒体教室'),('A20102','教学楼A',150,'多媒体教室'),('B10101','教学楼B',100,'多媒体教室'),('B10102','教学楼B',100,'普通教室'),('B10201','教学楼B',90,'普通教室'),('B20101','教学楼B',70,'多媒体教室'),('B20201','教学楼B',50,'实验室'),('C10101','实验楼C',40,'实验室'),('C10102','实验楼C',40,'实验室'),('C10201','实验楼C',45,'实验室'),('C10202','实验楼C',45,'实验室'),('C20101','实验楼C',35,'实验室'),('D10101','教学楼D',200,'多媒体教室'),('D10102','教学楼D',200,'多媒体教室'),('D10201','教学楼D',80,'普通教室'),('D10202','教学楼D',80,'普通教室'),('D20101','教学楼D',60,'普通教室'),('E10101','工学馆E',55,'实验室'),('E10102','工学馆E',55,'实验室'),('E10201','工学馆E',48,'实验室');
/*!40000 ALTER TABLE `r` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rc`
--

DROP TABLE IF EXISTS `rc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rc` (
  `Cno` char(3) NOT NULL COMMENT '课程号',
  `Rno` char(6) NOT NULL COMMENT '教室编号',
  `Weekday` tinyint NOT NULL COMMENT '星期(1-7)',
  `TimeSlot` varchar(20) NOT NULL COMMENT '节次',
  PRIMARY KEY (`Cno`,`Rno`,`Weekday`,`TimeSlot`),
  KEY `Rno` (`Rno`),
  CONSTRAINT `rc_ibfk_1` FOREIGN KEY (`Cno`) REFERENCES `c` (`Cno`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `rc_ibfk_2` FOREIGN KEY (`Rno`) REFERENCES `r` (`Rno`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `rc_chk_1` CHECK (((`Weekday` >= 1) and (`Weekday` <= 7)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='课程教室排课表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rc`
--

LOCK TABLES `rc` WRITE;
/*!40000 ALTER TABLE `rc` DISABLE KEYS */;
INSERT INTO `rc` VALUES ('C01','A10101',1,'1-2节'),('C01','A10101',3,'1-2节'),('C07','A10201',3,'7-8节'),('C07','A10202',5,'7-8节'),('C10','A10301',2,'7-8节'),('C04','A20101',2,'1-2节'),('C04','A20102',4,'1-2节'),('C02','B10101',2,'3-4节'),('C02','B10101',4,'3-4节'),('C09','B10102',3,'7-8节'),('C09','B10201',1,'7-8节'),('C06','B20101',2,'5-6节'),('C06','B20201',5,'5-6节'),('C03','C10101',1,'5-6节'),('C16','C10101',3,'1-2节'),('C03','C10102',3,'5-6节'),('C11','C10201',5,'1-2节'),('C11','C10202',5,'3-4节'),('C13','C20101',2,'9-10节'),('C05','D10101',1,'3-4节'),('C15','D10101',2,'5-6节'),('C05','D10102',3,'3-4节'),('C15','D10102',4,'5-6节'),('C08','D10201',4,'1-2节'),('C08','D10202',2,'3-4节'),('C10','D20101',4,'7-8节'),('C12','E10101',1,'9-10节'),('C14','E10101',5,'7-8节'),('C12','E10102',3,'9-10节'),('C18','E10102',4,'1-2节'),('C13','E10201',4,'9-10节'),('C14','E10201',5,'9-10节');
/*!40000 ALTER TABLE `rc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `s`
--

DROP TABLE IF EXISTS `s`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `s` (
  `Sno` char(10) NOT NULL COMMENT '学号',
  `Sname` varchar(20) NOT NULL COMMENT '姓名',
  `Sage` int NOT NULL COMMENT '年龄',
  `Ssex` char(2) NOT NULL COMMENT '性别',
  `Sdept` varchar(20) NOT NULL COMMENT '所在系',
  PRIMARY KEY (`Sno`),
  CONSTRAINT `s_chk_1` CHECK (((`Sage` >= 15) and (`Sage` <= 40))),
  CONSTRAINT `s_chk_2` CHECK ((`Ssex` in (_utf8mb4'男',_utf8mb4'女')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='学生表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `s`
--

LOCK TABLES `s` WRITE;
/*!40000 ALTER TABLE `s` DISABLE KEYS */;
INSERT INTO `s` VALUES ('2021001001','马莉',19,'女','计算机系'),('2021001002','张帆',20,'男','计算机系'),('2021001003','李晓明',21,'男','计算机系'),('2021001004','王芳',18,'女','计算机系'),('2021001005','刘洋',19,'男','计算机系'),('2021001006','陈静',20,'女','计算机系'),('2021001007','赵磊',22,'男','计算机系'),('2021001008','孙婷',19,'女','计算机系'),('2021001009','周杰',21,'男','计算机系'),('2021001010','吴敏',18,'女','计算机系'),('2021002001','王一平',20,'男','信息系'),('2021002002','董南',19,'男','信息系'),('2021002003','黄丽',21,'女','信息系'),('2021002004','郑浩',20,'男','信息系'),('2021002005','林雪',22,'女','信息系'),('2021002006','何伟',19,'男','信息系'),('2021002007','许琳',20,'女','信息系'),('2021002008','冯刚',21,'男','信息系'),('2021002009','曹颖',19,'女','信息系'),('2021002010','谢鹏',20,'男','信息系'),('2021003001','欧阳峰',20,'男','电子系'),('2021003002','欧阳娜',19,'女','电子系'),('2021003003','欧阳明',21,'男','电子系'),('2021003004','钱进',20,'男','电子系'),('2021003005','沈洁',19,'女','电子系'),('2021003006','韩冰',22,'男','电子系'),('2021003007','唐悦',20,'女','电子系'),('2021003008','曹阳',21,'男','电子系'),('2021003009','宋佳',19,'女','电子系'),('2021003010','秦朗',20,'男','电子系'),('2021004001','白雪',20,'女','数学系'),('2021004002','石磊',19,'男','数学系'),('2021004003','蒋欣',21,'女','数学系'),('2021004004','潘俊',20,'男','数学系'),('2021004005','袁媛',19,'女','数学系'),('2021004006','邓超',22,'男','数学系'),('2021004007','谢娜',19,'女','数学系'),('2021004008','胡歌',20,'男','数学系'),('2021004009','高圆圆',21,'女','数学系'),('2021004010','林志玲',20,'女','数学系'),('2021005001','梁朝伟',22,'男','物理系'),('2021005002','张曼玉',19,'女','物理系'),('2021005003','刘德华',20,'男','物理系'),('2021005004','张学友',21,'男','物理系'),('2021005005','郭富城',19,'男','物理系'),('2021005006','黎明',20,'男','物理系'),('2021005007','巩俐',21,'女','物理系'),('2021005008','章子怡',19,'女','物理系'),('2021005009','周迅',20,'女','物理系'),('2021005010','赵薇',22,'女','物理系');
/*!40000 ALTER TABLE `s` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sc`
--

DROP TABLE IF EXISTS `sc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sc` (
  `Sno` char(10) NOT NULL COMMENT '学号',
  `Cno` char(3) NOT NULL COMMENT '课程号',
  `Grade` int DEFAULT NULL COMMENT '成绩',
  PRIMARY KEY (`Sno`,`Cno`),
  KEY `Cno` (`Cno`),
  CONSTRAINT `sc_ibfk_1` FOREIGN KEY (`Sno`) REFERENCES `s` (`Sno`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `sc_ibfk_2` FOREIGN KEY (`Cno`) REFERENCES `c` (`Cno`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `sc_chk_1` CHECK (((`Grade` is null) or ((`Grade` >= 0) and (`Grade` <= 100))))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='选课表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sc`
--

LOCK TABLES `sc` WRITE;
/*!40000 ALTER TABLE `sc` DISABLE KEYS */;
INSERT INTO `sc` VALUES ('2021001001','C01',88),('2021001001','C03',92),('2021001001','C04',90),('2021001001','C05',85),('2021001001','C09',78),('2021001002','C01',76),('2021001002','C03',82),('2021001002','C05',90),('2021001002','C09',88),('2021001002','C13',88),('2021001003','C01',70),('2021001003','C03',75),('2021001003','C05',80),('2021001003','C09',72),('2021001004','C01',95),('2021001004','C03',89),('2021001004','C04',91),('2021001004','C06',87),('2021001005','C01',82),('2021001005','C05',77),('2021001005','C06',84),('2021001005','C07',79),('2021001006','C02',73),('2021001006','C07',86),('2021001006','C08',81),('2021001006','C11',88),('2021001007','C03',79),('2021001007','C04',83),('2021001007','C08',88),('2021001007','C13',76),('2021001008','C01',91),('2021001008','C05',85),('2021001008','C10',87),('2021001008','C16',82),('2021001009','C01',88),('2021001009','C05',92),('2021001009','C11',78),('2021001009','C18',80),('2021001010','C03',94),('2021001010','C06',81),('2021001010','C12',86),('2021001010','C20',90),('2021002001','C01',85),('2021002001','C02',78),('2021002001','C04',90),('2021002001','C05',88),('2021002001','C07',82),('2021002002','C01',80),('2021002002','C03',76),('2021002002','C07',84),('2021002002','C12',79),('2021002002','C13',88),('2021002003','C02',88),('2021002003','C05',91),('2021002003','C08',79),('2021002003','C15',85),('2021002004','C03',85),('2021002004','C04',77),('2021002004','C11',90),('2021002004','C17',83),('2021002005','C01',83),('2021002005','C06',86),('2021002005','C09',80),('2021002005','C10',88),('2021002006','C03',77),('2021002006','C07',74),('2021002006','C09',88),('2021002006','C19',82),('2021002007','C01',78),('2021002007','C05',86),('2021002007','C10',92),('2021002007','C15',85),('2021002008','C04',80),('2021002008','C06',84),('2021002008','C13',78),('2021002008','C16',81),('2021002009','C02',86),('2021002009','C05',89),('2021002009','C08',77),('2021002009','C11',91),('2021002010','C03',82),('2021002010','C07',88),('2021002010','C12',75),('2021002010','C18',84),('2021002010','C19',NULL),('2021003001','C01',86),('2021003001','C05',83),('2021003001','C14',88),('2021003002','C03',90),('2021003002','C05',87),('2021003002','C14',85),('2021003003','C04',83),('2021003003','C06',91),('2021003003','C16',78),('2021003004','C01',88),('2021003004','C07',76),('2021003004','C14',90),('2021003005','C03',89),('2021003005','C08',82),('2021003005','C11',87),('2021003005','C17',80),('2021003006','C05',85),('2021003006','C11',80),('2021003006','C14',83),('2021003007','C01',90),('2021003007','C09',86),('2021003007','C10',84),('2021003007','C15',88),('2021003008','C06',85),('2021003008','C07',82),('2021003008','C10',79),('2021003009','C03',88),('2021003009','C04',91),('2021003009','C05',86),('2021003009','C12',79),('2021003010','C01',84),('2021003010','C14',87),('2021003010','C16',83),('2021004001','C01',92),('2021004001','C09',80),('2021004001','C10',88),('2021004001','C15',85),('2021004002','C02',76),('2021004002','C09',84),('2021004002','C10',90),('2021004002','C15',78),('2021004003','C03',87),('2021004003','C04',91),('2021004003','C05',88),('2021004003','C09',83),('2021004004','C01',85),('2021004004','C06',78),('2021004004','C07',83),('2021004004','C10',86),('2021004005','C01',80),('2021004005','C09',82),('2021004005','C10',88),('2021004005','C15',79),('2021004006','C02',84),('2021004006','C05',87),('2021004006','C09',76),('2021004006','C15',91),('2021004007','C01',88),('2021004007','C03',78),('2021004007','C10',85),('2021004007','C15',82),('2021004008','C04',80),('2021004008','C06',86),('2021004008','C09',84),('2021004008','C11',79),('2021004009','C01',81),('2021004009','C05',90),('2021004009','C10',87),('2021004009','C15',83),('2021004010','C02',77),('2021004010','C03',86),('2021004010','C09',89),('2021004010','C10',84),('2021005001','C01',79),('2021005001','C02',88),('2021005001','C10',82),('2021005001','C15',85),('2021005002','C01',83),('2021005002','C02',85),('2021005002','C09',78),('2021005002','C10',90),('2021005003','C01',82),('2021005003','C03',90),('2021005003','C05',86),('2021005003','C07',84),('2021005004','C02',80),('2021005004','C04',77),('2021005004','C06',84),('2021005004','C16',86),('2021005005','C03',85),('2021005005','C07',81),('2021005005','C08',88),('2021005005','C11',79),('2021005006','C01',83),('2021005006','C02',84),('2021005006','C09',79),('2021005006','C10',86),('2021005007','C02',86),('2021005007','C05',88),('2021005007','C07',80),('2021005007','C11',92),('2021005008','C03',78),('2021005008','C04',85),('2021005008','C06',82),('2021005008','C08',87),('2021005009','C01',84),('2021005009','C05',90),('2021005009','C09',81),('2021005009','C13',87),('2021005010','C02',83),('2021005010','C06',80),('2021005010','C07',76),('2021005010','C10',88);
/*!40000 ALTER TABLE `sc` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trig_check_enroll_limit` BEFORE INSERT ON `sc` FOR EACH ROW BEGIN
    DECLARE v_count INT DEFAULT 0;

    SELECT COUNT(*) INTO v_count
    FROM SC
    WHERE Sno = NEW.Sno;

    IF v_count >= 5 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = '选课门数已达上限（5 门），无法继续选课';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trig_update_course_stat` AFTER INSERT ON `sc` FOR EACH ROW BEGIN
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
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `t`
--

DROP TABLE IF EXISTS `t`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t` (
  `Tno` char(4) NOT NULL COMMENT '教师编号',
  `Tname` varchar(20) NOT NULL COMMENT '姓名',
  `Ttitle` varchar(20) NOT NULL COMMENT '职称',
  `Tdept` varchar(20) NOT NULL COMMENT '所在系',
  `Tphone` varchar(20) DEFAULT NULL COMMENT '联系电话',
  PRIMARY KEY (`Tno`),
  CONSTRAINT `t_chk_1` CHECK ((`Ttitle` in (_utf8mb4'教授',_utf8mb4'副教授',_utf8mb4'讲师',_utf8mb4'助教')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='教师表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t`
--

LOCK TABLES `t` WRITE;
/*!40000 ALTER TABLE `t` DISABLE KEYS */;
INSERT INTO `t` VALUES ('T001','王建国','教授','计算机系','13800001001'),('T002','李秀兰','教授','计算机系','13800001002'),('T003','张明远','副教授','计算机系','13800001003'),('T004','陈晓红','副教授','计算机系','13800001004'),('T005','刘志强','讲师','计算机系','13800001005'),('T006','赵文静','讲师','信息系','13800001006'),('T007','孙海涛','教授','信息系','13800001007'),('T008','周雅琴','副教授','信息系','13800001008'),('T009','吴天宇','讲师','电子系','13800001009'),('T010','郑丽华','副教授','电子系','13800001010'),('T011','钱伟民','教授','数学系','13800001011'),('T012','冯雪梅','讲师','数学系','13800001012'),('T013','褚志刚','副教授','物理系','13800001013'),('T014','卫小红','讲师','物理系','13800001014'),('T015','蒋大伟','助教','计算机系','13800001015'),('T016','沈明珠','助教','信息系','13800001016'),('T017','韩立新','教授','计算机系','13800001017'),('T018','杨光','副教授','信息系','13800001018'),('T019','朱建平','讲师','电子系','13800001019'),('T020','秦芳','讲师','数学系','13800001020');
/*!40000 ALTER TABLE `t` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tc`
--

DROP TABLE IF EXISTS `tc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tc` (
  `Tno` char(4) NOT NULL COMMENT '教师编号',
  `Cno` char(3) NOT NULL COMMENT '课程号',
  `Semester` varchar(20) NOT NULL COMMENT '开课学期',
  PRIMARY KEY (`Tno`,`Cno`,`Semester`),
  KEY `Cno` (`Cno`),
  CONSTRAINT `tc_ibfk_1` FOREIGN KEY (`Tno`) REFERENCES `t` (`Tno`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `tc_ibfk_2` FOREIGN KEY (`Cno`) REFERENCES `c` (`Cno`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='教师授课表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tc`
--

LOCK TABLES `tc` WRITE;
/*!40000 ALTER TABLE `tc` DISABLE KEYS */;
INSERT INTO `tc` VALUES ('T001','C01','2024-2025-1'),('T011','C01','2024-2025-2'),('T007','C02','2024-2025-1'),('T003','C03','2024-2025-1'),('T002','C04','2024-2025-1'),('T001','C05','2024-2025-1'),('T017','C05','2024-2025-2'),('T004','C06','2024-2025-1'),('T005','C07','2024-2025-1'),('T018','C07','2024-2025-2'),('T006','C08','2024-2025-1'),('T018','C08','2024-2025-2'),('T008','C09','2024-2025-1'),('T012','C09','2024-2025-2'),('T009','C10','2024-2025-1'),('T011','C10','2024-2025-1'),('T003','C11','2024-2025-2'),('T010','C12','2024-2025-1'),('T004','C13','2024-2025-2'),('T007','C14','2024-2025-2'),('T008','C15','2024-2025-2'),('T012','C15','2024-2025-1'),('T002','C16','2024-2025-2'),('T005','C17','2024-2025-2'),('T010','C18','2024-2025-2'),('T017','C18','2024-2025-1'),('T006','C19','2024-2025-2'),('T009','C20','2024-2025-2');
/*!40000 ALTER TABLE `tc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_cs_sc`
--

DROP TABLE IF EXISTS `v_cs_sc`;
/*!50001 DROP VIEW IF EXISTS `v_cs_sc`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_cs_sc` AS SELECT 
 1 AS `学号`,
 1 AS `姓名`,
 1 AS `课程名`,
 1 AS `成绩`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `v_cs_sc`
--

/*!50001 DROP VIEW IF EXISTS `v_cs_sc`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_cs_sc` AS select `s`.`Sno` AS `学号`,`s`.`Sname` AS `姓名`,`c`.`Cname` AS `课程名`,`sc`.`Grade` AS `成绩` from ((`sc` join `s` on((`sc`.`Sno` = `s`.`Sno`))) join `c` on((`sc`.`Cno` = `c`.`Cno`))) where (`s`.`Sdept` = '计算机系') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-04 14:24:46
