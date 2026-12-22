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
import com.blueberries.dao.CartItemDAO;
import com.blueberries.dao.ProductDAO;
import com.blueberries.model.Product;
import javax.servlet.annotation.WebServlet;

@WebServlet("/UpdateCartServlet")
public class UpdateCartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        com.blueberries.model.User user = session == null ? null
                : (com.blueberries.model.User) session.getAttribute("userObj");
        if (user == null) {
            response.sendRedirect("login.jsp?error=Please login first");
            return;
        }

        try {
            String cartItemIdStr = request.getParameter("cartItemId");
            String quantityStr = request.getParameter("quantity");

            if (cartItemIdStr == null || quantityStr == null) {
                response.sendRedirect("ViewCartServlet?error=Invalid input");
                return;
            }

            int cartItemId = Integer.parseInt(cartItemIdStr);
            int quantity = Integer.parseInt(quantityStr);

            if (quantity < 0) {
                response.sendRedirect("ViewCartServlet?error=Invalid quantity");
                return;
            }

            if (quantity > 0) {
                CartItemDAO cartItemDao = new CartItemDAO();
                Integer productId = cartItemDao.getProductIdForUserCartItem(cartItemId, user.getId());
                Product product = productId == null ? null : new ProductDAO().getProductById(productId);
                if (product == null || quantity > product.getStock()) {
                    response.sendRedirect("ViewCartServlet?error=Requested quantity exceeds available stock");
                    return;
                }
            }

            CartItemDAO cartItemDao = new CartItemDAO();
            boolean success = cartItemDao.updateCartItemQuantity(cartItemId, quantity, user.getId());

            if (success) {
                response.sendRedirect("ViewCartServlet?success=1");
            } else {
                response.sendRedirect("ViewCartServlet?error=Failed to update cart");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("ViewCartServlet?error=Invalid input");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ViewCartServlet?error=An error occurred");
        }
    }
}
