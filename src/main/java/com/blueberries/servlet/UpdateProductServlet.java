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
import com.blueberries.model.Product;
import com.blueberries.model.Admin;
import javax.servlet.annotation.WebServlet;

@WebServlet("/UpdateProductServlet")
public class UpdateProductServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Admin admin = (Admin) session.getAttribute("adminObj");

        if (admin == null) {
            response.sendRedirect("admin_login.jsp?error=Please login first");
            return;
        }

        String productId = request.getParameter("productId");
        String productName = request.getParameter("productName");
        String productDesc = request.getParameter("productDesc");
        String productPrice = request.getParameter("productPrice");
        String productImage = request.getParameter("productImage");
        String categoryId = request.getParameter("categoryId");
        String stock = request.getParameter("stock");
        String rating = request.getParameter("rating");

        try {
            Product product = new Product();
            product.setProductId(Integer.parseInt(productId));
            product.setProductName(productName);
            product.setProductDesc(productDesc);
            product.setProductPrice(Double.parseDouble(productPrice));
            product.setProductImage(productImage);
            product.setCategoryId(Integer.parseInt(categoryId));
            product.setStock(Integer.parseInt(stock));
            product.setRating(Double.parseDouble(rating));

            ProductDAO dao = new ProductDAO();
            boolean success = dao.updateProduct(product);

            if (success) {
                response.sendRedirect("admin_products.jsp?success=Product updated successfully");
            } else {
                response.sendRedirect("admin_products.jsp?error=Failed to update product");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_products.jsp?error=Invalid input");
        }
    }
}
