<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.blog.entity.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>欢迎页面 - 个人博客系统</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <header>
        <nav class="container">
            <a href="index.jsp" class="logo">我的博客</a>
            <ul class="nav-links">
                <li><a href="index.jsp">首页</a></li>
                <li><a href="welcome.jsp">欢迎页</a></li>
                <li><a href="user/logout">退出</a></li>
            </ul>
        </nav>
    </header>

    <main class="container">
        <div class="welcome-section">
            <h1>🎉 欢迎回来，<%= user.getUsername() %>！</h1>
            <p>成功登录个人博客系统</p>
        </div>

        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 2rem; margin-top: 2rem;">
            <div class="welcome-section" style="text-align: left; padding: 2rem;">
                <h3 style="color: #764ba2; margin-bottom: 1rem;">👤 个人信息</h3>
                <div style="color: #666; line-height: 2;">
                    <p><strong>用户名：</strong><%= user.getUsername() %></p>
                    <p><strong>邮箱：</strong><%= user.getEmail() %></p>
                    <p><strong>角色：</strong>
                        <% if ("admin".equals(user.getRole())) { %>
                            <span class="role-badge role-admin">管理员</span>
                        <% } else { %>
                            <span class="role-badge role-user">普通用户</span>
                        <% } %>
                    </p>
                    <p><strong>注册时间：</strong><%= user.getCreateTime() %></p>
                </div>
            </div>
            
            <div class="welcome-section" style="text-align: left; padding: 2rem;">
                <h3 style="color: #764ba2; margin-bottom: 1rem;">🌟 系统功能</h3>
                <ul style="list-style: none; color: #666; line-height: 2;">
                    <li>✅ 用户注册登录</li>
                    <li>✅ 个人信息管理</li>
                    <li>✅ 权限分级管理</li>
                    <% if ("admin".equals(user.getRole())) { %>
                    <li>✅ <a href="user/list" style="color: #764ba2; text-decoration: none;">用户管理后台</a></li>
                    <% } %>
                </ul>
            </div>
            
            <div class="welcome-section" style="text-align: left; padding: 2rem;">
                <h3 style="color: #764ba2; margin-bottom: 1rem;">🚀 快捷操作</h3>
                <div style="display: flex; flex-direction: column; gap: 0.5rem;">
                    <a href="index.jsp" class="btn" style="display: block; text-align: center;">返回首页</a>
                    <% if ("admin".equals(user.getRole())) { %>
                    <a href="user/list" class="btn" style="display: block; text-align: center; margin-top: 0.5rem;">用户管理</a>
                    <% } %>
                    <a href="user/logout" class="btn" style="display: block; text-align: center; margin-top: 0.5rem; background: #e74c3c;">安全退出</a>
                </div>
            </div>
        </div>

        <% if ("admin".equals(user.getRole())) { %>
        <div class="welcome-section" style="margin-top: 2rem;">
            <h3 style="color: #764ba2; margin-bottom: 1rem;">🔧 管理员功能</h3>
            <p>您拥有管理员权限，可以查看和管理系统中的所有用户。</p>
            <div style="margin-top: 1rem;">
                <a href="user/list" class="btn">进入用户管理后台</a>
            </div>
        </div>
        <% } else { %>
        <div class="welcome-section" style="margin-top: 2rem;">
            <h3 style="color: #764ba2; margin-bottom: 1rem;">💡 温馨提示</h3>
            <p>您现在是普通用户身份，可以享受基本的博客功能。如需更多权限，请联系系统管理员。</p>
        </div>
        <% } %>

        <div class="welcome-section" style="margin-top: 2rem;">
            <h3 style="color: #764ba2; margin-bottom: 1rem;">📊 系统统计</h3>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem; text-align: center;">
                <div style="background: #f8f9fa; padding: 1rem; border-radius: 10px;">
                    <h4 style="color: #764ba2;">在线用户</h4>
                    <p style="font-size: 2rem; font-weight: bold; color: #667eea;">1</p>
                </div>
                <div style="background: #f8f9fa; padding: 1rem; border-radius: 10px;">
                    <h4 style="color: #764ba2;">当前角色</h4>
                    <p style="font-size: 1.5rem; font-weight: bold; color: #764ba2;">
                        <%="admin".equals(user.getRole()) ? "管理员" : "普通用户"%>
                    </p>
                </div>
                <div style="background: #f8f9fa; padding: 1rem; border-radius: 10px;">
                    <h4 style="color: #764ba2;">系统状态</h4>
                    <p style="font-size: 1.5rem; font-weight: bold; color: #27ae60;">正常运行</p>
                </div>
            </div>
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