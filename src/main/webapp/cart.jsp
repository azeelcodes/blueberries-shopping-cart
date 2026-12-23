<%-- 
    Document   : cart
    Created on : 13-Dec-2025, 6:29:02 pm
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
    <title>Shopping Cart | Blueberries</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500&family=Poppins:wght@600;700&display=swap" rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <!-- Custom CSS -->
    <link rel="stylesheet" href="assets/css/style.css">

    <style>
        /* Navigation Bar */
        .navbar-custom {
            background-color: #111827;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        .navbar-brand {
            font-family: 'Poppins', sans-serif;
            font-size: 24px;
            font-weight: 700;
            color: white !important;
        }

        .nav-link {
            color: #E5E7EB !important;
            font-weight: 500;
            margin-left: 20px;
            transition: color 0.3s ease;
        }

        .nav-link:hover {
            color: #2563EB !important;
        }

        /* Page Header */
        .page-header {
            background-color: #F9FAFB;
            padding: clamp(24px, 5vw, 40px) 0;
            margin-bottom: clamp(24px, 4vw, 40px);
            border-bottom: 1px solid #E5E7EB;
        }

        .page-header h1 {
            font-family: 'Poppins', sans-serif;
            font-size: clamp(24px, 4vw, 32px);
            font-weight: 700;
            color: #111827;
            margin: 0;
        }

        /* Main Container */
        .cart-container {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: clamp(20px, 4vw, 40px);
            margin-bottom: 48px;
        }

        /* Cart Items Section */
        .cart-items-section h2 {
            font-family: 'Poppins', sans-serif;
            font-size: 20px;
            font-weight: 600;
            color: #111827;
            margin-bottom: 20px;
        }

        /* Cart Item Card */
        .cart-item {
            display: flex;
            gap: 16px;
            padding: clamp(14px, 2vw, 20px);
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            margin-bottom: 15px;
            background: #FFFFFF;
            transition: box-shadow 0.2s ease;
        }

        .cart-item:hover {
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
        }

        .item-image {
            width: 112px;
            height: 112px;
            flex: 0 0 auto;
            object-fit: cover;
            border-radius: 8px;
            background-color: #F9FAFB;
        }

        .item-details {
            flex: 1;
            min-width: 0;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .item-name {
            font-family: 'Poppins', sans-serif;
            font-size: 15px;
            font-weight: 600;
            color: #111827;
            margin-bottom: 8px;
        }

        .item-price {
            font-size: 14px;
            color: #2563EB;
            font-weight: 700;
            margin-bottom: 12px;
        }

        .item-actions {
            display: flex;
            gap: 12px;
            align-items: center;
        }

        .qty-control {
            display: flex;
            align-items: center;
            border: 1px solid #E5E7EB;
            border-radius: 6px;
            padding: 0;
        }

        .qty-btn {
            background: none;
            border: none;
            padding: 8px 12px;
            min-width: 40px;
            min-height: 40px;
            cursor: pointer;
            color: #111827;
            font-size: 14px;
            transition: background-color 0.3s ease;
        }

        .qty-btn:hover {
            background-color: #F9FAFB;
        }

        .qty-display {
            padding: 8px 12px;
            font-weight: 600;
            min-width: 40px;
            text-align: center;
            border-left: 1px solid #E5E7EB;
            border-right: 1px solid #E5E7EB;
        }

        .btn-remove {
            background: none;
            border: none;
            color: #DC2626;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .btn-remove:hover {
            color: #991B1B;
        }

        .item-total {
            font-weight: 700;
            color: #111827;
            min-width: 80px;
            text-align: right;
        }

        /* Empty Cart Message */
        .empty-cart {
            text-align: center;
            padding: clamp(36px, 8vw, 60px) 20px;
            background: #F9FAFB;
            border-radius: 12px;
            border: 1px dashed #E5E7EB;
        }

        .empty-cart i {
            font-size: 48px;
            color: #4B5563;
            margin-bottom: 20px;
        }

        .empty-cart h3 {
            color: #111827;
            margin-bottom: 10px;
        }

        .empty-cart p {
            color: #4B5563;
            margin-bottom: 20px;
        }

        .btn-continue-shopping {
            background-color: #2563EB;
            color: white;
            border: none;
            padding: 12px 24px;
            min-height: 46px;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
        }

        .btn-continue-shopping:hover {
            background-color: #1D4ED8;
        }

        /* Cart Summary */
        .cart-summary {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            padding: clamp(18px, 3vw, 24px);
            position: sticky;
            top: 20px;
            height: fit-content;
        }

        .cart-summary h3 {
            font-family: 'Poppins', sans-serif;
            font-size: 18px;
            font-weight: 600;
            color: #111827;
            margin-bottom: 20px;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
            padding-bottom: 15px;
            border-bottom: 1px solid #E5E7EB;
        }

        .summary-row.total {
            border-bottom: none;
            padding-top: 15px;
            margin-top: 15px;
            padding-bottom: 0;
        }

        .summary-label {
            color: #4B5563;
            font-weight: 500;
        }

        .summary-value {
            color: #111827;
            font-weight: 600;
        }

        .summary-row.total .summary-label {
            font-size: 16px;
            font-weight: 700;
            color: #111827;
        }

        .summary-row.total .summary-value {
            font-size: 20px;
            font-weight: 700;
            color: #2563EB;
        }

        .btn-checkout {
            width: 100%;
            background-color: #111827;
            color: white;
            border: none;
            padding: 14px 24px;
            min-height: 48px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 15px;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 20px;
        }

        .btn-checkout:hover {
            background-color: #1F2933;
        }

        /* Alert Messages */
        .alert {
            border-radius: 8px;
            border: none;
            margin-bottom: 20px;
        }

        .alert-danger {
            background-color: #FEE2E2;
            color: #991B1B;
        }

        .alert-success {
            background-color: #DCFCE7;
            color: #166534;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .cart-container {
                grid-template-columns: 1fr;
                gap: 24px;
                margin-bottom: 36px;
            }

            .nav-link {
                margin-left: 0;
                padding: 10px 0;
            }

            .navbar .ms-3 {
                margin-left: 0 !important;
                padding: 8px 0;
            }

            .cart-item {
                align-items: flex-start;
            }

            .item-image {
                width: 96px;
                height: 110px;
            }

            .item-actions {
                flex-wrap: wrap;
            }

            .cart-summary {
                position: static;
            }

            .page-header h1 {
                font-size: 26px;
            }
        }

        @media (max-width: 480px) {
            .cart-item {
                gap: 12px;
                padding: 12px;
            }

            .item-image {
                width: 76px;
                height: 92px;
            }

            .item-actions {
                gap: 8px;
            }

            .item-total {
                width: 100%;
                text-align: left;
            }

            .cart-summary {
                padding: 18px;
            }

            .btn-checkout,
            .btn-continue-shopping {
                width: 100%;
                text-align: center;
            }
        }

        /* Footer */
        footer {
            background-color: #111827;
            color: white;
            text-align: center;
            padding: 30px;
            margin-top: 60px;
        }
    </style>
