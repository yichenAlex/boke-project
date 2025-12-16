-- 创建数据库
CREATE DATABASE IF NOT EXISTS blog_system DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE blog_system;

-- 创建用户表
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(255) NOT NULL COMMENT '密码',
    email VARCHAR(100) NOT NULL UNIQUE COMMENT '邮箱',
    role ENUM('admin', 'user') DEFAULT 'user' COMMENT '用户角色',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    INDEX idx_username (username),
    INDEX idx_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 插入默认管理员账号
INSERT INTO users (username, password, email, role) 
VALUES ('admin', 'admin123', 'admin@blog.com', 'admin')
ON DUPLICATE KEY UPDATE username = username;

-- 插入测试用户
INSERT INTO users (username, password, email, role) 
VALUES ('test', 'test123', 'test@blog.com', 'user')
ON DUPLICATE KEY UPDATE username = username;

-- 查看用户表结构
DESCRIBE users;