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
import com.blueberries.model.Product;
import com.blueberries.model.Category;
import com.blueberries.db.DBConnect;

public class ProductDAO {
    
    private Connection conn;

    public ProductDAO() {
        conn = DBConnect.getConnection();
    }

    // GET ALL PRODUCTS WITH CATEGORY NAME
    public List<Product> getAllProducts() {
        List<Product> products = new ArrayList<>();

        try {
            String query = "SELECT p.*, c.category_name FROM products p " +
                          "INNER JOIN categories c ON p.category_id = c.category_id " +
                          "ORDER BY c.category_name, p.product_name";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(query);

            while (rs.next()) {
                Product prod = new Product();
                prod.setProductId(rs.getInt("product_id"));
                prod.setProductName(rs.getString("product_name"));
                prod.setProductDesc(rs.getString("product_desc"));
                prod.setProductPrice(rs.getDouble("product_price"));
                prod.setProductImage(rs.getString("product_image"));
                prod.setCategoryId(rs.getInt("category_id"));
                prod.setStock(rs.getInt("stock"));
                prod.setRating(rs.getDouble("rating"));
                prod.setCategoryName(rs.getString("category_name"));
                products.add(prod);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return products;
    }

    public List<Product> searchProducts(String searchTerm) {
        List<Product> products = new ArrayList<>();

        try {
            String query = "SELECT p.*, c.category_name FROM products p "
                         + "INNER JOIN categories c ON p.category_id = c.category_id "
                         + "WHERE p.product_name LIKE ? OR c.category_name LIKE ? "
                         + "ORDER BY c.category_name, p.product_name";
            PreparedStatement ps = conn.prepareStatement(query);
            String pattern = "%" + searchTerm + "%";
            ps.setString(1, pattern);
            ps.setString(2, pattern);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Product prod = new Product();
                prod.setProductId(rs.getInt("product_id"));
                prod.setProductName(rs.getString("product_name"));
                prod.setProductDesc(rs.getString("product_desc"));
                prod.setProductPrice(rs.getDouble("product_price"));
                prod.setProductImage(rs.getString("product_image"));
                prod.setCategoryId(rs.getInt("category_id"));
                prod.setStock(rs.getInt("stock"));
                prod.setRating(rs.getDouble("rating"));
                prod.setCategoryName(rs.getString("category_name"));
                products.add(prod);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return products;
    }

    /** Catalog query with optional category/search and a whitelisted sort order. */
    public List<Product> getCatalog(String searchTerm, Integer categoryId, String sort) {
        List<Product> products = new ArrayList<>();
        String orderBy;
        switch (sort == null ? "name" : sort) {
            case "price_asc": orderBy = "p.product_price ASC, p.product_name ASC"; break;
            case "price_desc": orderBy = "p.product_price DESC, p.product_name ASC"; break;
            case "rating": orderBy = "p.rating DESC, p.product_name ASC"; break;
            default: orderBy = "c.category_name ASC, p.product_name ASC";
        }
        StringBuilder sql = new StringBuilder("SELECT p.*, c.category_name FROM products p JOIN categories c "
                + "ON p.category_id = c.category_id WHERE 1=1");
        if (searchTerm != null && !searchTerm.isEmpty()) sql.append(" AND (p.product_name LIKE ? OR c.category_name LIKE ?)");
        if (categoryId != null) sql.append(" AND p.category_id = ?");
        sql.append(" ORDER BY ").append(orderBy);
        try (PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int index = 1;
            if (searchTerm != null && !searchTerm.isEmpty()) {
                String pattern = "%" + searchTerm + "%";
                ps.setString(index++, pattern);
                ps.setString(index++, pattern);
            }
            if (categoryId != null) ps.setInt(index, categoryId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Product product = new Product();
                    product.setProductId(rs.getInt("product_id"));
                    product.setProductName(rs.getString("product_name"));
                    product.setProductDesc(rs.getString("product_desc"));
                    product.setProductPrice(rs.getDouble("product_price"));
                    product.setProductImage(rs.getString("product_image"));
                    product.setCategoryId(rs.getInt("category_id"));
                    product.setStock(rs.getInt("stock"));
                    product.setRating(rs.getDouble("rating"));
                    product.setCategoryName(rs.getString("category_name"));
                    products.add(product);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return products;
    }

    // GET PRODUCT BY ID
    public Product getProductById(int productId) {
        Product prod = null;

        try {
            String query = "SELECT p.*, c.category_name FROM products p " +
                          "INNER JOIN categories c ON p.category_id = c.category_id " +
                          "WHERE p.product_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, productId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                prod = new Product();
                prod.setProductId(rs.getInt("product_id"));
                prod.setProductName(rs.getString("product_name"));
                prod.setProductDesc(rs.getString("product_desc"));
                prod.setProductPrice(rs.getDouble("product_price"));
                prod.setProductImage(rs.getString("product_image"));
                prod.setCategoryId(rs.getInt("category_id"));
                prod.setStock(rs.getInt("stock"));
                prod.setRating(rs.getDouble("rating"));
                prod.setCategoryName(rs.getString("category_name"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return prod;
    }

    // GET PRODUCTS BY CATEGORY ID
    public List<Product> getProductsByCategory(int categoryId) {
        List<Product> products = new ArrayList<>();

        try {
            String query = "SELECT p.*, c.category_name FROM products p " +
                          "INNER JOIN categories c ON p.category_id = c.category_id " +
                          "WHERE p.category_id = ? " +
                          "ORDER BY p.product_name";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, categoryId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Product prod = new Product();
                prod.setProductId(rs.getInt("product_id"));
                prod.setProductName(rs.getString("product_name"));
                prod.setProductDesc(rs.getString("product_desc"));
                prod.setProductPrice(rs.getDouble("product_price"));
                prod.setProductImage(rs.getString("product_image"));
                prod.setCategoryId(rs.getInt("category_id"));
                prod.setStock(rs.getInt("stock"));
                prod.setRating(rs.getDouble("rating"));
                prod.setCategoryName(rs.getString("category_name"));
                products.add(prod);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return products;
    }
    
        // ADD PRODUCT
    public boolean addProduct(Product product) {
        boolean result = false;

        try {
            String query = "INSERT INTO products (product_name, product_desc, product_price, product_image, category_id, stock, rating) "
                         + "VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, product.getProductName());
            ps.setString(2, product.getProductDesc());
            ps.setDouble(3, product.getProductPrice());
            ps.setString(4, product.getProductImage());
            ps.setInt(5, product.getCategoryId());
            ps.setInt(6, product.getStock());
            ps.setDouble(7, product.getRating());

            int i = ps.executeUpdate();
            if (i > 0) result = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    // UPDATE PRODUCT
    public boolean updateProduct(Product product) {
        boolean result = false;

        try {
            String query = "UPDATE products SET product_name = ?, product_desc = ?, product_price = ?, "
                         + "product_image = ?, category_id = ?, stock = ?, rating = ? WHERE product_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, product.getProductName());
            ps.setString(2, product.getProductDesc());
            ps.setDouble(3, product.getProductPrice());
            ps.setString(4, product.getProductImage());
            ps.setInt(5, product.getCategoryId());
            ps.setInt(6, product.getStock());
            ps.setDouble(7, product.getRating());
            ps.setInt(8, product.getProductId());

            int i = ps.executeUpdate();
            if (i > 0) result = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    // DELETE PRODUCT
    public boolean deleteProduct(int productId) {
        boolean result = false;

        try {
            String query = "DELETE FROM products WHERE product_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, productId);

            int i = ps.executeUpdate();
            if (i > 0) result = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

}
