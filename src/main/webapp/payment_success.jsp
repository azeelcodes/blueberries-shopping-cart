<%-- 
    Document   : payment_success
    Created on : 14-Dec-2025, 1:13:50 am
    Author     : abdul
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.blueberries.model.Payment" %>
<%@ page import="com.blueberries.model.Order" %>
<%@ page import="com.blueberries.model.User" %>
<%@ page import="com.blueberries.dao.PaymentDAO" %>
<%@ page import="com.blueberries.dao.OrderDAO" %>

<!DOCTYPE html>
<html>
<head><script>(function(){try{var t=localStorage.getItem("blueberries-theme")==="dark"?"dark":"light";document.documentElement.dataset.theme=t;document.documentElement.setAttribute("data-bs-theme",t)}catch(e){}})();</script>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Payment Successful | Blueberries</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500&family=Poppins:wght@600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/style.css">

    <style>
        .navbar-custom { background-color: #111827; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        .navbar-brand { font-family: 'Poppins', sans-serif; font-size: 24px; font-weight: 700; color: white !important; }
        .nav-link { color: #E5E7EB !important; font-weight: 500; margin-left: 20px; }
        .nav-link:hover { color: #2563EB !important; }

        .success-container { max-width: 600px; margin: 60px auto; background: #FFFFFF; border-radius: 12px; border: 1px solid #E5E7EB; padding: 40px; text-align: center; }

        .success-icon { font-size: 64px; color: #16A34A; margin-bottom: 20px; }
        .success-title { font-family: 'Poppins', sans-serif; font-size: 28px; font-weight: 700; color: #111827; margin-bottom: 10px; }
        .success-text { color: #4B5563; margin-bottom: 30px; }

        .payment-details {
            background-color: #F9FAFB;
            border: 1px solid #E5E7EB;
            border-radius: 8px;
            padding: 20px;
            text-align: left;
            margin-bottom: 20px;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            border-bottom: 1px solid #E5E7EB;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-label { color: #4B5563; font-weight: 600; }
        .detail-value { color: #111827; font-weight: 600; }

        .btn-continue {
            background-color: #111827;
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }

        .btn-continue:hover {
            background-color: #1F2933;
        }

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
    String paymentIdStr = request.getParameter("paymentId");
    String orderIdStr = request.getParameter("orderId");

    if (paymentIdStr == null || orderIdStr == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    PaymentDAO paymentDao = new PaymentDAO();
    OrderDAO orderDao = new OrderDAO();

    User currentUser = (User) session.getAttribute("userObj");
    if (currentUser == null) { response.sendRedirect("login.jsp?error=Please login first"); return; }
    Payment payment = paymentDao.getPaymentByIdAndUserId(Integer.parseInt(paymentIdStr), currentUser.getId());
    Order order = orderDao.getOrderByIdAndUserId(Integer.parseInt(orderIdStr), currentUser.getId());
    if (payment == null || order == null || payment.getOrderId() != order.getOrderId()) {
        response.sendRedirect("ProductListServlet");
        return;
    }
%>

<div class="container">
    <div class="success-container">
        <div class="success-icon">
            <i class="fas fa-check-circle"></i>
        </div>
        <div class="success-title"><%= "COD".equalsIgnoreCase(payment.getPaymentMethod()) ? "Order Placed!" : "Demo Payment Complete" %></div>
        <div class="success-text">
            <%= "COD".equalsIgnoreCase(payment.getPaymentMethod()) ? "Pay when your order arrives. Your order will be prepared soon." : "This demo payment did not charge real money. Your order will be prepared soon." %>
        </div>

        <div class="payment-details">
            <div class="detail-row">
                <span class="detail-label">Order ID</span>
                <span class="detail-value">#<%= order.getOrderId() %></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Payment ID</span>
                <span class="detail-value">#<%= payment.getPaymentId() %></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Transaction ID</span>
                <span class="detail-value"><%= payment.getTransactionId() %></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Payment Method</span>
                <span class="detail-value"><%= payment.getPaymentMethod() %></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Amount Paid</span>
                <span class="detail-value">₹<%= String.format("%.2f", payment.getAmountPaid()) %></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Payment Status</span>
                <span class="detail-value" style="color: #16A34A;"><%= payment.getPaymentStatus() %></span>
            </div>
        </div>

        <a href="ProductListServlet" class="btn-continue">
            <i class="fas fa-shopping-bag"></i> Continue Shopping
        </a>
    </div>
</div>

<footer>
    <p>&copy; <%= java.time.Year.now() %> Blueberries. All rights reserved.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="assets/js/theme.js" defer></script></body>
</html>
