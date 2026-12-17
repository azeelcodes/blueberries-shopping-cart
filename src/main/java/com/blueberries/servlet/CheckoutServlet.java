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
import javax.servlet.annotation.WebServlet;

import com.blueberries.dao.CartDAO;
import com.blueberries.dao.CartItemDAO;
import com.blueberries.model.Cart;
import com.blueberries.model.CartItem;
import com.blueberries.model.User;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userObj");

        if (user == null) {
            response.sendRedirect("login.jsp?error=Please login first");
            return;
        }

        CartDAO cartDao = new CartDAO();
        CartItemDAO cartItemDao = new CartItemDAO();

        Cart cart = cartDao.getCartByUserId(user.getId());

        if (cart == null) {
            response.sendRedirect("ViewCartServlet?error=Your cart is empty");
            return;
        }

        List<CartItem> cartItems = cartItemDao.getCartItems(cart.getCartId());
        double cartTotal = cartItemDao.getCartTotal(cart.getCartId());
        double shipping = cartTotal >= 499 ? 0 : 50;
        double finalTotal = cartTotal + shipping;

        request.setAttribute("cart", cart);
        request.setAttribute("cartItems", cartItems);
        request.setAttribute("cartTotal", cartTotal);
        request.setAttribute("shipping", shipping);
        request.setAttribute("finalTotal", finalTotal);
        request.setAttribute("user", user);

        RequestDispatcher rd = request.getRequestDispatcher("checkout.jsp");
        rd.forward(request, response);
    }
}
