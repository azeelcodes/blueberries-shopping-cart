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
import com.blueberries.model.CartItem;
import com.blueberries.db.DBConnect;

public class CartItemDAO {
    
    private Connection conn;

    public CartItemDAO() {
        conn = DBConnect.getConnection();
    }

    // ADD ITEM TO CART
    public boolean addItemToCart(int cartId, int productId, int quantity, double priceAtTime) {
        boolean result = false;

        try {
            // Check if product already in cart
            String checkQuery = "SELECT * FROM cart_items WHERE cart_id = ? AND product_id = ?";
            PreparedStatement checkPs = conn.prepareStatement(checkQuery);
            checkPs.setInt(1, cartId);
            checkPs.setInt(2, productId);

            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {
                // Product already in cart, update quantity
                int existingQty = rs.getInt("quantity");
                updateCartItemQuantity(rs.getInt("cart_item_id"), existingQty + quantity);
                result = true;
            } else {
                // Add new item to cart
                String insertQuery = "INSERT INTO cart_items(cart_id, product_id, quantity, price_at_time) VALUES (?, ?, ?, ?)";
                PreparedStatement ps = conn.prepareStatement(insertQuery);
                ps.setInt(1, cartId);
                ps.setInt(2, productId);
                ps.setInt(3, quantity);
                ps.setDouble(4, priceAtTime);

                int i = ps.executeUpdate();
                if (i > 0) {
                    result = true;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    // GET ALL ITEMS IN CART
    public List<CartItem> getCartItems(int cartId) {
        List<CartItem> cartItems = new ArrayList<>();

        try {
            String query = "SELECT ci.*, p.product_name, p.product_image, p.product_price FROM cart_items ci " +
                          "INNER JOIN products p ON ci.product_id = p.product_id " +
                          "WHERE ci.cart_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, cartId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                CartItem item = new CartItem();
                item.setCartItemId(rs.getInt("cart_item_id"));
                item.setCartId(rs.getInt("cart_id"));
                item.setProductId(rs.getInt("product_id"));
                item.setQuantity(rs.getInt("quantity"));
                item.setPriceAtTime(rs.getDouble("product_price"));
                item.setProductName(rs.getString("product_name"));
                item.setProductImage(rs.getString("product_image"));
                item.setProductPrice(rs.getDouble("product_price"));
                
                cartItems.add(item);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return cartItems;
    }

    // UPDATE QUANTITY
    public boolean updateCartItemQuantity(int cartItemId, int newQuantity) {
        boolean result = false;

        try {
            if (newQuantity <= 0) {
                // Delete item if quantity is 0 or less
                return removeCartItem(cartItemId);
            }

            String query = "UPDATE cart_items SET quantity = ? WHERE cart_item_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, newQuantity);
            ps.setInt(2, cartItemId);

            int i = ps.executeUpdate();
            if (i > 0) {
                result = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    public boolean updateCartItemQuantity(int cartItemId, int newQuantity, int userId) {
        if (newQuantity <= 0) {
            return removeCartItem(cartItemId, userId);
        }

        try {
            String query = "UPDATE cart_items ci JOIN cart c ON ci.cart_id = c.cart_id "
                         + "SET ci.quantity = ? WHERE ci.cart_item_id = ? AND c.user_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, newQuantity);
            ps.setInt(2, cartItemId);
            ps.setInt(3, userId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public Integer getProductIdForUserCartItem(int cartItemId, int userId) {
        String sql = "SELECT ci.product_id FROM cart_items ci JOIN cart c ON ci.cart_id = c.cart_id "
                + "WHERE ci.cart_item_id = ? AND c.user_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, cartItemId);
            ps.setInt(2, userId);
            try (ResultSet rs = ps.executeQuery()) { return rs.next() ? rs.getInt(1) : null; }
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    // REMOVE ITEM FROM CART
    public boolean removeCartItem(int cartItemId) {
        boolean result = false;

        try {
            String query = "DELETE FROM cart_items WHERE cart_item_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, cartItemId);

            int i = ps.executeUpdate();
            if (i > 0) {
                result = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    public boolean removeCartItem(int cartItemId, int userId) {
        try {
            String query = "DELETE ci FROM cart_items ci JOIN cart c ON ci.cart_id = c.cart_id "
                         + "WHERE ci.cart_item_id = ? AND c.user_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, cartItemId);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // GET CART TOTAL
    public double getCartTotal(int cartId) {
        double total = 0;

        try {
            String query = "SELECT SUM(p.product_price * ci.quantity) as total FROM cart_items ci "
                         + "JOIN products p ON p.product_id = ci.product_id WHERE ci.cart_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, cartId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                total = rs.getDouble("total");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return total;
    }

    // GET ITEM COUNT IN CART
    public int getCartItemCount(int cartId) {
        int count = 0;

        try {
            String query = "SELECT COUNT(*) as count FROM cart_items WHERE cart_id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, cartId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt("count");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }
}
