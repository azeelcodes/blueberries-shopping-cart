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
import com.blueberries.model.Cart;
import com.blueberries.db.DBConnect;

public class CartDAO {
    
    private Connection conn;

    public CartDAO() {
        conn = DBConnect.getConnection();
    }

    // CREATE CART FOR USER
    public int createCart(int userId) {
        int cartId = -1;

        try {
            String query = "INSERT INTO cart(user_id) VALUES (?)";
            PreparedStatement ps = conn.prepareStatement(query, Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, userId);

            int i = ps.executeUpdate();
            if (i > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    cartId = rs.getInt(1);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return cartId;
    }

    // GET CART BY USER ID
    public Cart getCartByUserId(int userId) {
        Cart cart = null;

        try {
            String query = "SELECT * FROM cart WHERE user_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                cart = new Cart();
                cart.setCartId(rs.getInt("cart_id"));
                cart.setUserId(rs.getInt("user_id"));
                cart.setCreatedAt(rs.getString("created_at"));
                cart.setUpdatedAt(rs.getString("updated_at"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return cart;
    }

    // CLEAR CART (delete all items)
    public boolean clearCart(int cartId) {
        boolean result = false;

        try {
            String query = "DELETE FROM cart_items WHERE cart_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, cartId);

            int i = ps.executeUpdate();
            if (i >= 0) {
                result = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    // DELETE CART
    public boolean deleteCart(int cartId) {
        boolean result = false;

        try {
            String query = "DELETE FROM cart WHERE cart_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, cartId);

            int i = ps.executeUpdate();
            if (i > 0) {
                result = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }
}
