-- revoke_privileges.sql
-- 实验4：收回 STU 用户对 SC 表的全部权限
-- 须在 root 控制台执行，且完成权限测试后再运行

REVOKE ALL PRIVILEGES ON model.SC FROM 'STU'@'localhost';
FLUSH PRIVILEGES;

SHOW GRANTS FOR 'STU'@'localhost';
