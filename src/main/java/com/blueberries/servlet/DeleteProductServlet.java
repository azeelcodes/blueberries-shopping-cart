/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.blueberries.servlet;

/**
 *
 * @author abdul
 */

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import com.blueberries.dao.ProductDAO;
import com.blueberries.model.Admin;
import javax.servlet.annotation.WebServlet;

@WebServlet("/DeleteProductServlet")
public class DeleteProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Admin admin = (Admin) session.getAttribute("adminObj");

        if (admin == null) {
            response.sendRedirect("admin_login.jsp?error=Please login first");
            return;
        }

        String productId = request.getParameter("productId");

        try {
            ProductDAO dao = new ProductDAO();
            boolean success = dao.deleteProduct(Integer.parseInt(productId));

            if (success) {
                response.sendRedirect("admin_products.jsp?success=Product deleted successfully");
            } else {
                response.sendRedirect("admin_products.jsp?error=Failed to delete product");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_products.jsp?error=Invalid input");
        }
    }
}
