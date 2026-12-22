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
import com.blueberries.model.Payment;
import com.blueberries.db.DBConnect;

public class PaymentDAO {

    private Connection conn;

    public PaymentDAO() {
        conn = DBConnect.getConnection();
    }

    // CREATE PAYMENT
    public int createPayment(Payment payment) {
        int paymentId = -1;

        try {
            String sql = "INSERT INTO payments (order_id, payment_method, amount_paid, transaction_id, payment_status) "
                       + "VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, payment.getOrderId());
            ps.setString(2, payment.getPaymentMethod());
            ps.setDouble(3, payment.getAmountPaid());
            ps.setString(4, payment.getTransactionId());
            ps.setString(5, payment.getPaymentStatus());

            int i = ps.executeUpdate();
            if (i > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    paymentId = rs.getInt(1);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return paymentId;
    }

    // GET PAYMENT BY ID
    public Payment getPaymentById(int paymentId) {
        Payment payment = null;

        try {
            String sql = "SELECT * FROM payments WHERE payment_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, paymentId);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                payment = new Payment();
                payment.setPaymentId(rs.getInt("payment_id"));
                payment.setOrderId(rs.getInt("order_id"));
                payment.setPaymentMethod(rs.getString("payment_method"));
                payment.setPaymentDate(rs.getString("payment_date"));
                payment.setAmountPaid(rs.getDouble("amount_paid"));
                payment.setTransactionId(rs.getString("transaction_id"));
                payment.setPaymentStatus(rs.getString("payment_status"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return payment;
    }

    public Payment getPaymentByIdAndUserId(int paymentId, int userId) {
        String sql = "SELECT p.* FROM payments p JOIN orders o ON o.order_id = p.order_id "
                + "WHERE p.payment_id = ? AND o.user_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, paymentId);
            ps.setInt(2, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                Payment payment = new Payment();
                payment.setPaymentId(rs.getInt("payment_id"));
                payment.setOrderId(rs.getInt("order_id"));
                payment.setPaymentMethod(rs.getString("payment_method"));
                payment.setPaymentDate(rs.getString("payment_date"));
                payment.setAmountPaid(rs.getDouble("amount_paid"));
                payment.setTransactionId(rs.getString("transaction_id"));
                payment.setPaymentStatus(rs.getString("payment_status"));
                return payment;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    // GET PAYMENT BY ORDER ID
    public Payment getPaymentByOrderId(int orderId) {
        Payment payment = null;

        try {
            String sql = "SELECT * FROM payments WHERE order_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, orderId);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                payment = new Payment();
                payment.setPaymentId(rs.getInt("payment_id"));
                payment.setOrderId(rs.getInt("order_id"));
                payment.setPaymentMethod(rs.getString("payment_method"));
                payment.setPaymentDate(rs.getString("payment_date"));
                payment.setAmountPaid(rs.getDouble("amount_paid"));
                payment.setTransactionId(rs.getString("transaction_id"));
                payment.setPaymentStatus(rs.getString("payment_status"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return payment;
    }

    // GET ALL PAYMENTS
    public List<Payment> getAllPayments() {
        List<Payment> payments = new ArrayList<>();

        try {
            String sql = "SELECT * FROM payments ORDER BY payment_date DESC";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);

            while (rs.next()) {
                Payment payment = new Payment();
                payment.setPaymentId(rs.getInt("payment_id"));
                payment.setOrderId(rs.getInt("order_id"));
                payment.setPaymentMethod(rs.getString("payment_method"));
                payment.setPaymentDate(rs.getString("payment_date"));
                payment.setAmountPaid(rs.getDouble("amount_paid"));
                payment.setTransactionId(rs.getString("transaction_id"));
                payment.setPaymentStatus(rs.getString("payment_status"));
                payments.add(payment);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return payments;
    }

    // UPDATE PAYMENT STATUS
    public boolean updatePaymentStatus(int paymentId, String paymentStatus) {
        boolean result = false;

        try {
            String sql = "UPDATE payments SET payment_status = ? WHERE payment_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, paymentStatus);
            ps.setInt(2, paymentId);

            int i = ps.executeUpdate();
            if (i > 0) result = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }
}
