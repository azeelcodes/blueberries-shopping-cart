package com.blueberries.servlet;

import com.blueberries.dao.OrderDAO;
import com.blueberries.model.User;
import java.io.IOException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/** Legacy direct-order endpoint, backed by the same atomic checkout operation. */
@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        User user = session == null ? null : (User) session.getAttribute("userObj");
        if (user == null) {
            response.sendRedirect("login.jsp?error=Please login first");
            return;
        }
        String address = request.getParameter("shippingAddress");
        if (address == null || address.trim().isEmpty()) {
            response.sendRedirect("CheckoutServlet?error=Please enter shipping address");
            return;
        }
        int orderId = new OrderDAO().createOrderFromCart(user.getId(), address);
        if (orderId == -2) {
            response.sendRedirect("CheckoutServlet?error=Some items no longer have enough stock. Review your cart.");
        } else if (orderId > 0) {
            response.sendRedirect("OrderSuccessServlet?orderId=" + orderId);
        } else {
            response.sendRedirect("CheckoutServlet?error=Your cart is empty or checkout could not be completed.");
        }
    }
}
