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

import com.blueberries.dao.OrderDAO;
import com.blueberries.dao.OrderItemDAO;
import com.blueberries.model.Order;
import com.blueberries.model.OrderItem;
import com.blueberries.model.User;

@WebServlet("/OrderSuccessServlet")
public class OrderSuccessServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userObj");

        if (user == null) {
            response.sendRedirect("login.jsp?error=Please login first");
            return;
        }

        String orderIdStr = request.getParameter("orderId");
        if (orderIdStr == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        try {
            int orderId = Integer.parseInt(orderIdStr);

            OrderDAO orderDao = new OrderDAO();
            OrderItemDAO orderItemDao = new OrderItemDAO();

            Order order = orderDao.getOrderById(orderId);
            List<OrderItem> items = orderItemDao.getItemsByOrderId(orderId);

            if (order == null) {
                response.sendRedirect("index.jsp");
                return;
            }

            request.setAttribute("order", order);
            request.setAttribute("orderItems", items);

            RequestDispatcher rd = request.getRequestDispatcher("order_success.jsp");
            rd.forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("index.jsp");
        }
    }
}
