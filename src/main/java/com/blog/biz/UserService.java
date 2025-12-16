package com.blog.biz;

import com.blog.dao.UserDAO;
import com.blog.entity.User;
import java.util.List;

public class UserService {
    private UserDAO userDAO;
    
    public UserService() {
        this.userDAO = new UserDAO();
    }
    
    public String register(User user) {
        if (user.getUsername() == null || user.getUsername().trim().isEmpty()) {
            return "用户名不能为空";
        }
        
        if (user.getPassword() == null || user.getPassword().trim().isEmpty()) {
            return "密码不能为空";
        }
        
        if (user.getEmail() == null || user.getEmail().trim().isEmpty()) {
            return "邮箱不能为空";
        }
        
        User existingUser = userDAO.findByUsername(user.getUsername());
        if (existingUser != null) {
            return "用户名已存在";
        }
        
        if (user.getRole() == null || user.getRole().trim().isEmpty()) {
            user.setRole("user");
        }
        
        int result = userDAO.register(user);
        if (result > 0) {
            return "注册成功";
        } else {
            return "注册失败";
        }
    }
    
    public User login(String username, String password) {
        if (username == null || username.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            return null;
        }
        
        return userDAO.login(username, password);
    }
    
    public List<User> getAllUsers() {
        return userDAO.getAllUsers();
    }
    
    public boolean isUsernameExist(String username) {
        return userDAO.findByUsername(username) != null;
    }
}