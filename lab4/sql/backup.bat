@echo off
chcp 65001 >nul
REM 实验4：备份 model 模式（学生选课数据库）
REM 使用前请确认 lab1 已建库建表并导入数据

set BACKUP_DIR=%~dp0..\backup
if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"

echo 正在备份 model 数据库到 %BACKUP_DIR%\model_backup.sql ...
mysqldump -u root -p --default-character-set=utf8mb4 --single-transaction --set-gtid-purged=OFF -r "%BACKUP_DIR%\model_backup.sql" model
if %ERRORLEVEL% EQU 0 (
    echo 备份完成。
) else (
    echo 备份失败，请检查 MySQL 服务与账号权限。
    exit /b 1
)
