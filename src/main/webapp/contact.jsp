<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.blueberries.model.User" %>
<% if (session.getAttribute("csrfToken") == null) session.setAttribute("csrfToken", java.util.UUID.randomUUID().toString()); %>

<!DOCTYPE html>
<html>
<head><script>(function(){try{var t=localStorage.getItem("blueberries-theme")==="dark"?"dark":"light";document.documentElement.dataset.theme=t;document.documentElement.setAttribute("data-bs-theme",t)}catch(e){}})();</script>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Contact Us | Blueberries</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500&family=Poppins:wght@600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/style.css">

    <style>
        /* Navbar */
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

        .page-header p {
            font-size: 18px;
            color: #E5E7EB;
        }

        /* Contact Container */
        .contact-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
            margin-bottom: 80px;
        }

        /* Contact Info */
        .contact-info-section h2 {
            font-family: 'Poppins', sans-serif;
            font-size: 28px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 30px;
        }

        .contact-info-box {
            background: white;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
        }

        .contact-info-box:hover {
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            transform: translateY(-4px);
        }

        .info-icon {
            font-size: 32px;
            color: #2563EB;
            margin-bottom: 15px;
        }

        .info-title {
            font-family: 'Poppins', sans-serif;
            font-size: 18px;
            font-weight: 600;
            color: #111827;
            margin-bottom: 10px;
        }

        .info-text {
            color: #4B5563;
            line-height: 1.6;
        }

        .info-text a {
            color: #2563EB;
            text-decoration: none;
            font-weight: 600;
        }

        .info-text a:hover {
            text-decoration: underline;
        }

        /* Contact Form */
        .contact-form-section h2 {
            font-family: 'Poppins', sans-serif;
            font-size: 28px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 30px;
        }

        .contact-form {
            background: white;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            padding: 32px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            font-weight: 600;
            color: #111827;
            margin-bottom: 8px;
            display: block;
        }

        .form-control {
            border: 1px solid #E5E7EB;
            border-radius: 8px;
            padding: 12px 16px;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            border-color: #2563EB;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
            outline: none;
        }

        textarea.form-control {
            resize: vertical;
            min-height: 150px;
            font-family: 'Inter', sans-serif;
        }

        .btn-submit {
            background-color: #111827;
            color: white;
            border: none;
            padding: 14px 32px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 15px;
            cursor: pointer;
            width: 100%;
            transition: all 0.3s ease;
        }

        .btn-submit:hover {
            background-color: #1F2933;
        }

        .btn-submit:active {
            transform: scale(0.98);
        }

        /* Social Links */
        .social-section {
            background-color: #F9FAFB;
            padding: 40px;
            border-radius: 12px;
            text-align: center;
            margin-top: 40px;
        }

        .social-section h3 {
            font-family: 'Poppins', sans-serif;
            font-size: 20px;
            font-weight: 600;
            color: #111827;
            margin-bottom: 20px;
        }

        .social-links {
            display: flex;
            justify-content: center;
            gap: 20px;
        }

        .social-link {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background-color: white;
            border: 2px solid #E5E7EB;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.3s ease;
            color: #111827;
            text-decoration: none;
            font-size: 20px;
        }

        .social-link:hover {
            background-color: #2563EB;
            color: white;
            border-color: #2563EB;
        }

        /* FAQ Section */
        .faq-section {
            background-color: white;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            padding: 40px;
            margin-bottom: 80px;
        }

        .faq-section h2 {
            font-family: 'Poppins', sans-serif;
            font-size: 28px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 30px;
            text-align: center;
        }

        .faq-item {
            margin-bottom: 20px;
            padding-bottom: 20px;
            border-bottom: 1px solid #E5E7EB;
        }

        .faq-item:last-child {
            border-bottom: none;
            margin-bottom: 0;
            padding-bottom: 0;
        }

        .faq-question {
            font-weight: 600;
            color: #111827;
            font-size: 15px;
            margin-bottom: 10px;
        }

        .faq-answer {
            color: #4B5563;
            line-height: 1.6;
            font-size: 14px;
        }

        /* Footer */
        footer {
            background-color: #111827;
            color: white;
            text-align: center;
            padding: 30px;
            margin-top: 60px;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .contact-container {
                grid-template-columns: 1fr;
                gap: 40px;
            }

            .page-header h1 {
                font-size: 32px;
            }

            .social-links {
                flex-wrap: wrap;
            }
        }
    </style>
