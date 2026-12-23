<%-- 
    Document   : about
    Created on : 14-Dec-2025, 1:23:46 am
    Author     : abdul
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.blueberries.model.User" %>

<!DOCTYPE html>
<html>
<head><script>(function(){try{var t=localStorage.getItem("blueberries-theme")==="dark"?"dark":"light";document.documentElement.dataset.theme=t;document.documentElement.setAttribute("data-bs-theme",t)}catch(e){}})();</script>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>About Us | Blueberries</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500&family=Poppins:wght@600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/style.css">

    <style>
        .navbar-custom { background-color: #111827; box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1); }
        .navbar-brand { font-family: 'Poppins', sans-serif; font-size: 24px; font-weight: 700; color: white !important; }
        .nav-link { color: #E5E7EB !important; font-weight: 500; margin-left: 20px; transition: color 0.3s ease; }
        .nav-link:hover { color: #2563EB !important; }

        .page-header {
            background: linear-gradient(135deg, #111827 0%, #1F2933 100%);
            color: white;
            padding: 80px 0;
            text-align: center;
            margin-bottom: 60px;
        }

        .page-header h1 {
            font-family: 'Poppins', sans-serif;
            font-size: 48px;
            font-weight: 700;
            margin-bottom: 15px;
        }

        .about-section {
            margin-bottom: 60px;
        }

        .about-section h2 {
            font-family: 'Poppins', sans-serif;
            font-size: 32px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 20px;
        }

        .about-section p {
            color: #4B5563;
            line-height: 1.8;
            font-size: 15px;
            margin-bottom: 15px;
        }

        .values-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
            margin: 40px 0;
        }

        .value-card {
            background: white;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            padding: 30px;
            text-align: center;
        }

        .value-icon {
            font-size: 48px;
            color: #2563EB;
            margin-bottom: 15px;
        }

        .value-title {
            font-family: 'Poppins', sans-serif;
            font-size: 18px;
            font-weight: 600;
            color: #111827;
            margin-bottom: 10px;
        }

        .value-desc {
            color: #4B5563;
            font-size: 14px;
            line-height: 1.6;
        }

        footer {
            background-color: #111827;
            color: white;
            text-align: center;
            padding: 30px;
            margin-top: 60px;
        }

        @media (max-width: 768px) {
            .page-header h1 { font-size: 32px; }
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

    <div class="page-header">
        <div class="container">
            <h1>About Blueberries</h1>
            <p>Modern Men's Fashion for Urban Style</p>
        </div>
    </div>

    <div class="container">
        <div class="about-section">
            <h2>Our Story</h2>
            <p>
                Blueberries was founded with a simple mission: to bring premium, contemporary men's fashion to urban Indians at accessible prices. 
                We believe that quality style shouldn't be expensive, and every man deserves to look and feel confident in what he wears.
            </p>
            <p>
                Starting in 2024, we've grown from a small online store to a trusted fashion destination, serving thousands of customers across India 
                with our curated collection of essentials, smart-casual pieces, and seasonal collections.
            </p>
        </div>

        <div class="about-section">
            <h2>Our Values</h2>
            <div class="values-grid">
                <div class="value-card">
                    <div class="value-icon"><i class="fas fa-gem"></i></div>
                    <div class="value-title">Quality</div>
                    <div class="value-desc">We prioritize premium fabrics and craftsmanship in every product.</div>
                </div>
                <div class="value-card">
                    <div class="value-icon"><i class="fas fa-bolt"></i></div>
                    <div class="value-title">Speed</div>
                    <div class="value-desc">Fast delivery and hassle-free returns across India.</div>
                </div>
                <div class="value-card">
                    <div class="value-icon"><i class="fas fa-heart"></i></div>
                    <div class="value-title">Customer Care</div>
                    <div class="value-desc">Your satisfaction is our top priority. We're here to help 24/7.</div>
                </div>
            </div>
        </div>

        <div class="about-section">
            <h2>Why Choose Blueberries?</h2>
            <p>
                <strong><i class="fas fa-check-circle"></i> Curated Collections:</strong> 
                Every item is handpicked for quality and style. We focus on timeless pieces that work for every occasion.
            </p>
            <p>
                <strong><i class="fas fa-check-circle"></i> Affordable Premium:</strong> 
                Premium quality at mid-range prices. We cut out unnecessary costs to pass savings to you.
            </p>
            <p>
                <strong><i class="fas fa-check-circle"></i> Hassle-Free Returns:</strong> 
                7-day easy returns policy. If you're not happy, we make returns simple and quick.
            </p>
            <p>
                <strong><i class="fas fa-check-circle"></i> Fast Delivery:</strong> 
                Free shipping on orders above ₹499. Express delivery available in major cities.
            </p>
            <p>
                <strong><i class="fas fa-check-circle"></i> Secure Shopping:</strong> 
                100% encrypted payments. Your data is safe with us.
            </p>
        </div>

        <div class="about-section">
            <h2>Get in Touch</h2>
            <p>
                Have questions? We'd love to hear from you! 
                <a href="contact.jsp" style="color: #2563EB; font-weight: 600;">Contact us</a> and we'll get back to you within 24 hours.
            </p>
        </div>
    </div>

    <footer>
        <p>&copy;<%= java.time.Year.now() %> Blueberries. All rights reserved.</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="assets/js/theme.js" defer></script></body>
</html>

