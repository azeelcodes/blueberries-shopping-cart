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
import com.blueberries.dao.OrderDAO;
import com.blueberries.dao.OrderItemDAO;
import com.blueberries.model.Cart;
import com.blueberries.model.CartItem;
import com.blueberries.model.Order;
import com.blueberries.model.OrderItem;
import com.blueberries.model.User;

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {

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

        CartDAO cartDao = new CartDAO();
        CartItemDAO cartItemDao = new CartItemDAO();
        OrderDAO orderDao = new OrderDAO();
        OrderItemDAO orderItemDao = new OrderItemDAO();

        Cart cart = cartDao.getCartByUserId(user.getId());
        if (cart == null) {
            response.sendRedirect("ViewCartServlet?error=Your cart is empty");
            return;
        }

        List<CartItem> cartItems = cartItemDao.getCartItems(cart.getCartId());
        if (cartItems == null || cartItems.isEmpty()) {
            response.sendRedirect("ViewCartServlet?error=Your cart is empty");
            return;
        }

        double cartTotal = cartItemDao.getCartTotal(cart.getCartId());
        double shipping = cartTotal >= 499 ? 0 : 50;
        double finalTotal = cartTotal + shipping;

        try {
            // Create order
            Order order = new Order();
            order.setUserId(user.getId());
            order.setTotalAmount(finalTotal);
            order.setShippingAddress(shippingAddress);
            order.setOrderStatus("Pending");
            order.setPaymentStatus("Pending");

            int orderId = orderDao.createOrder(order);

            if (orderId <= 0) {
                response.sendRedirect("CheckoutServlet?error=Failed to create order");
                return;
            }

            // Insert order_items from cart_items
            for (CartItem ci : cartItems) {
                OrderItem oi = new OrderItem();
                oi.setOrderId(orderId);
                oi.setProductId(ci.getProductId());
                oi.setQuantity(ci.getQuantity());
                oi.setPriceEach(ci.getPriceAtTime());
                orderItemDao.addOrderItem(oi);
            }

            // Clear cart items
            cartItemDao.getCartItems(cart.getCartId()); // not used, but kept for clarity
            cartDao.clearCart(cart.getCartId());

            // Optionally delete cart row, but not required
            // cartDao.deleteCart(cart.getCartId());

            // Store orderId in session or request for success page
            response.sendRedirect("OrderSuccessServlet?orderId=" + orderId);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("CheckoutServlet?error=An error occurred while placing order");
        }
    }
}
