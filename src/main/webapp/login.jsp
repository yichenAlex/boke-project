<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户登录 - 个人博客系统</title>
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

    <main class="container">
        <div class="auth-container">
            <h2>用户登录</h2>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <% if (request.getAttribute("success") != null) { %>
                <div class="success">
                    <%= request.getAttribute("success") %>
                </div>
            <% } %>
            
            <form action="user/login" method="post" class="auth-form">
                <div class="form-group">
                    <label for="username">用户名：</label>
                    <input type="text" id="username" name="username" required 
                           placeholder="请输入用户名" autocomplete="username">
                </div>
                
                <div class="form-group">
                    <label for="password">密码：</label>
                    <input type="password" id="password" name="password" required 
                           placeholder="请输入密码" autocomplete="current-password">
                </div>
                
                <div style="text-align: center;">
                    <button type="submit" class="btn">登录</button>
                </div>
                
                <div style="text-align: center; margin-top: 1rem;">
                    <p>还没有账号？<a href="register.jsp">立即注册</a></p>
                </div>
            </form>
        </div>
        
        <div class="welcome-section">
            <h3 style="color: #764ba2; margin-bottom: 1rem;">📝 系统说明</h3>
            <p>本系统支持普通用户和管理员两种权限：</p>
            <ul style="text-align: left; max-width: 600px; margin: 1rem auto; color: #666;">
                <li><strong>普通用户：</strong>可以注册账号、登录系统、查看个人信息</li>
                <li><strong>管理员：</strong>除了普通用户功能外，还可以查看所有用户信息</li>
            </ul>
            <p style="margin-top: 1rem;">如果您是新用户，请先<a href="register.jsp">注册账号</a>。</p>
        </div>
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