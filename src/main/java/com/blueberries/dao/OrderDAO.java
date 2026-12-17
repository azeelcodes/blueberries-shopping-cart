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

