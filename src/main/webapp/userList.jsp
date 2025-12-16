<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.blog.entity.User" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    List<User> users = (List<User>) request.getAttribute("users");
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户管理 - 个人博客系统</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <header>
        <nav class="container">
            <a href="index.jsp" class="logo">我的博客</a>
            <ul class="nav-links">
                <li><a href="index.jsp">首页</a></li>
                <li><a href="welcome.jsp">欢迎页</a></li>
                <li><a href="user/list">用户管理</a></li>
                <li><a href="user/logout">退出</a></li>
            </ul>
        </nav>
    </header>

    <main class="container">
        <div class="welcome-section">
            <h1>👥 用户管理后台</h1>
            <p>系统所有用户信息一览</p>
        </div>

        <div class="user-table">
            <h2 style="color: #764ba2; margin-bottom: 2rem;">用户列表</h2>
            
            <% if (users == null || users.isEmpty()) { %>
                <p style="text-align: center; color: #666;">暂无用户数据</p>
            <% } else { %>
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>用户名</th>
                            <th>邮箱</th>
                            <th>角色</th>
                            <th>注册时间</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (User u : users) { %>
                        <tr>
                            <td><%= u.getId() %></td>
                            <td><%= u.getUsername() %></td>
                            <td><%= u.getEmail() %></td>
                            <td>
                                <% if ("admin".equals(u.getRole())) { %>
                                    <span class="role-badge role-admin">管理员</span>
                                <% } else { %>
                                    <span class="role-badge role-user">普通用户</span>
                                <% } %>
                            </td>
                            <td><%= u.getCreateTime() %></td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } %>
        </div>

        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 2rem; margin-top: 2rem;">
            <div class="welcome-section" style="text-align: left; padding: 2rem;">
                <h3 style="color: #764ba2; margin-bottom: 1rem;">📊 统计信息</h3>
                <div style="color: #666; line-height: 2;">
                    <p><strong>用户总数：</strong><%= users != null ? users.size() : 0 %></p>
                    <p><strong>管理员数量：</strong>
                        <% 
                        long adminCount = users != null ? users.stream().filter(u -> "admin".equals(u.getRole())).count() : 0;
                        out.print(adminCount);
                        %>
                    </p>
                    <p><strong>普通用户数量：</strong>
                        <%
                        long userCount = users != null ? users.stream().filter(u -> "user".equals(u.getRole())).count() : 0;
                        out.print(userCount);
                        %>
                    </p>
                </div>
            </div>
            
            <div class="welcome-section" style="text-align: left; padding: 2rem;">
                <h3 style="color: #764ba2; margin-bottom: 1rem;">🔧 管理功能</h3>
                <p>作为管理员，您可以：</p>
                <ul style="list-style: none; color: #666; line-height: 2;">
                    <li>✅ 查看所有用户信息</li>
                    <li>✅ 统计用户数据</li>
                    <li>✅ 管理系统权限</li>
                    <li>✅ 监控用户活动</li>
                </ul>
            </div>
        </div>

        <div style="text-align: center; margin-top: 2rem;">
            <a href="welcome.jsp" class="btn">返回欢迎页</a>
            <a href="index.jsp" class="btn" style="margin-left: 1rem;">返回首页</a>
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