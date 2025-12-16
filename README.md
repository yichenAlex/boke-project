# 个人博客系统

基于 JSP + Servlet + MySQL 开发的个人博客系统，采用 MVC 架构设计。

## 🚀 技术栈

- **前端**: JSP + HTML5 + CSS3 + JavaScript
- **后端**: Java Servlet
- **数据库**: MySQL 8.0+
- **架构**: MVC (Model-View-Controller)
- **服务器**: Apache Tomcat 9.0+

## 📋 功能特性

### 用户功能
- ✅ 用户注册（表单验证、用户名唯一性检查）
- ✅ 用户登录（双重权限：普通用户/管理员）
- ✅ 会话管理
- ✅ 安全退出

### 管理员功能
- ✅ 查看所有用户信息
- ✅ 用户数据统计
- ✅ 权限管理

### 页面设计
- ✅ 响应式设计（支持移动端）
- ✅ 现代化UI设计
- ✅ 渐变背景和动画效果
- ✅ 表单验证和错误提示

## 🏗️ 项目结构

```
boke-project/
├── src/main/java/com/blog/
│   ├── entity/          # 实体层
│   │   └── User.java
│   ├── dao/            # 数据访问层
│   │   └── UserDAO.java
│   ├── biz/            # 业务逻辑层
│   │   └── UserService.java
│   ├── servlet/        # 控制器层
│   │   └── UserServlet.java
│   └── util/           # 工具类
│       └── DBUtil.java
├── src/main/webapp/
│   ├── WEB-INF/
│   │   └── web.xml    # 部署描述文件
│   ├── css/
│   │   └── style.css  # 样式文件
│   ├── index.jsp       # 首页
│   ├── login.jsp       # 登录页
│   ├── register.jsp    # 注册页
│   ├── welcome.jsp     # 欢迎页
│   ├── userList.jsp    # 用户管理页（管理员）
│   ├── 404.html        # 404错误页
│   └── 500.html        # 500错误页
└── database.sql        # 数据库脚本
```

## 🛠️ 环境要求

### 开发环境
- JDK 8+
- Apache Tomcat 9.0+
- MySQL 8.0+
- IDE (IntelliJ IDEA / Eclipse)

### 数据库配置
1. 创建数据库：`blog_system`
2. 执行 `database.sql` 脚本创建表结构
3. 修改 `DBUtil.java` 中的数据库连接信息：
   ```java
   private static final String URL = "jdbc:mysql://localhost:3306/blog_system?useUnicode=true&characterEncoding=utf8&serverTimezone=GMT";
   private static final String USERNAME = "root";
   private static final String PASSWORD = "你的密码";
   ```

## 📦 部署步骤

1. **准备环境**
   - 安装 JDK 8+
   - 安装 Tomcat 9.0+
   - 安装 MySQL 8.0+

2. **数据库设置**
   ```sql
   mysql -u root -p
   source database.sql;
   ```

3. **项目部署**
   - 将项目打包为 WAR 文件
   - 部署到 Tomcat 的 webapps 目录
   - 启动 Tomcat 服务器

4. **访问应用**
   - 首页：`http://localhost:8080/boke-project/`
   - 默认管理员账号：`admin/admin123`

## 👥 默认账号

| 角色 | 用户名 | 密码 | 邮箱 |
|------|--------|------|------|
| 管理员 | admin | admin123 | admin@blog.com |
| 普通用户 | test | test123 | test@blog.com |

## 🎨 页面预览

### 首页 (index.jsp)
- 系统介绍
- 技术栈展示
- 快速导航

### 用户注册 (register.jsp)
- 表单验证（前端 + 后端）
- 用户名唯一性检查
- 邮箱格式验证

### 用户登录 (login.jsp)
- 双重权限验证
- 会话管理
- 错误提示

### 欢迎页 (welcome.jsp)
- 个人信息展示
- 角色权限显示
- 功能导航

### 用户管理 (userList.jsp)
- 所有用户信息列表
- 用户统计
- 权限标识

## 🔧 配置说明

### web.xml 配置
- 字符编码过滤器
- 欢迎页面设置
- 会话配置
- 错误页面配置

### 数据库连接池
项目使用原生 JDBC 连接，可扩展为连接池（如 Druid、HikariCP）

## 📱 响应式设计

- 支持桌面端、平板、手机端
- 自适应布局
- 触控友好的交互设计

## 🐛 已知问题

1. 密码存储为明文（生产环境应使用 BCrypt 加密）
2. 缺少 CSRF 防护
3. 没有实现输入过滤（SQL注入防护）

## 🔮 后续优化

- [ ] 密码加密存储
- [ ] CSRF 防护
- [ ] SQL 注入防护
- [ ] 连接池优化
- [ ] 日志记录
- [ ] 单元测试
- [ ] 博客文章管理功能
- [ ] 文件上传功能

## 📄 许可证

本项目仅供学习交流使用，不得用于商业用途。

## 👨‍💻 作者信息

- **班级**: 计算机科学与技术3班
- **姓名**: 张三
- **项目**: 个人博客系统
- **技术栈**: JSP + Servlet + MySQL + MVC