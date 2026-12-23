<%-- 
    Document   : order_success
    Created on : 13-Dec-2025, 9:46:30 pm
    Author     : abdul
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.blueberries.model.Order" %>
<%@ page import="com.blueberries.model.OrderItem" %>
<%@ page import="com.blueberries.model.User" %>

<!DOCTYPE html>
<html>
<head><script>(function(){try{var t=localStorage.getItem("blueberries-theme")==="dark"?"dark":"light";document.documentElement.dataset.theme=t;document.documentElement.setAttribute("data-bs-theme",t)}catch(e){}})();</script>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Order Successful | Blueberries</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500&family=Poppins:wght@600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">

    <style>
        .navbar-custom { background-color: #111827; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        .navbar-brand { font-family: 'Poppins', sans-serif; font-size: 24px; font-weight: 700; color: white !important; }
        .nav-link { color: #E5E7EB !important; font-weight: 500; margin-left: 20px; }
        .nav-link:hover { color: #2563EB !important; }

        .success-container { max-width: 800px; margin: 60px auto; background: #FFFFFF; border-radius: 12px; border: 1px solid #E5E7EB; padding: 32px; text-align: center; }

        .success-icon { font-size: 48px; color: #16A34A; margin-bottom: 20px; }
        .success-title { font-family: 'Poppins', sans-serif; font-size: 24px; font-weight: 700; color: #111827; margin-bottom: 10px; }
        .success-text { color: #4B5563; margin-bottom: 20px; }

        .order-info { text-align: left; margin-top: 20px; }
        .order-info h5 { font-weight: 600; margin-bottom: 10px; }

        .order-items-table th, .order-items-table td { font-size: 14px; vertical-align: middle; }

        footer { background-color: #111827; color: white; text-align: center; padding: 30px; margin-top: 60px; }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-custom">
        <div class="container-fluid px-4">
            <a class="navbar-brand" href="index.jsp">Blueberries</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="ProductListServlet">Shop</a></li>
                    <li class="nav-item"><a class="nav-link" href="ViewCartServlet">Cart</a></li>
                    <li class="nav-item"><a class="nav-link" href="about.jsp">About</a></li>
                    <li class="nav-item"><a class="nav-link" href="contact.jsp">Contact</a></li>
                </ul>
                <div class="ms-3">
                    <%
                        User userObj = (User) session.getAttribute("userObj");
                        if (userObj != null) {
                    %>
                        <span style="color:#E5E7EB;">Hi, <%= userObj.getName() %></span>
                        <a href="LogoutServlet" class="btn btn-sm btn-outline-light ms-2">Logout</a>
                    <%
                        } else {
                    %>
                        <a href="login.jsp" class="btn btn-sm btn-light">Login</a>
                    <%
                        }
                    %>
                </div>
            </div>
        </div>
    </nav>

    <%
        Order order = (Order) request.getAttribute("order");
        List<OrderItem> orderItems = (List<OrderItem>) request.getAttribute("orderItems");
    %>

    <div class="container">
        <div class="success-container">
            <div class="success-icon">
                <i class="fas fa-check-circle"></i>
            </div>
            <div class="success-title">Thank you for your order!</div>
            <div class="success-text">
                Your order has been placed successfully. A confirmation has been generated for your reference.
            </div>

            <div class="order-info">
                <h5>Order Details</h5>
                <p>
                    <strong>Order ID:</strong> #<%= order.getOrderId() %><br>
                    <strong>Date:</strong> <%= order.getOrderDate() %><br>
                    <strong>Total Amount:</strong> ₹<%= String.format("%.2f", order.getTotalAmount()) %><br>
                    <strong>Shipping Address:</strong> <%= order.getShippingAddress() %>
                </p>

                <h5>Items</h5>
                <table class="table table-bordered order-items-table">
                    <thead>
                        <tr>
                            <th>Product</th>
                            <th>Qty</th>
                            <th>Price (each)</th>
                            <th>Total</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (orderItems != null) {
                                for (OrderItem item : orderItems) {
                        %>
                            <tr>
                                <td><%= item.getProductName() %></td>
                                <td><%= item.getQuantity() %></td>
                                <td>₹<%= String.format("%.2f", item.getPriceEach()) %></td>
                                <td>₹<%= String.format("%.2f", item.getPriceEach() * item.getQuantity()) %></td>
                            </tr>
                        <%
                                }
                            }
                        %>
                    </tbody>
                </table>

                <a href="ProductListServlet" class="btn btn-primary-custom mt-3">Continue Shopping</a>
            </div>
        </div>
    </div>

    <footer>
        <p>&copy; <%= java.time.Year.now() %> Blueberries. All rights reserved.</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>
<script src="assets/js/theme.js" defer></script></body>
</html>
