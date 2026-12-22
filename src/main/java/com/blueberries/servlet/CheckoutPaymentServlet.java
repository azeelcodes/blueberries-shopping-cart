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
import javax.servlet.ServletException;
import javax.servlet.http.*;
import com.blueberries.dao.OrderDAO;
import com.blueberries.model.User;
import javax.servlet.annotation.WebServlet;

@WebServlet("/CheckoutPaymentServlet")
public class CheckoutPaymentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userObj");

        if (user == null) {
            response.sendRedirect("login.jsp?error=Please login first");
            return;
        }

        String shippingAddress = request.getParameter("shippingAddress");

        if (shippingAddress == null || shippingAddress.trim().isEmpty()) {
            response.sendRedirect("CheckoutServlet?error=Please enter shipping address");
            return;
        }

        OrderDAO orderDao = new OrderDAO();
        int orderId = orderDao.createOrderFromCart(user.getId(), shippingAddress);
        if (orderId == -2) {
            response.sendRedirect("CheckoutServlet?error=Some items no longer have enough stock. Review your cart.");
        } else if (orderId > 0) {
            response.sendRedirect("PaymentServlet?orderId=" + orderId);
        } else {
            response.sendRedirect("CheckoutServlet?error=Your cart is empty or checkout could not be completed.");
        }
    }
}