</head>
<body>

    <!-- ✅ NAVIGATION BAR -->
    <nav class="navbar navbar-expand-lg navbar-custom">
        <div class="container-fluid px-4">
            <a class="navbar-brand" href="index.jsp">Blueberries</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="ProductListServlet">Shop</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="ViewCartServlet">Cart</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="about.jsp">About</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="contact.jsp">Contact</a>
                    </li>
                </ul>
                <div class="ms-3">
                    <%
                        User userObj = (User) session.getAttribute("userObj");
                        if (userObj != null) {
                    %>
                        <span style="color: #E5E7EB;">Hi, <%= userObj.getName() %></span>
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

    <!-- ✅ PAGE HEADER -->
    <div class="page-header">
        <div class="container">
            <h1>Shopping Cart</h1>
        </div>
    </div>

    <!-- ✅ MAIN CONTENT -->
    <div class="container">
        <!-- Error/Success Messages -->
        <%
            String error = request.getParameter("error");
            String success = request.getParameter("success");
            if (error != null) {
        %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <%= error %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <%
            }
            if (success != null) {
        %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                Cart updated successfully!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <%
            }
        %>

        <%
            List<CartItem> cartItems = (List<CartItem>) request.getAttribute("cartItems");
            Double cartTotal = (Double) request.getAttribute("cartTotal");
            Integer itemCount = (Integer) request.getAttribute("itemCount");

            if (cartTotal == null) {
                cartTotal = 0.0;
            }

            if (cartItems != null && !cartItems.isEmpty()) {
        %>
            <!-- Cart Not Empty -->
            <div class="cart-container">
                
                <!-- Cart Items -->
                <div class="cart-items-section">
                    <h2><i class="fas fa-shopping-bag"></i> Your Cart (<%= itemCount %> items)</h2>

                    <%
                        for (CartItem item : cartItems) {
                    %>
                        <div class="cart-item">
                            <img src="<%= item.getProductImage() %>" alt="<%= item.getProductName() %>" class="item-image">
                            
                            <div class="item-details">
                                <div class="item-name"><%= item.getProductName() %></div>
                                <div class="item-price">₹<%= String.format("%.2f", item.getPriceAtTime()) %></div>
                                
                                <div class="item-actions">
                                    <!-- Quantity Control -->
                                    <div class="qty-control">
                                        <button class="qty-btn" onclick="updateQuantity(<%= item.getCartItemId() %>, <%= item.getQuantity() - 1 %>)">−</button>
                                        <div class="qty-display"><%= item.getQuantity() %></div>
                                        <button class="qty-btn" onclick="updateQuantity(<%= item.getCartItemId() %>, <%= item.getQuantity() + 1 %>)">+</button>
                                    </div>

                                    <!-- Remove Button -->
                                    <button class="btn-remove" onclick="removeItem(<%= item.getCartItemId() %>)">
                                        <i class="fas fa-trash"></i> Remove
                                    </button>

                                    <!-- Item Total -->
                                    <div class="item-total">
                                        ₹<%= String.format("%.2f", item.getItemTotal()) %>
                                    </div>
                                </div>
                            </div>
                        </div>
                    <%
                        }
                    %>

                    <a href="ProductListServlet" class="btn-continue-shopping" style="margin-top: 20px;">
                        <i class="fas fa-arrow-left"></i> Continue Shopping
                    </a>
                </div>

                <!-- Cart Summary -->
                <div class="cart-summary">
                    <h3>Order Summary</h3>

                    <div class="summary-row">
                        <span class="summary-label">Subtotal</span>
                        <span class="summary-value">₹<%= String.format("%.2f", cartTotal) %></span>
                    </div>

                    <div class="summary-row">
                        <span class="summary-label">Shipping</span>
                        <span class="summary-value">
                            <%= cartTotal >= 499 ? "<span style='color: #16A34A;'>FREE</span>" : "₹50" %>
                        </span>
                    </div>

                    <%
                        double shippingCost = cartTotal >= 499 ? 0 : 50;
                        double finalTotal = cartTotal + shippingCost;
                    %>

                    <div class="summary-row total">
                        <span class="summary-label">Total Amount</span>
                        <span class="summary-value">₹<%= String.format("%.2f", finalTotal) %></span>
                    </div>

                    <button class="btn-checkout" onclick="proceedToCheckout()">
                        <i class="fas fa-lock"></i> Proceed to Checkout
                    </button>

                    <p style="text-align: center; color: #4B5563; font-size: 12px; margin-top: 15px;">
                        <i class="fas fa-shield-alt"></i> Secure checkout powered by Blueberries
                    </p>
                </div>
            </div>

        <%
            } else {
        %>
            <!-- Cart Empty -->
            <div class="empty-cart">
                <i class="fas fa-shopping-cart"></i>
                <h3>Your cart is empty</h3>
                <p>Start shopping to add items to your cart</p>
                <a href="ProductListServlet" class="btn-continue-shopping">Continue Shopping</a>
            </div>
        <%
            }
        %>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; <%= java.time.Year.now() %> Blueberries. All rights reserved.</p>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        function updateQuantity(cartItemId, newQuantity) {
            if (newQuantity <= 0) {
                if (confirm('Remove this item from cart?')) {
                    removeItem(cartItemId);
                }
                return;
            }

            const form = document.createElement('form');
            form.method = 'POST';
            form.action = 'UpdateCartServlet';

            const cartItemIdInput = document.createElement('input');
            cartItemIdInput.type = 'hidden';
            cartItemIdInput.name = 'cartItemId';
            cartItemIdInput.value = cartItemId;

            const quantityInput = document.createElement('input');
            quantityInput.type = 'hidden';
            quantityInput.name = 'quantity';
            quantityInput.value = newQuantity;

            form.appendChild(cartItemIdInput);
            form.appendChild(quantityInput);
            document.body.appendChild(form);
            form.submit();
        }

        function removeItem(cartItemId) {
            if (confirm('Remove this item from cart?')) {
                window.location.href = 'RemoveFromCartServlet?cartItemId=' + cartItemId;
            }
        }

        function proceedToCheckout() {
            window.location.href = 'CheckoutServlet';
        }

        
        function addToCart(productId) {
            const quantity = document.getElementById('quantity').value;
            window.location.href = 'AddToCartServlet?productId=' + productId + '&quantity=' + quantity;
        }

    </script>

<script src="assets/js/theme.js" defer></script></body>
</html>
