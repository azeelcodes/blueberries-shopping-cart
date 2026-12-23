<%-- 
    Document   : payment
    Created on : 14-Dec-2025, 1:13:00 am
    Author     : abdul
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.blueberries.model.Order" %>
<%@ page import="com.blueberries.model.User" %>
<%@ page import="com.blueberries.dao.OrderDAO" %>

<!DOCTYPE html>
<html>
<head><script>(function(){try{var t=localStorage.getItem("blueberries-theme")==="dark"?"dark":"light";document.documentElement.dataset.theme=t;document.documentElement.setAttribute("data-bs-theme",t)}catch(e){}})();</script>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Payment | Blueberries</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500&family=Poppins:wght@600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/style.css">

    <style>
        .navbar-custom { background-color: #111827; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        .navbar-brand { font-family: 'Poppins', sans-serif; font-size: 24px; font-weight: 700; color: white !important; }
        .nav-link { color: #E5E7EB !important; font-weight: 500; margin-left: 20px; }
        .nav-link:hover { color: #2563EB !important; }

        .page-header { background-color: #F9FAFB; padding: 40px 0; margin-bottom: 40px; border-bottom: 1px solid #E5E7EB; }
        .page-header h1 { font-family: 'Poppins', sans-serif; font-size: 28px; font-weight: 700; color: #111827; margin: 0; }

        .payment-container { display: grid; grid-template-columns: 2fr 1fr; gap: 40px; margin-bottom: 60px; }

        .payment-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 12px; padding: 24px; margin-bottom: 20px; }

        .payment-title { font-family: 'Poppins', sans-serif; font-size: 18px; font-weight: 600; color: #111827; margin-bottom: 20px; }

        .payment-method {
            display: flex;
            align-items: center;
            padding: 15px;
            border: 2px solid #E5E7EB;
            border-radius: 8px;
            margin-bottom: 15px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .payment-method:hover {
            border-color: #2563EB;
            background-color: #F9FAFB;
        }

        .payment-method input[type="radio"] {
            margin-right: 12px;
            cursor: pointer;
        }

        .payment-method label {
            flex: 1;
            cursor: pointer;
            margin: 0;
        }

        .payment-method .icon {
            font-size: 24px;
            margin-right: 10px;
        }

        .btn-pay {
            background-color: #111827;
            color: white;
            border: none;
            padding: 14px 24px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 15px;
            width: 100%;
            margin-top: 20px;
            cursor: pointer;
        }

        .btn-pay:hover {
            background-color: #1F2933;
        }

        .summary-row { display: flex; justify-content: space-between; margin-bottom: 10px; }
        .summary-label { color: #4B5563; }
        .summary-value { color: #111827; font-weight: 600; }
        .summary-row.total .summary-label { font-weight: 700; }
        .summary-row.total .summary-value { font-weight: 700; color: #2563EB; font-size: 18px; }

        footer { background-color: #111827; color: white; text-align: center; padding: 30px; margin-top: 60px; }

        @media (max-width: 768px) {
            .payment-container { grid-template-columns: 1fr; }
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
        <h1>Payment</h1>
    </div>
</div>

<div class="container">
    <%
        User user = (User) session.getAttribute("userObj");
        if (user == null) {
            response.sendRedirect("login.jsp?error=Please login first");
            return;
        }

        String orderId = request.getParameter("orderId");
        if (orderId == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        OrderDAO orderDao = new OrderDAO();
        Order order = orderDao.getOrderByIdAndUserId(Integer.parseInt(orderId), user.getId());

        if (order == null || !"Pending".equalsIgnoreCase(order.getPaymentStatus())) {
            response.sendRedirect("index.jsp");
            return;
        }
    %>

    <div class="payment-container">
        <div>
            <div class="payment-card">
                <div class="payment-title">Choose Payment Method</div>
                <div class="alert alert-info">Demo payment. No real money is charged.</div>
                
                <form action="PaymentServlet" method="post">
                    <input type="hidden" name="orderId" value="<%= orderId %>">

                    <!-- COD -->
                    <div class="payment-method">
                        <input type="radio" id="cod" name="paymentMethod" value="COD" checked>
                        <label for="cod">
                            <span class="icon"><i class="fas fa-wallet"></i></span>
                            <div>
                                <strong>Cash on Delivery (COD)</strong>
                                <small style="color: #4B5563;">Pay when your order arrives</small>
                            </div>
                        </label>
                    </div>

                    <!-- Debit Card -->
                    <div class="payment-method">
                        <input type="radio" id="debit" name="paymentMethod" value="Debit Card">
                        <label for="debit">
                            <span class="icon"><i class="fas fa-credit-card"></i></span>
                            <div>
                                <strong>Debit Card</strong>
                                <small style="color: #4B5563;">Visa, Mastercard, Rupay</small>
                            </div>
                        </label>
                    </div>

                    <!-- Credit Card -->
                    <div class="payment-method">
                        <input type="radio" id="credit" name="paymentMethod" value="Credit Card">
                        <label for="credit">
                            <span class="icon"><i class="fas fa-credit-card"></i></span>
                            <div>
                                <strong>Credit Card</strong>
                                <small style="color: #4B5563;">Visa, Mastercard</small>
                            </div>
                        </label>
                    </div>

                    <!-- UPI -->
                    <div class="payment-method">
                        <input type="radio" id="upi" name="paymentMethod" value="UPI">
                        <label for="upi">
                            <span class="icon"><i class="fas fa-mobile-alt"></i></span>
                            <div>
                                <strong>UPI</strong>
                                <small style="color: #4B5563;">Google Pay, PhonePe, Paytm</small>
                            </div>
                        </label>
                    </div>

                    <!-- Net Banking -->
                    <div class="payment-method">
                        <input type="radio" id="netbanking" name="paymentMethod" value="Net Banking">
                        <label for="netbanking">
                            <span class="icon"><i class="fas fa-university"></i></span>
                            <div>
                                <strong>Net Banking</strong>
                                <small style="color: #4B5563;">All major banks</small>
                            </div>
                        </label>
                    </div>

                    <button type="submit" class="btn-pay">
                        <i class="fas fa-lock"></i> Complete Payment
                    </button>
                </form>
            </div>
        </div>

        <div>
            <div class="payment-card">
                <div class="payment-title">Order Summary</div>

                <div class="summary-row">
                    <span class="summary-label">Order ID</span>
                    <span class="summary-value">#<%= order.getOrderId() %></span>
                </div>

                <div class="summary-row">
                    <span class="summary-label">Subtotal</span>
                    <span class="summary-value">₹<%= String.format("%.2f", order.getTotalAmount()) %></span>
                </div>

                <div class="summary-row">
                    <span class="summary-label">Shipping</span>
                    <span class="summary-value">
                        <% if (order.getTotalAmount() >= 499) { %>
                            FREE
                        <% } else { %>
                            ₹50
                        <% } %>
                    </span>
                </div>

                <hr>

                <div class="summary-row total">
                    <span class="summary-label">Total Amount</span>
                    <span class="summary-value">₹<%= String.format("%.2f", order.getTotalAmount()) %></span>
                </div>

                <div style="background-color: #F9FAFB; padding: 15px; border-radius: 8px; margin-top: 15px;">
                    <small style="color: #4B5563;">
                        <i class="fas fa-shield-alt"></i> Your payment is secured and encrypted
                    </small>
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

