@echo off
chcp 65001 >nul
REM 实验4：将备份恢复到 model_recover 数据库

set BACKUP_DIR=%~dp0..\backup
set BACKUP_FILE=%BACKUP_DIR%\model_backup.sql

if not exist "%BACKUP_FILE%" (
    echo 未找到备份文件 %BACKUP_FILE%，请先运行 backup.bat
    exit /b 1
)

echo 创建空数据库 model_recover ...
mysql -u root -p --default-character-set=utf8mb4 -e "DROP DATABASE IF EXISTS model_recover; CREATE DATABASE model_recover DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"

echo 正在从备份文件恢复 ...
mysql -u root -p --default-character-set=utf8mb4 model_recover < "%BACKUP_FILE%"
if %ERRORLEVEL% EQU 0 (
    echo 恢复完成，可使用 verify.sql 核对数据。
) else (
    echo 恢复失败，请检查备份文件是否完整。
    exit /b 1
)
