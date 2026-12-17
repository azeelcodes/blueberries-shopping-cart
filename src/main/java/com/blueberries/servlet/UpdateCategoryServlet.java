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
import com.blueberries.dao.CategoryDAO;
import com.blueberries.model.Category;
import com.blueberries.model.Admin;
import javax.servlet.annotation.WebServlet;

@WebServlet("/UpdateCategoryServlet")
public class UpdateCategoryServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Admin admin = (Admin) session.getAttribute("adminObj");

        if (admin == null) {
            response.sendRedirect("admin_login.jsp?error=Please login first");
            return;
        }

        String categoryId = request.getParameter("categoryId");
        String categoryName = request.getParameter("categoryName");

        try {
            Category category = new Category();
            category.setCategoryId(Integer.parseInt(categoryId));
            category.setCategoryName(categoryName);

            CategoryDAO dao = new CategoryDAO();
            boolean success = dao.updateCategory(category);

            if (success) {
                response.sendRedirect("admin_categories.jsp?success=Category updated successfully");
            } else {
                response.sendRedirect("admin_categories.jsp?error=Failed to update category");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_categories.jsp?error=Invalid input");
        }
    }
}
