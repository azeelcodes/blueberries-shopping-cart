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
import com.blueberries.dao.CartDAO;
import com.blueberries.dao.CartItemDAO;
import com.blueberries.dao.ProductDAO;
import com.blueberries.model.Cart;
import com.blueberries.model.Product;
import com.blueberries.model.CartItem;
import java.util.List;
import com.blueberries.model.User;
import javax.servlet.annotation.WebServlet;

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {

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
            // Get product ID and quantity from request
            String productIdStr = request.getParameter("productId");
            String quantityStr = request.getParameter("quantity");

            if (productIdStr == null || quantityStr == null) {
                response.sendRedirect("home.jsp?error=Invalid product");
                return;
            }

            int productId = Integer.parseInt(productIdStr);
            int quantity = Integer.parseInt(quantityStr);

            // Get product details
            ProductDAO prodDao = new ProductDAO();
            Product product = prodDao.getProductById(productId);

            if (product == null) {
                response.sendRedirect("home.jsp?error=Product not found");
                return;
            }

            // Check if quantity is valid
            if (quantity <= 0 || quantity > product.getStock()) {
                response.sendRedirect("product-details.jsp?id=" + productId + "&error=Invalid quantity");
                return;
            }

            // Get or create cart for user
            CartDAO cartDao = new CartDAO();
            Cart cart = cartDao.getCartByUserId(user.getId());

            if (cart == null) {
                int cartId = cartDao.createCart(user.getId());
                cart = new Cart();
                cart.setCartId(cartId);
                cart.setUserId(user.getId());
            }

            CartItemDAO cartItemDao = new CartItemDAO();
            List<CartItem> existingItems = cartItemDao.getCartItems(cart.getCartId());
            int alreadyInCart = existingItems.stream()
                    .filter(item -> item.getProductId() == productId)
                    .mapToInt(CartItem::getQuantity).sum();
            if (alreadyInCart + quantity > product.getStock()) {
                response.sendRedirect("product-details.jsp?id=" + productId + "&error=Requested quantity exceeds available stock");
                return;
            }

            // Add item to cart
            boolean success = cartItemDao.addItemToCart(
                    cart.getCartId(),
                    productId,
                    quantity,
                    product.getProductPrice()
            );

            if (success) {
                response.sendRedirect("ViewCartServlet?success=1");
            } else {
                response.sendRedirect("product-details.jsp?id=" + productId + "&error=Failed to add to cart");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("home.jsp?error=Invalid input");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("home.jsp?error=An error occurred");
        }
    }
}
