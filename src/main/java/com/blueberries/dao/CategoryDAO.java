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
import java.util.ArrayList;
import java.util.List;
import com.blueberries.model.Category;
import com.blueberries.db.DBConnect;

public class CategoryDAO {
    
    private Connection conn;

    public CategoryDAO() {
        conn = DBConnect.getConnection();
    }

    // GET ALL CATEGORIES
    public List<Category> getAllCategories() {
        List<Category> categories = new ArrayList<>();

        try {
            String query = "SELECT * FROM categories";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(query);

            while (rs.next()) {
                Category cat = new Category();
                cat.setCategoryId(rs.getInt("category_id"));
                cat.setCategoryName(rs.getString("category_name"));
                categories.add(cat);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return categories;
    }

    // GET CATEGORY BY ID
    public Category getCategoryById(int categoryId) {
        Category cat = null;

        try {
            String query = "SELECT * FROM categories WHERE category_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, categoryId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                cat = new Category();
                cat.setCategoryId(rs.getInt("category_id"));
                cat.setCategoryName(rs.getString("category_name"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return cat;
    }
    
        // ADD CATEGORY
    public boolean addCategory(Category category) {
        boolean result = false;

        try {
            String query = "INSERT INTO categories (category_name) VALUES (?)";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, category.getCategoryName());

            int i = ps.executeUpdate();
            if (i > 0) result = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    // UPDATE CATEGORY
    public boolean updateCategory(Category category) {
        boolean result = false;

        try {
            String query = "UPDATE categories SET category_name = ? WHERE category_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, category.getCategoryName());
            ps.setInt(2, category.getCategoryId());

            int i = ps.executeUpdate();
            if (i > 0) result = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    // DELETE CATEGORY
    public boolean deleteCategory(int categoryId) {
        boolean result = false;

        try {
            String query = "DELETE FROM categories WHERE category_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, categoryId);

            int i = ps.executeUpdate();
            if (i > 0) result = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

}

