<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户注册 - 个人博客系统</title>
    <link rel="stylesheet" href="css/style.css">
    <script>
        function validateForm() {
            var username = document.getElementById('username').value;
            var password = document.getElementById('password').value;
            var confirmPassword = document.getElementById('confirmPassword').value;
            var email = document.getElementById('email').value;
            
            if (username.length < 3) {
                alert('用户名至少需要3个字符');
                return false;
            }
            
            if (password.length < 6) {
                alert('密码至少需要6个字符');
                return false;
            }
            
            if (password !== confirmPassword) {
                alert('两次输入的密码不一致');
                return false;
            }
            
            var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailPattern.test(email)) {
                alert('请输入有效的邮箱地址');
                return false;
            }
            
            return true;
        }
    </script>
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
            <h2>用户注册</h2>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <form action="user/register" method="post" class="auth-form" onsubmit="return validateForm()">
                <div class="form-group">
                    <label for="username">用户名：</label>
                    <input type="text" id="username" name="username" required 
                           placeholder="请输入用户名（至少3个字符）" minlength="3" maxlength="20">
                </div>
                
                <div class="form-group">
                    <label for="email">邮箱：</label>
                    <input type="email" id="email" name="email" required 
                           placeholder="请输入邮箱地址">
                </div>
                
                <div class="form-group">
                    <label for="password">密码：</label>
                    <input type="password" id="password" name="password" required 
                           placeholder="请输入密码（至少6个字符）" minlength="6" maxlength="20">
                </div>
                
                <div class="form-group">
                    <label for="confirmPassword">确认密码：</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" required 
                           placeholder="请再次输入密码">
                </div>
                
                <div style="text-align: center;">
                    <button type="submit" class="btn">注册</button>
                </div>
                
                <div style="text-align: center; margin-top: 1rem;">
                    <p>已有账号？<a href="login.jsp">立即登录</a></p>
                </div>
            </form>
        </div>
        
        <div class="welcome-section">
            <h3 style="color: #764ba2; margin-bottom: 1rem;">📋 注册说明</h3>
            <p>欢迎使用我们的博客系统！注册账号后您可以：</p>
            <ul style="text-align: left; max-width: 600px; margin: 1rem auto; color: #666;">
                <li>✓ 使用完整的博客系统功能</li>
                <li>✓ 享受个性化的用户体验</li>
                <li>✓ 与其他用户交流互动</li>
                <li>✓ 获得系统更新通知</li>
            </ul>
            
            <h4 style="color: #764ba2; margin: 2rem 0 1rem 0;">🔐 注册要求</h4>
            <ul style="text-align: left; max-width: 600px; margin: 0 auto; color: #666;">
                <li>• 用户名：3-20个字符</li>
                <li>• 密码：6-20个字符</li>
                <li>• 邮箱：有效的邮箱地址</li>
                <li>• 所有字段都是必填项</li>
            </ul>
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