</head>
<body>

    <!-- Navbar -->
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

    <!-- Page Header -->
    <div class="page-header">
        <div class="container">
            <h1>Get in Touch</h1>
            <p>We'd love to hear from you. Send us a message and we'll respond as soon as possible.</p>
        </div>
    </div>

    <div class="container mt-3">
        <% if ("1".equals(request.getParameter("sent"))) { %>
            <div class="alert alert-success" role="status">Thanks for contacting us. Your message has been received.</div>
        <% } else if ("1".equals(request.getParameter("error"))) { %>
            <div class="alert alert-danger" role="alert">We couldn't save your message. Please try again.</div>
        <% } %>
    </div>

    <!-- Main Content -->
    <div class="container">
        <div class="contact-container">
            <!-- Contact Information -->
            <div class="contact-info-section">
                <h2>Contact Information</h2>

                <!-- Phone -->
                <div class="contact-info-box">
                    <div class="info-icon">
                        <i class="fas fa-phone"></i>
                    </div>
                    <div class="info-title">Phone</div>
                    <div class="info-text">
                        <p>Call us at:</p>
                        <a href="tel:+919876543210">+91 9876543210</a><br>
                        <a href="tel:+919876543211">+91 9876543211</a>
                        <p style="font-size: 12px; margin-top: 10px; color: #4B5563;">Monday to Friday, 10 AM - 6 PM IST</p>
                    </div>
                </div>

                <!-- Email -->
                <div class="contact-info-box">
                    <div class="info-icon">
                        <i class="fas fa-envelope"></i>
                    </div>
                    <div class="info-title">Email</div>
                    <div class="info-text">
                        <p>Drop us a line:</p>
                        <a href="mailto:support@blueberries.com">support@blueberries.com</a><br>
                        <a href="mailto:info@blueberries.com">info@blueberries.com</a>
                        <p style="font-size: 12px; margin-top: 10px; color: #4B5563;">We'll get back to you within 24 hours</p>
                    </div>
                </div>

                <!-- Address -->
                <div class="contact-info-box">
                    <div class="info-icon">
                        <i class="fas fa-map-marker-alt"></i>
                    </div>
                    <div class="info-title">Address</div>
                    <div class="info-text">
                        <p>
                            Blueberries Fashion<br>
                            123 Fashion Street<br>
                            Mumbai, Maharashtra 400001<br>
                            India
                        </p>
                    </div>
                </div>

                <!-- Social Media -->
                <div class="social-section">
                    <h3>Follow Us</h3>
                    <div class="social-links">
                        <a href="#" class="social-link" title="Instagram">
                            <i class="fab fa-instagram"></i>
                        </a>
                        <a href="#" class="social-link" title="Facebook">
                            <i class="fab fa-facebook"></i>
                        </a>
                        <a href="#" class="social-link" title="Twitter">
                            <i class="fab fa-twitter"></i>
                        </a>
                        <a href="#" class="social-link" title="YouTube">
                            <i class="fab fa-youtube"></i>
                        </a>
                    </div>
                </div>
            </div>

            <!-- Contact Form -->
            <div class="contact-form-section">
                <h2>Send us a Message</h2>
                <form class="contact-form" action="ContactServlet" method="post">
                    <input type="hidden" name="csrfToken" value="<%= session.getAttribute("csrfToken") %>">
                    <div class="form-group">
                        <label class="form-label" for="contactName">Your Name</label>
                        <input id="contactName" name="name" type="text" class="form-control" maxlength="120" placeholder="John Doe" required>
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="contactEmail">Email Address</label>
                        <input id="contactEmail" name="email" type="email" class="form-control" maxlength="255" placeholder="john@example.com" required>
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="contactPhone">Phone Number</label>
                        <input id="contactPhone" name="phone" type="tel" class="form-control" maxlength="30" placeholder="+91 9876543210">
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="contactSubject">Subject</label>
                        <input id="contactSubject" name="subject" type="text" class="form-control" maxlength="180" placeholder="How can we help?" required>
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="contactMessage">Message</label>
                        <textarea id="contactMessage" name="message" class="form-control" maxlength="5000" placeholder="Tell us more about your inquiry..." required></textarea>
                    </div>

                    <button type="submit" class="btn-submit">
                        <i class="fas fa-paper-plane"></i> Send Message
                    </button>

                    <p style="text-align: center; color: #4B5563; margin-top: 15px; font-size: 12px;">
                        <i class="fas fa-lock"></i> Your information is secure and will not be shared.
                    </p>
                </form>
            </div>
        </div>

        <!-- FAQ Section -->
        <div class="faq-section">
            <h2>Frequently Asked Questions</h2>

            <div style="max-width: 800px; margin: 0 auto;">
                <div class="faq-item">
                    <div class="faq-question">
                        <i class="fas fa-question-circle"></i> What are your delivery timelines?
                    </div>
                    <div class="faq-answer">
                        We deliver within 3-5 business days across India. Express delivery is available in major cities (1-2 days).
                    </div>
                </div>

                <div class="faq-item">
                    <div class="faq-question">
                        <i class="fas fa-question-circle"></i> What is your return policy?
                    </div>
                    <div class="faq-answer">
                        We offer a 7-day easy return policy. Items must be in original condition with tags attached. Refunds are processed within 10 business days.
                    </div>
                </div>

                <div class="faq-item">
                    <div class="faq-question">
                        <i class="fas fa-question-circle"></i> Do you ship internationally?
                    </div>
                    <div class="faq-answer">
                        Currently, we ship only within India. International shipping coming soon! Subscribe to our newsletter for updates.
                    </div>
                </div>

                <div class="faq-item">
                    <div class="faq-question">
                        <i class="fas fa-question-circle"></i> How can I track my order?
                    </div>
                    <div class="faq-answer">
                        Once your order is placed, you'll receive a tracking link via email. You can also check your order status in "My Account" section.
                    </div>
                </div>

                <div class="faq-item">
                    <div class="faq-question">
                        <i class="fas fa-question-circle"></i> What payment methods do you accept?
                    </div>
                    <div class="faq-answer">
                        We accept Cash on Delivery (COD), Debit Cards, Credit Cards, UPI, and Net Banking. All transactions are encrypted and secure.
                    </div>
                </div>

                <div class="faq-item">
                    <div class="faq-question">
                        <i class="fas fa-question-circle"></i> How do I change my order?
                    </div>
                    <div class="faq-answer">
                        Orders can be modified within 30 minutes of placement. Please contact our support team immediately for assistance.
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; <%= java.time.Year.now() %> Blueberries. All rights reserved.</p>
        <p style="font-size: 12px; margin-top: 10px;">
            <a href="#" style="color: #E5E7EB; text-decoration: none;">Privacy Policy</a> | 
            <a href="#" style="color: #E5E7EB; text-decoration: none;">Terms of Service</a> | 
            <a href="contact.jsp" style="color: #E5E7EB; text-decoration: none;">Contact Us</a>
        </p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="assets/js/theme.js" defer></script></body>
</html>
