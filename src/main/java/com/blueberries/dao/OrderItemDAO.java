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
import com.blueberries.model.OrderItem;

public class OrderItemDAO {

    private Connection conn;

    public OrderItemDAO() {
        conn = DBConnect.getConnection();
    }

    // ADD ONE ORDER ITEM
    public boolean addOrderItem(OrderItem item) {
        boolean result = false;

        try {
            String sql = "INSERT INTO order_items (order_id, product_id, quantity, price_each) "
                       + "VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, item.getOrderId());
            ps.setInt(2, item.getProductId());
            ps.setInt(3, item.getQuantity());
            ps.setDouble(4, item.getPriceEach());

            int i = ps.executeUpdate();
            if (i > 0) {
                result = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    // GET ITEMS FOR ORDER (for order_success page)
    public List<OrderItem> getItemsByOrderId(int orderId) {
        List<OrderItem> list = new ArrayList<>();

        try {
            String sql = "SELECT oi.*, p.product_name, p.product_image "
                       + "FROM order_items oi "
                       + "INNER JOIN products p ON oi.product_id = p.product_id "
                       + "WHERE oi.order_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, orderId);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                OrderItem item = new OrderItem();
                item.setOrderItemId(rs.getInt("order_item_id"));
                item.setOrderId(rs.getInt("order_id"));
                item.setProductId(rs.getInt("product_id"));
                item.setQuantity(rs.getInt("quantity"));
                item.setPriceEach(rs.getDouble("price_each"));
                item.setProductName(rs.getString("product_name"));
                item.setProductImage(rs.getString("product_image"));
                list.add(item);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
