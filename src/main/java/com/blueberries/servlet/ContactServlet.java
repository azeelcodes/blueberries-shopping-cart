package com.blueberries.servlet;

import com.blueberries.db.DBConnect;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ContactServlet")
public class ContactServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        String expected = session == null ? null : (String) session.getAttribute("csrfToken");
        String supplied = request.getParameter("csrfToken");
        if (expected == null || supplied == null || !java.security.MessageDigest.isEqual(
                expected.getBytes(java.nio.charset.StandardCharsets.UTF_8), supplied.getBytes(java.nio.charset.StandardCharsets.UTF_8))) {
            response.sendRedirect("contact.jsp?error=1");
            return;
        }
        String name = trim(request.getParameter("name"));
        String email = trim(request.getParameter("email"));
        String phone = trim(request.getParameter("phone"));
        String subject = trim(request.getParameter("subject"));
        String message = trim(request.getParameter("message"));
        if (name.isEmpty() || name.length() > 120 || email.length() > 255
                || !email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$") || phone.length() > 30
                || subject.isEmpty() || subject.length() > 180 || message.isEmpty() || message.length() > 5000) {
            response.sendRedirect("contact.jsp?error=1");
            return;
        }
        String sql = "INSERT INTO contact_messages (name, email, phone, subject, message) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnect.openConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, phone.isEmpty() ? null : phone);
            ps.setString(4, subject);
            ps.setString(5, message);
            ps.executeUpdate();
            response.sendRedirect("contact.jsp?sent=1");
        } catch (Exception e) {
            getServletContext().log("Unable to store contact message", e);
            response.sendRedirect("contact.jsp?error=1");
        }
    }

    private String trim(String value) { return value == null ? "" : value.trim(); }
}
