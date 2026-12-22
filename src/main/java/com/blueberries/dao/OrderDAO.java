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
import com.blueberries.db.DBConnect;
import com.blueberries.model.Order;

public class OrderDAO {

    private Connection conn;

    public OrderDAO() {
        conn = DBConnect.getConnection();
    }

    // CREATE ORDER, returns generated order_id
    public int createOrder(Order order) {
        int orderId = -1;

        try {
            String sql = "INSERT INTO orders (user_id, total_amount, shipping_address, order_status, payment_status) "
                       + "VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, order.getUserId());
            ps.setDouble(2, order.getTotalAmount());
            ps.setString(3, order.getShippingAddress());
            ps.setString(4, order.getOrderStatus());
            ps.setString(5, order.getPaymentStatus());

            int i = ps.executeUpdate();
            if (i > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    orderId = rs.getInt(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return orderId;
    }

    /** Creates an order from the user's current cart, updates stock and clears the cart atomically.
     * Returns -2 when the cart contains an item with insufficient stock, or -1 on other failures.
     */
    public int createOrderFromCart(int userId, String shippingAddress) {
        final String lockCart = "SELECT cart_id FROM cart WHERE user_id = ? FOR UPDATE";
        final String lockItems = "SELECT ci.product_id, ci.quantity, p.product_price, p.stock "
                + "FROM cart_items ci JOIN products p ON p.product_id = ci.product_id "
                + "WHERE ci.cart_id = ? ORDER BY ci.product_id FOR UPDATE";
        try (Connection tx = DBConnect.openConnection()) {
            tx.setAutoCommit(false);
            try {
                int cartId;
                try (PreparedStatement ps = tx.prepareStatement(lockCart)) {
                    ps.setInt(1, userId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) { tx.rollback(); return -1; }
                        cartId = rs.getInt("cart_id");
                    }
                }

                java.util.List<int[]> items = new java.util.ArrayList<>();
                java.util.List<Double> prices = new java.util.ArrayList<>();
                double subtotal = 0;
                try (PreparedStatement ps = tx.prepareStatement(lockItems)) {
                    ps.setInt(1, cartId);
                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            int productId = rs.getInt("product_id");
                            int quantity = rs.getInt("quantity");
                            double price = rs.getDouble("product_price");
                            if (quantity < 1 || rs.getInt("stock") < quantity) {
                                tx.rollback();
                                return -2;
                            }
                            items.add(new int[]{productId, quantity});
                            prices.add(price);
                            subtotal += price * quantity;
                        }
                    }
                }
                if (items.isEmpty()) { tx.rollback(); return -1; }

                double total = subtotal + (subtotal >= 499 ? 0 : 50);
                int orderId;
                try (PreparedStatement ps = tx.prepareStatement(
                        "INSERT INTO orders (user_id, total_amount, shipping_address, order_status, payment_status) "
                                + "VALUES (?, ?, ?, 'Pending', 'Pending')", Statement.RETURN_GENERATED_KEYS)) {
                    ps.setInt(1, userId);
                    ps.setDouble(2, total);
                    ps.setString(3, shippingAddress.trim());
                    ps.executeUpdate();
                    try (ResultSet keys = ps.getGeneratedKeys()) {
                        if (!keys.next()) throw new SQLException("Order ID was not generated");
                        orderId = keys.getInt(1);
                    }
                }

                try (PreparedStatement itemPs = tx.prepareStatement(
                            "INSERT INTO order_items (order_id, product_id, quantity, price_each) VALUES (?, ?, ?, ?)");
                     PreparedStatement stockPs = tx.prepareStatement(
                            "UPDATE products SET stock = stock - ? WHERE product_id = ? AND stock >= ?")) {
                    for (int i = 0; i < items.size(); i++) {
                        int[] item = items.get(i);
                        itemPs.setInt(1, orderId);
                        itemPs.setInt(2, item[0]);
                        itemPs.setInt(3, item[1]);
                        itemPs.setDouble(4, prices.get(i));
                        itemPs.executeUpdate();
                        stockPs.setInt(1, item[1]);
                        stockPs.setInt(2, item[0]);
                        stockPs.setInt(3, item[1]);
                        if (stockPs.executeUpdate() != 1) throw new SQLException("Stock changed during checkout");
                    }
                }
                try (PreparedStatement ps = tx.prepareStatement("DELETE FROM cart_items WHERE cart_id = ?")) {
                    ps.setInt(1, cartId);
                    ps.executeUpdate();
                }
                tx.commit();
                return orderId;
            } catch (Exception e) {
                tx.rollback();
                throw e;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return -1;
        }
    }

    // GET ORDER BY ID (with basic user info join)
    public Order getOrderById(int orderId) {
        Order order = null;

        try {
            String sql = "SELECT o.*, u.name AS user_name, u.email AS user_email "
                       + "FROM orders o "
                       + "INNER JOIN users u ON o.user_id = u.user_id "
                       + "WHERE o.order_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, orderId);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                order = new Order();
                order.setOrderId(rs.getInt("order_id"));
                order.setUserId(rs.getInt("user_id"));
                order.setOrderDate(rs.getString("order_date"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setShippingAddress(rs.getString("shipping_address"));
                order.setOrderStatus(rs.getString("order_status"));
                order.setPaymentStatus(rs.getString("payment_status"));
                order.setUserName(rs.getString("user_name"));
                order.setUserEmail(rs.getString("user_email"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return order;
    }

    public Order getOrderByIdAndUserId(int orderId, int userId) {
        Order order = null;
        try {
            String sql = "SELECT o.*, u.name AS user_name, u.email AS user_email "
                       + "FROM orders o INNER JOIN users u ON o.user_id = u.user_id "
                       + "WHERE o.order_id = ? AND o.user_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, orderId);
            ps.setInt(2, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                order = new Order();
                order.setOrderId(rs.getInt("order_id"));
                order.setUserId(rs.getInt("user_id"));
                order.setOrderDate(rs.getString("order_date"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setShippingAddress(rs.getString("shipping_address"));
                order.setOrderStatus(rs.getString("order_status"));
                order.setPaymentStatus(rs.getString("payment_status"));
                order.setUserName(rs.getString("user_name"));
                order.setUserEmail(rs.getString("user_email"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return order;
    }

    // GET ORDERS BY USER (for future "My Orders" page)
    public List<Order> getOrdersByUserId(int userId) {
        List<Order> list = new ArrayList<>();

        try {
            String sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_date DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order order = new Order();
                order.setOrderId(rs.getInt("order_id"));
                order.setUserId(rs.getInt("user_id"));
                order.setOrderDate(rs.getString("order_date"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setShippingAddress(rs.getString("shipping_address"));
                order.setOrderStatus(rs.getString("order_status"));
                order.setPaymentStatus(rs.getString("payment_status"));
                list.add(order);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
        // GET ALL ORDERS
    public List<Order> getAllOrders() {
        List<Order> orders = new ArrayList<>();

        try {
            String query = "SELECT o.*, u.name AS user_name, u.email AS user_email "
                         + "FROM orders o "
                         + "INNER JOIN users u ON o.user_id = u.user_id "
                         + "ORDER BY o.order_date DESC";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(query);

            while (rs.next()) {
                Order order = new Order();
                order.setOrderId(rs.getInt("order_id"));
                order.setUserId(rs.getInt("user_id"));
                order.setOrderDate(rs.getString("order_date"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setShippingAddress(rs.getString("shipping_address"));
                order.setOrderStatus(rs.getString("order_status"));
                order.setPaymentStatus(rs.getString("payment_status"));
                order.setUserName(rs.getString("user_name"));
                order.setUserEmail(rs.getString("user_email"));
                orders.add(order);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return orders;
    }
    // UPDATE ORDER PAYMENT STATUS
    public boolean updateOrderPaymentStatus(int orderId, String paymentStatus) {
        boolean result = false;

        try {
            String sql = "UPDATE orders SET payment_status = ? WHERE order_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, paymentStatus);
            ps.setInt(2, orderId);

            int i = ps.executeUpdate();
            if (i > 0) result = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    public boolean markOrderPaid(int orderId, int userId) {
        try {
            String sql = "UPDATE orders SET payment_status = 'Paid' "
                       + "WHERE order_id = ? AND user_id = ? AND payment_status = 'Pending'";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, orderId);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

}

