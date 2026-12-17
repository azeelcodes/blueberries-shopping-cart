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
import com.blueberries.model.Admin;
import com.blueberries.db.DBConnect;
import org.mindrot.jbcrypt.BCrypt;

public class AdminDAO {
    
    private Connection conn;

    public AdminDAO() {
        conn = DBConnect.getConnection();
    }

    // ADMIN LOGIN
    public Admin adminLogin(String email, String password) {
        Admin admin = null;

        try {
            String query = "SELECT * FROM admin_users WHERE admin_email = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next() && BCrypt.checkpw(password, rs.getString("admin_password"))) {
                admin = new Admin();
                admin.setAdminId(rs.getInt("admin_id"));
                admin.setAdminName(rs.getString("admin_name"));
                admin.setAdminEmail(rs.getString("admin_email"));
                admin.setAdminPassword(rs.getString("admin_password"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return admin;
    }

    // GET ADMIN BY ID
    public Admin getAdminById(int adminId) {
        Admin admin = null;

        try {
            String query = "SELECT * FROM admin_users WHERE admin_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, adminId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                admin = new Admin();
                admin.setAdminId(rs.getInt("admin_id"));
                admin.setAdminName(rs.getString("admin_name"));
                admin.setAdminEmail(rs.getString("admin_email"));
                admin.setAdminPassword(rs.getString("admin_password"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return admin;
    }
}
