-- run_all.sql
-- 实验4：按顺序执行权限脚本与验证脚本
-- 备份/恢复请使用 backup.bat 与 recover.bat（命令行工具）

-- 说明：备份/恢复请使用 backup.bat、recover.bat
-- 本脚本仅执行权限授予与恢复验证（不含收回权限与 STU 用户测试）

SOURCE privileges.sql;
SOURCE verify.sql;
