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
import com.blueberries.dao.ProductDAO;
import com.blueberries.dao.CategoryDAO;
import com.blueberries.model.Product;
import com.blueberries.model.Category;
import javax.servlet.annotation.WebServlet;

@WebServlet("/ProductListServlet")
public class ProductListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ProductDAO prodDao = new ProductDAO();
        CategoryDAO catDao = new CategoryDAO();

        String searchQuery = request.getParameter("q");
        if (searchQuery != null) {
            searchQuery = searchQuery.trim();
        }

        List<Product> products = searchQuery == null || searchQuery.isEmpty()
                ? prodDao.getAllProducts()
                : prodDao.searchProducts(searchQuery);

        // Get all categories
        List<Category> categories = catDao.getAllCategories();

        // Set as request attributes
        request.setAttribute("products", products);
        request.setAttribute("categories", categories);
        request.setAttribute("searchQuery", searchQuery == null ? "" : searchQuery);

        // Forward to home.jsp
        RequestDispatcher dispatcher = request.getRequestDispatcher("home.jsp");
        dispatcher.forward(request, response);
    }
}
