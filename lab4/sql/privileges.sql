-- privileges.sql
-- 实验4：创建用户 STU 并授予 SC 表相关权限
-- 须以 root 等具备 GRANT 权限的账号执行

USE model;

DROP USER IF EXISTS 'STU'@'localhost';
CREATE USER 'STU'@'localhost' IDENTIFIED BY '123456';

GRANT SELECT ON model.SC TO 'STU'@'localhost';
GRANT UPDATE (Grade) ON model.SC TO 'STU'@'localhost';

FLUSH PRIVILEGES;

SHOW GRANTS FOR 'STU'@'localhost';
