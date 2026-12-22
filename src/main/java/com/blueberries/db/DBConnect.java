/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.blueberries.db;

/**
 *
 * @author abdul
 */

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnect {
    private static Connection conn = null;

    public static synchronized Connection getConnection() {
        try {
            if (conn == null || conn.isClosed() || !conn.isValid(2)) {
                Class.forName("com.mysql.cj.jdbc.Driver");
                String url = System.getenv().getOrDefault("DB_URL", "jdbc:mysql://localhost:3306/blueberries_store");
                String username = System.getenv().getOrDefault("DB_USER", "root");
                String password = System.getenv().getOrDefault("DB_PASSWORD", "");
                conn = DriverManager.getConnection(
                    url,
                    username,
                    password
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return conn;
    }

    /** Opens an independent connection for operations that require a transaction. */
    public static Connection openConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url = System.getenv().getOrDefault("DB_URL", "jdbc:mysql://localhost:3306/blueberries_store");
            String username = System.getenv().getOrDefault("DB_USER", "root");
            String password = System.getenv().getOrDefault("DB_PASSWORD", "");
            return DriverManager.getConnection(url, username, password);
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC driver is unavailable", e);
        }
    }
}

