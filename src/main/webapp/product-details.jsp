<%-- 
    Document   : product-details
    Created on : 13-Dec-2025, 5:45:08 pm
    Author     : abdul
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.blueberries.model.Product" %>
<%@ page import="com.blueberries.model.User" %>

<!DOCTYPE html>
<html>
<head><script>(function(){try{var t=localStorage.getItem("blueberries-theme")==="dark"?"dark":"light";document.documentElement.dataset.theme=t;document.documentElement.setAttribute("data-bs-theme",t)}catch(e){}})();</script>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Product Details | Blueberries</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500&family=Poppins:wght@600;700&display=swap" rel="stylesheet">

    <!-- Font Awesome for Stars & Icons -->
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

        /* Breadcrumb */
        .breadcrumb {
            background-color: #F9FAFB;
            padding: 15px 0;
            margin-bottom: 40px;
        }

        .breadcrumb-item a {
            color: #2563EB;
            text-decoration: none;
        }

        .breadcrumb-item.active {
            color: #4B5563;
        }

        /* Product Container */
        .product-details-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            margin-bottom: 60px;
        }

        /* Product Image Section */
        .product-image-section {
            display: flex;
            flex-direction: column;
        }

        .product-main-image {
            width: 100%;
            height: 500px;
            object-fit: cover;
            border-radius: 12px;
            background-color: #F9FAFB;
            margin-bottom: 15px;
            border: 1px solid #E5E7EB;
        }

        /* Product Info Section */
        .product-info-section {
            display: flex;
            flex-direction: column;
        }

        .product-category {
            font-size: 12px;
            font-weight: 600;
            color: #2563EB;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 10px;
        }

        .product-title {
            font-family: 'Poppins', sans-serif;
            font-size: 32px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 15px;
            line-height: 1.2;
        }

        /* Rating */
        .product-rating-section {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 20px;
        }

        .stars {
            font-size: 14px;
            color: #F59E0B;
        }

        .rating-value {
            font-weight: 600;
            color: #111827;
        }

        .rating-count {
            color: #4B5563;
            font-size: 14px;
        }

        /* Price Section */
        .price-section {
            display: flex;
            align-items: baseline;
            gap: 15px;
            margin-bottom: 20px;
            padding-bottom: 20px;
            border-bottom: 1px solid #E5E7EB;
        }

        .current-price {
            font-family: 'Poppins', sans-serif;
            font-size: 32px;
            font-weight: 700;
            color: #111827;
        }

        .price-currency {
            font-size: 24px;
        }

        /* Description */
        .product-description {
            color: #4B5563;
            font-size: 15px;
            line-height: 1.6;
            margin-bottom: 25px;
        }

        /* Stock Status */
        .stock-status {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 25px;
            font-weight: 500;
        }

        .stock-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 13px;
        }

        .stock-available {
            background-color: #DCFCE7;
            color: #166534;
        }

        .stock-limited {
            background-color: #FEF3C7;
            color: #92400E;
        }

        .stock-out {
            background-color: #FEE2E2;
            color: #991B1B;
        }

        /* Quantity Selector */
        .quantity-section {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 25px;
        }

        .quantity-label {
            font-weight: 600;
            color: #111827;
        }

        .quantity-control {
            display: flex;
            align-items: center;
            border: 1px solid #E5E7EB;
            border-radius: 8px;
            padding: 0;
        }

        .qty-btn {
            background: none;
            border: none;
            padding: 8px 12px;
            cursor: pointer;
            font-size: 16px;
            color: #111827;
            transition: background-color 0.3s ease;
        }

        .qty-btn:hover {
            background-color: #F9FAFB;
        }

        .qty-input {
            border: none;
            width: 50px;
            text-align: center;
            font-weight: 600;
            padding: 8px 0;
        }

        .qty-input:focus {
            outline: none;
        }

        /* Action Buttons */
        .action-buttons {
            display: flex;
            gap: 15px;
            margin-bottom: 30px;
        }

        .btn-add-to-cart {
            flex: 1;
            background-color: #2563EB;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 14px 24px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-add-to-cart:hover {
            background-color: #1D4ED8;
        }

        .btn-wishlist {
            width: 50px;
            height: 50px;
            border: 1px solid #E5E7EB;
            background: white;
            border-radius: 8px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            color: #4B5563;
            transition: all 0.3s ease;
        }

        .btn-wishlist:hover {
            color: #DC2626;
            border-color: #DC2626;
        }

        /* Product Details Tabs */
        .details-tabs {
            margin-top: 40px;
            padding-top: 30px;
            border-top: 1px solid #E5E7EB;
        }

        .nav-tabs {
            border-bottom: 2px solid #E5E7EB;
        }

        .nav-tabs .nav-link {
            color: #4B5563;
            border: none;
            border-bottom: 3px solid transparent;
            font-weight: 600;
            padding: 12px 0;
            margin-right: 30px;
        }

        .nav-tabs .nav-link:hover {
            color: #111827;
            border-bottom-color: #E5E7EB;
        }

        .nav-tabs .nav-link.active {
            color: #111827;
            background: none;
            border-bottom-color: #2563EB;
        }

        .tab-pane {
            padding: 20px 0;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .product-details-container {
                grid-template-columns: 1fr;
                gap: 30px;
            }

            .product-main-image {
                height: 350px;
            }

            .product-title {
                font-size: 24px;
            }

            .current-price {
                font-size: 24px;
            }

            .action-buttons {
                flex-direction: column;
            }

            .btn-wishlist {
                width: 100%;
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

    <!-- ✅ BREADCRUMB -->
    <div class="container">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="index.jsp">Home</a></li>
                <li class="breadcrumb-item"><a href="ProductListServlet">Shop</a></li>
                <%
                    Product product = (Product) request.getAttribute("product");
                    if (product != null) {
                %>
                    <li class="breadcrumb-item active"><%= product.getCategoryName() %></li>
                    <li class="breadcrumb-item active"><%= product.getProductName() %></li>
                <%
                    }
                %>
            </ol>
        </nav>
    </div>

    <!-- ✅ PRODUCT DETAILS -->
    <div class="container">
        <%
            if (product != null) {
        %>
            <div class="product-details-container">
                
                <!-- Product Image -->
                <div class="product-image-section">
                    <img src="<%= product.getProductImage() %>" 
                         alt="<%= product.getProductName() %>" 
                         class="product-main-image">
                </div>

                <!-- Product Info -->
                <div class="product-info-section">
                    <!-- Category -->
                    <div class="product-category"><%= product.getCategoryName() %></div>

                    <!-- Title -->
                    <h1 class="product-title"><%= product.getProductName() %></h1>

                    <!-- Rating -->
                    <div class="product-rating-section">
                        <div class="stars">
                            <%
                                int rating = (int) product.getRating();
                                for (int i = 0; i < 5; i++) {
                                    if (i < rating) {
                            %>
                                        <i class="fas fa-star"></i>
                            <%
                                    } else {
                            %>
                                        <i class="far fa-star"></i>
                            <%
                                    }
                                }
                            %>
                        </div>
                        <span class="rating-value"><%= product.getRating() %> out of 5</span>
                        <span class="rating-count">(248 reviews)</span>
                    </div>

                    <!-- Price -->
                    <div class="price-section">
                        <div class="current-price">
                            <span class="price-currency">₹</span><%= String.format("%.2f", product.getProductPrice()) %>
                        </div>
                    </div>

                    <!-- Description -->
                    <p class="product-description">
                        <%= product.getProductDesc() %>
                    </p>

                    <!-- Stock Status -->
                    <div class="stock-status">
                        <%
                            if (product.getStock() > 20) {
                        %>
                            <span class="stock-badge stock-available">
                                <i class="fas fa-check-circle"></i> In Stock
                            </span>
                        <%
                            } else if (product.getStock() > 0) {
                        %>
                            <span class="stock-badge stock-limited">
                                <i class="fas fa-exclamation-circle"></i> Limited Stock (<%= product.getStock() %> left)
                            </span>
                        <%
                            } else {
                        %>
                            <span class="stock-badge stock-out">
                                <i class="fas fa-times-circle"></i> Out of Stock
                            </span>
                        <%
                            }
                        %>
                    </div>

                    <!-- Quantity Selector -->
                    <div class="quantity-section">
                        <label class="quantity-label">Quantity:</label>
                        <div class="quantity-control">
                            <button class="qty-btn" onclick="decreaseQty()">−</button>
                            <input type="number" id="quantity" class="qty-input" value="1" min="1" max="<%= product.getStock() %>">
                            <button class="qty-btn" onclick="increaseQty()">+</button>
                        </div>
                    </div>

                    <!-- Action Buttons -->
                    <div class="action-buttons">
                        <button class="btn-add-to-cart" 
                                onclick="addToCart(<%= product.getProductId() %>)"
                                <%= product.getStock() <= 0 ? "disabled" : "" %>>
                            <i class="fas fa-shopping-cart"></i> Add to Cart
                        </button>
                        <button class="btn-wishlist" onclick="addToWishlist()">
                            <i class="far fa-heart"></i>
                        </button>
                    </div>

                    <!-- Additional Info -->
                    <div style="background-color: #F9FAFB; padding: 15px; border-radius: 8px; margin-bottom: 20px;">
                        <div style="display: flex; gap: 15px; margin-bottom: 10px;">
                            <div style="flex: 1;">
                                <div style="font-size: 12px; color: #4B5563;">FREE DELIVERY</div>
                                <div style="font-weight: 600; color: #111827; margin-top: 4px;">On orders above ₹499</div>
                            </div>
                            <div style="flex: 1;">
                                <div style="font-size: 12px; color: #4B5563;">7 DAYS RETURN</div>
                                <div style="font-weight: 600; color: #111827; margin-top: 4px;">Easy returns & exchanges</div>
                            </div>
                            <div style="flex: 1;">
                                <div style="font-size: 12px; color: #4B5563;">SECURE PAYMENT</div>
                                <div style="font-weight: 600; color: #111827; margin-top: 4px;">100% safe transactions</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- ✅ PRODUCT DETAILS TABS -->
            <div class="details-tabs">
                <ul class="nav nav-tabs" id="productTabs" role="tablist">
                    <li class="nav-item" role="presentation">
                        <button class="nav-link active" id="description-tab" data-bs-toggle="tab" 
                                data-bs-target="#description" type="button" role="tab">
                            Description
                        </button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="details-tab" data-bs-toggle="tab" 
                                data-bs-target="#details" type="button" role="tab">
                            Details
                        </button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="shipping-tab" data-bs-toggle="tab" 
                                data-bs-target="#shipping" type="button" role="tab">
                            Shipping & Returns
                        </button>
                    </li>
                </ul>
                <div class="tab-content" id="productTabContent">
                    <!-- Description Tab -->
                    <div class="tab-pane fade show active" id="description" role="tabpanel">
                        <h5>Product Description</h5>
                        <p><%= product.getProductDesc() %></p>
                        <p>This is a premium quality product from Blueberries, designed for modern men who value style and comfort. Perfect for casual wear and smart-casual occasions.</p>
                    </div>

                    <!-- Details Tab -->
                    <div class="tab-pane fade" id="details" role="tabpanel">
                        <h5>Product Details</h5>
                        <ul style="line-height: 2;">
                            <li><strong>Category:</strong> <%= product.getCategoryName() %></li>
                            <li><strong>Material:</strong> 100% Cotton (Premium quality)</li>
                            <li><strong>Available Sizes:</strong> XS, S, M, L, XL, XXL</li>
                            <li><strong>Fit Type:</strong> Regular Fit</li>
                            <li><strong>Care Instructions:</strong> Machine wash in cold water</li>
                            <li><strong>SKU:</strong> BB-<%= product.getProductId() %>-001</li>
                        </ul>
                    </div>

                    <!-- Shipping & Returns Tab -->
                    <div class="tab-pane fade" id="shipping" role="tabpanel">
                        <h5>Shipping & Returns</h5>
                        <p><strong>Shipping:</strong> Free shipping on orders above ₹499. Express delivery available in major cities.</p>
                        <p><strong>Returns:</strong> 7-day easy returns policy. Products must be in original condition with tags attached.</p>
                        <p><strong>Exchanges:</strong> Exchange for different size/color within 7 days of purchase.</p>
                    </div>
                </div>
            </div>

        <%
            } else {
        %>
            <div class="alert alert-danger" role="alert">
                <h4 class="alert-heading">Product Not Found!</h4>
                <p>Sorry, the product you're looking for is not available.</p>
                <a href="ProductListServlet" class="btn btn-primary">Back to Shop</a>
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
        // Quantity Control
        function increaseQty() {
            const qtyInput = document.getElementById('quantity');
            const maxQty = parseInt(qtyInput.max);
            const currentQty = parseInt(qtyInput.value);
            if (currentQty < maxQty) {
                qtyInput.value = currentQty + 1;
            }
        }

        function decreaseQty() {
            const qtyInput = document.getElementById('quantity');
            const currentQty = parseInt(qtyInput.value);
            if (currentQty > 1) {
                qtyInput.value = currentQty - 1;
            }
        }

        // Add to Cart
        function addToCart(productId) {
            const quantity = document.getElementById('quantity').value;
            window.location.href = 'AddToCartServlet?productId=' + productId + '&quantity=' + quantity;
        }

        // Wishlist (Bonus feature - no backend yet)
        function addToWishlist() {
            alert('Added to Wishlist! (Feature coming soon)');
        }
    </script>

<script src="assets/js/theme.js" defer></script></body>
</html>
