<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>个人博客系统 - 首页</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <header>
        <nav class="container">
            <a href="index.jsp" class="logo">我的博客</a>
            <ul class="nav-links">
                <li><a href="index.jsp">首页</a></li>
                <li><a href="login.jsp">登录</a></li>
                <li><a href="register.jsp">注册</a></li>
            </ul>
        </nav>
    </header>

    <main>
        <section class="welcome-section container">
            <h1>欢迎来到我的个人博客</h1>
            <p>这是一个基于JavaWeb技术栈开发的多用户博客系统</p>
            <p>支持用户注册、登录，以及管理员后台管理功能</p>
            
            <div style="margin-top: 3rem;">
                <a href="login.jsp" class="btn">立即登录</a>
                <a href="register.jsp" class="btn" style="margin-left: 1rem;">注册账号</a>
            </div>
        </section>

        <section class="container" style="margin-top: 3rem;">
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 2rem;">
                <div class="welcome-section" style="text-align: left; padding: 2rem;">
                    <h3 style="color: #764ba2; margin-bottom: 1rem;">🎯 技术栈</h3>
                    <ul style="list-style: none; color: #666;">
                        <li>✅ JSP + Servlet</li>
                        <li>✅ MySQL 数据库</li>
                        <li>✅ MVC 架构</li>
                        <li>✅ 响应式设计</li>
                    </ul>
                </div>
                
                <div class="welcome-section" style="text-align: left; padding: 2rem;">
                    <h3 style="color: #764ba2; margin-bottom: 1rem;">🌟 功能特色</h3>
                    <ul style="list-style: none; color: #666;">
                        <li>👤 用户注册登录</li>
                        <li>🔐 双重权限管理</li>
                        <li>📊 用户数据管理</li>
                        <li>🎨 现代化UI设计</li>
                    </ul>
                </div>
                
                <div class="welcome-section" style="text-align: left; padding: 2rem;">
                    <h3 style="color: #764ba2; margin-bottom: 1rem;">🚀 快速开始</h3>
                    <ul style="list-style: none; color: #666;">
                        <li>1️⃣ 注册新账号</li>
                        <li>2️⃣ 登录系统</li>
                        <li>3️⃣ 体验完整功能</li>
                        <li>4️⃣ 管理员查看数据</li>
                    </ul>
                </div>
            </div>
        </section>
    </main>

    <footer>
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h3>关于博客</h3>
                    <p>这是一个基于JavaWeb技术开发的个人博客系统，采用MVC架构设计。</p>
                </div>
                <div class="footer-section">
                    <h3>技术支持</h3>
                    <ul>
                        <li>JSP + Servlet</li>
                        <li>MySQL数据库</li>
                        <li>HTML5 + CSS3</li>
                        <li>JavaScript</li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h3>联系方式</h3>
                    <p>班级：计算机科学与技术3班</p>
                    <p>姓名：张三</p>
                    <p>邮箱：example@blog.com</p>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2024 个人博客系统. 班级：计算机科学与技术3班. 姓名：张三. All rights reserved.</p>
            </div>
        </div>
    </footer>
</body>
</html>