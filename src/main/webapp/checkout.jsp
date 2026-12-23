<%-- 
    Document   : checkout
    Created on : 13-Dec-2025, 9:43:54 pm
    Author     : abdul
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.blueberries.model.CartItem" %>
<%@ page import="com.blueberries.model.User" %>

<!DOCTYPE html>
<html>
<head><script>(function(){try{var t=localStorage.getItem("blueberries-theme")==="dark"?"dark":"light";document.documentElement.dataset.theme=t;document.documentElement.setAttribute("data-bs-theme",t)}catch(e){}})();</script>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Checkout | Blueberries</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500&family=Poppins:wght@600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">

    <style>
        .navbar-custom { background-color: #111827; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        .navbar-brand { font-family: 'Poppins', sans-serif; font-size: 24px; font-weight: 700; color: white !important; }
        .nav-link { color: #E5E7EB !important; font-weight: 500; margin-left: 20px; }
        .nav-link:hover { color: #2563EB !important; }

        .page-header { background-color: #F9FAFB; padding: 40px 0; margin-bottom: 40px; border-bottom: 1px solid #E5E7EB; }
        .page-header h1 { font-family: 'Poppins', sans-serif; font-size: 28px; font-weight: 700; color: #111827; margin: 0; }

        .checkout-container { display: grid; grid-template-columns: 2fr 1fr; gap: 40px; margin-bottom: 60px; }

        .checkout-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 12px; padding: 24px; margin-bottom: 20px; }

        .checkout-title { font-family: 'Poppins', sans-serif; font-size: 18px; font-weight: 600; color: #111827; margin-bottom: 15px; }

        .address-textarea { border-radius: 8px; }

        .btn-place-order { width: 100%; background-color: #111827; color: white; border: none; padding: 14px 24px; border-radius: 8px; font-weight: 600; font-size: 15px; margin-top: 20px; }

        .summary-row { display: flex; justify-content: space-between; margin-bottom: 10px; }
        .summary-label { color: #4B5563; }
        .summary-value { color: #111827; font-weight: 600; }
        .summary-row.total .summary-label { font-weight: 700; }
        .summary-row.total .summary-value { font-weight: 700; color: #2563EB; font-size: 18px; }

        footer { background-color: #111827; color: white; text-align: center; padding: 30px; margin-top: 60px; }

        @media (max-width: 768px) {
            .checkout-container { grid-template-columns: 1fr; }
        }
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

    <div class="page-header">
        <div class="container">
            <h1>Checkout</h1>
        </div>
    </div>

    <div class="container">
        <%
            String error = request.getParameter("error");
            if (error != null) {
        %>
            <div class="alert alert-danger"><%= error %></div>
        <%
            }

            List<CartItem> cartItems = (List<CartItem>) request.getAttribute("cartItems");
            Double cartTotal = (Double) request.getAttribute("cartTotal");
            Double shipping = (Double) request.getAttribute("shipping");
            Double finalTotal = (Double) request.getAttribute("finalTotal");
            User user = (User) request.getAttribute("user");

            if (cartTotal == null) cartTotal = 0.0;
            if (shipping == null) shipping = 0.0;
            if (finalTotal == null) finalTotal = cartTotal + shipping;
        %>

        <div class="checkout-container">
            <div>
                <div class="checkout-card">
                    <div class="checkout-title">Shipping Address</div>
                                       <form action="CheckoutPaymentServlet" method="post">
                        <div class="mb-3">
                            <label class="form-label">Full Name</label>
                            <input type="text" class="form-control" value="<%= user != null ? user.getName() : "" %>" disabled>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" class="form-control" value="<%= user != null ? user.getEmail() : "" %>" disabled>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Shipping Address</label>
                            <textarea name="shippingAddress" class="form-control address-textarea" rows="3" required><%= user != null && user.getAddress() != null ? user.getAddress() : "" %></textarea>
                        </div>

                        <button type="submit" class="btn-place-order">Continue to Payment</button>
                    </form>

                </div>
            </div>

            <div>
                <div class="checkout-card">
                    <div class="checkout-title">Order Summary</div>

                    <%
                        if (cartItems != null) {
                            for (CartItem item : cartItems) {
                    %>
                        <div class="d-flex justify-content-between mb-2">
                            <div>
                                <strong><%= item.getProductName() %></strong><br>
                                <small>Qty: <%= item.getQuantity() %></small>
                            </div>
                            <div>
                                ₹<%= String.format("%.2f", item.getItemTotal()) %>
                            </div>
                        </div>
                    <%
                            }
                        }
                    %>

                    <hr>

                    <div class="summary-row">
                        <span class="summary-label">Subtotal</span>
                        <span class="summary-value">₹<%= String.format("%.2f", cartTotal) %></span>
                    </div>
                    <div class="summary-row">
                        <span class="summary-label">Shipping</span>
                        <span class="summary-value">
                            <%
                                if (shipping == 0) {
                                    out.print("FREE");
                                } else {
                                    out.print("₹" + String.format("%.2f", shipping));
                                }
                            %>
                        </span>
                    </div>
                    <div class="summary-row total">
                        <span class="summary-label">Total</span>
                        <span class="summary-value">₹<%= String.format("%.2f", finalTotal) %></span>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <footer>
        <p>&copy; <%= java.time.Year.now() %> Blueberries. All rights reserved.</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="assets/js/theme.js" defer></script></body>
</html>
