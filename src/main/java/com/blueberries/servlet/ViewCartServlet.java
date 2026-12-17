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
import java.util.List;
import javax.servlet.*;
import javax.servlet.http.*;
import com.blueberries.dao.CartDAO;
import com.blueberries.dao.CartItemDAO;
import com.blueberries.model.Cart;
import com.blueberries.model.CartItem;
import com.blueberries.model.User;
import javax.servlet.annotation.WebServlet;

@WebServlet("/ViewCartServlet")
public class ViewCartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get user from session
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userObj");

        // Check if user is logged in
        if (user == null) {
            response.sendRedirect("login.jsp?error=Please login first");
            return;
        }

        try {
            // Get cart for user
            CartDAO cartDao = new CartDAO();
            Cart cart = cartDao.getCartByUserId(user.getId());

            List<CartItem> cartItems = null;
            double cartTotal = 0;
            int itemCount = 0;

            if (cart != null) {
                CartItemDAO cartItemDao = new CartItemDAO();
                cartItems = cartItemDao.getCartItems(cart.getCartId());
                cartTotal = cartItemDao.getCartTotal(cart.getCartId());
                itemCount = cartItems.size();
            }

            // Set attributes for JSP
            request.setAttribute("cartItems", cartItems);
            request.setAttribute("cartTotal", cartTotal);
            request.setAttribute("itemCount", itemCount);
            request.setAttribute("cart", cart);

            // Forward to cart.jsp
            RequestDispatcher dispatcher = request.getRequestDispatcher("cart.jsp");
            dispatcher.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("home.jsp?error=An error occurred");
        }
    }
}
