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
import javax.servlet.annotation.WebServlet;

@WebServlet("/ProductDetailsServlet")
public class ProductDetailsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get product ID from URL parameter
        String productIdStr = request.getParameter("id");

        if (productIdStr != null && !productIdStr.isEmpty()) {
            try {
                int productId = Integer.parseInt(productIdStr);
                ProductDAO prodDao = new ProductDAO();
                Product product = prodDao.getProductById(productId);

                if (product != null) {
                    request.setAttribute("product", product);
                    RequestDispatcher dispatcher = request.getRequestDispatcher("product-details.jsp");
                    dispatcher.forward(request, response);
                } else {
                    response.sendRedirect("home.jsp?error=Product not found");
                }
            } catch (NumberFormatException e) {
                response.sendRedirect("home.jsp?error=Invalid product ID");
            }
        } else {
            response.sendRedirect("home.jsp?error=No product selected");
        }
    }
}
