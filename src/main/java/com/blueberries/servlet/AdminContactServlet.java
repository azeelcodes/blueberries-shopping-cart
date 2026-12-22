package com.blueberries.servlet;

import com.blueberries.db.DBConnect;
import com.blueberries.model.Admin;
import com.blueberries.model.ContactMessage;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AdminContactServlet")
public class AdminContactServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Admin admin = request.getSession(false) == null ? null
                : (Admin) request.getSession(false).getAttribute("adminObj");
        if (admin == null) { response.sendRedirect("admin_login.jsp?error=Please login first"); return; }
        List<ContactMessage> messages = new ArrayList<>();
        String sql = "SELECT message_id, name, email, phone, subject, message, created_at FROM contact_messages ORDER BY created_at DESC";
        try (Connection conn = DBConnect.openConnection(); PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ContactMessage item = new ContactMessage();
                item.setId(rs.getInt("message_id")); item.setName(rs.getString("name"));
                item.setEmail(rs.getString("email")); item.setPhone(rs.getString("phone"));
                item.setSubject(rs.getString("subject")); item.setMessage(rs.getString("message"));
                item.setCreatedAt(rs.getString("created_at")); messages.add(item);
            }
        } catch (Exception e) {
            throw new ServletException("Could not load contact messages", e);
        }
        request.setAttribute("contactMessages", messages);
        request.getRequestDispatcher("admin_contact.jsp").forward(request, response);
    }
}
