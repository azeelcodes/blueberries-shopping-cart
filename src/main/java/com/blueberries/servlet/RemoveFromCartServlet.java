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
import javax.servlet.annotation.WebServlet;

@WebServlet("/RemoveFromCartServlet")
public class RemoveFromCartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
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

            if (cartItemIdStr == null) {
                response.sendRedirect("ViewCartServlet?error=Invalid item");
                return;
            }

            int cartItemId = Integer.parseInt(cartItemIdStr);

            CartItemDAO cartItemDao = new CartItemDAO();
            boolean success = cartItemDao.removeCartItem(cartItemId, user.getId());

            if (success) {
                response.sendRedirect("ViewCartServlet?success=Item removed");
            } else {
                response.sendRedirect("ViewCartServlet?error=Failed to remove item");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("ViewCartServlet?error=Invalid input");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ViewCartServlet?error=An error occurred");
        }
    }
}
