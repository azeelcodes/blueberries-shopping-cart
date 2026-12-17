/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.blueberries.dao;

/**
 *
 * @author abdul
 */
import java.sql.*;
import com.blueberries.model.User;
import com.blueberries.db.DBConnect;
import java.util.ArrayList;
import java.util.List;
import org.mindrot.jbcrypt.BCrypt;


public class UserDAO {
    
    private Connection conn;

    public UserDAO() {
        conn = DBConnect.getConnection();
    }

    // REGISTER USER
    public boolean register(User user) {
        boolean result = false;
        try {
            String query = "INSERT INTO users(name, email, password, mobile, address) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getMobile());
            ps.setString(5, user.getAddress());

            int i = ps.executeUpdate();
            if (i > 0) result = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    // LOGIN CHECK
    public User login(String email, String password) {
        User user = null;

        try {
            String query = "SELECT * FROM users WHERE email=?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next() && BCrypt.checkpw(password, rs.getString("password"))) {
                user = new User();
                user.setId(rs.getInt("user_id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setMobile(rs.getString("mobile"));
                user.setAddress(rs.getString("address"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }
        // GET ALL USERS
    public List<User> getAllUsers() {
        List<User> users = new ArrayList<>();

        try {
            String query = "SELECT * FROM users ORDER BY user_id DESC";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(query);

            while (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("user_id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setMobile(rs.getString("mobile"));
                user.setAddress(rs.getString("address"));
                users.add(user);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return users;
    }

}

