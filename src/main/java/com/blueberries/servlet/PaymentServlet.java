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
import com.blueberries.dao.PaymentDAO;
import com.blueberries.dao.OrderDAO;
import com.blueberries.model.Payment;
import com.blueberries.model.Order;
import com.blueberries.model.User;
import javax.servlet.annotation.WebServlet;
import java.util.UUID;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    HttpSession session = request.getSession(false);
    User user = session == null ? null : (User) session.getAttribute("userObj");
    if (user == null) {
        response.sendRedirect("login.jsp?error=Please login first");
        return;
    }

    String orderId = request.getParameter("orderId");

    if (orderId == null) {
        response.sendRedirect("home.jsp?error=Order not found");
        return;
    }

    try {
        int orderIdInt = Integer.parseInt(orderId);

        OrderDAO orderDao = new OrderDAO();
        Order order = orderDao.getOrderByIdAndUserId(orderIdInt, user.getId());

        if (order == null || !"Pending".equalsIgnoreCase(order.getPaymentStatus())) {
            response.sendRedirect("home.jsp?error=Order not found");
            return;
        }

        request.setAttribute("order", order);
        request.getRequestDispatcher("payment.jsp").forward(request, response);

    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("home.jsp?error=Invalid order");
    }
}

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userObj");

        if (user == null) {
            response.sendRedirect("login.jsp?error=Please login first");
            return;
        }

        String orderId = request.getParameter("orderId");
        String paymentMethod = request.getParameter("paymentMethod");
        if (paymentMethod != null && !java.util.Arrays.asList(
                "COD", "Debit Card", "Credit Card", "UPI", "Net Banking").contains(paymentMethod)) {
            paymentMethod = null;
        }

        if (orderId == null || paymentMethod == null) {
            response.sendRedirect("checkout.jsp?error=Invalid payment data");
            return;
        }

        try {
            int orderIdInt = Integer.parseInt(orderId);

            // Get order details
            OrderDAO orderDao = new OrderDAO();
            Order order = orderDao.getOrderByIdAndUserId(orderIdInt, user.getId());

            if (order == null || !"Pending".equalsIgnoreCase(order.getPaymentStatus())) {
                response.sendRedirect("checkout.jsp?error=Order not found");
                return;
            }

            // Create payment record
            PaymentDAO paymentDao = new PaymentDAO();
            Payment payment = new Payment();
            payment.setOrderId(orderIdInt);
            payment.setPaymentMethod(paymentMethod);
            payment.setAmountPaid(order.getTotalAmount());
            payment.setTransactionId("TXN-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());
            boolean cashOnDelivery = "COD".equals(paymentMethod);
            payment.setPaymentStatus(cashOnDelivery ? "Pending" : "Paid");

            int paymentId = paymentDao.createPayment(payment);

            if (paymentId > 0) {
                if (!cashOnDelivery && !orderDao.markOrderPaid(orderIdInt, user.getId())) {
                    paymentDao.updatePaymentStatus(paymentId, "Failed");
                    response.sendRedirect("checkout.jsp?error=Payment processing failed");
                    return;
                }

                com.blueberries.dao.CartDAO cartDao = new com.blueberries.dao.CartDAO();
                com.blueberries.model.Cart cart = cartDao.getCartByUserId(user.getId());
                if (cart != null) {
                    cartDao.clearCart(cart.getCartId());
                }
                
                // Redirect to payment success
                response.sendRedirect("payment_success.jsp?paymentId=" + paymentId + "&orderId=" + orderIdInt);
            } else {
                response.sendRedirect("checkout.jsp?error=Payment processing failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("checkout.jsp?error=An error occurred");
        }
    }
}
