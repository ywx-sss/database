-- create_db.sql
-- 实验1：创建 SCHOOL 数据库及 model 模式

-- 使用 utf8mb4 字符集，支持中文存储
CREATE DATABASE IF NOT EXISTS SCHOOL
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_general_ci;

USE SCHOOL;

-- 在 SCHOOL 库下创建 model 逻辑模式（独立 schema 空间）
CREATE SCHEMA IF NOT EXISTS model
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_general_ci;

USE model;
