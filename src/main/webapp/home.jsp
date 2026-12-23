<%-- 
    Document   : home
    Created on : 13-Dec-2025, 4:38:45 pm
    Author     : abdul
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.blueberries.model.Product" %>
<%@ page import="com.blueberries.model.Category" %>
<%@ page import="com.blueberries.model.User" %>

<!DOCTYPE html>
<html>
<head><script>(function(){try{var t=localStorage.getItem("blueberries-theme")==="dark"?"dark":"light";document.documentElement.dataset.theme=t;document.documentElement.setAttribute("data-bs-theme",t)}catch(e){}})();</script>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Home | Blueberries</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500&family=Poppins:wght@600;700&display=swap" rel="stylesheet">

    <!-- Font Awesome for Stars -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <!-- Custom CSS -->
    <link rel="stylesheet" href="assets/css/style.css">

    <style>
        /* Hero Section */
        .hero {
            background: linear-gradient(135deg, #111827 0%, #1F2933 100%);
            color: white;
            padding: clamp(40px, 7vw, 72px) 20px;
            text-align: center;
        }

        .hero h1 {
            font-family: 'Poppins', sans-serif;
            font-size: clamp(30px, 5vw, 48px);
            font-weight: 700;
            margin-bottom: 15px;
        }

        .hero p {
            font-size: 18px;
            color: #E5E7EB;
            margin-bottom: 0;
        }

        /* Category Section Header */
        .category-section {
            margin-top: clamp(30px, 5vw, 50px);
            margin-bottom: 22px;
            padding-left: 16px;
            border-left: 4px solid #2563EB;
        }

        .category-section h2 {
            font-family: 'Poppins', sans-serif;
            font-size: 28px;
            font-weight: 600;
            color: #111827;
            margin: 0;
        }

        /* Product Grid */
        .search-form {
            max-width: 640px;
            margin: 0 auto 36px;
        }

        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(min(100%, 220px), 1fr));
            gap: clamp(14px, 2.5vw, 24px);
            margin-bottom: 40px;
        }

        .catalog-filter-row { display: grid; grid-template-columns: 1fr 1fr auto; gap: 10px; margin-top: 10px; }
        @media (max-width: 480px) { .catalog-filter-row { grid-template-columns: 1fr 1fr; } .catalog-filter-row button { grid-column: 1 / -1; } }

        /* Product Card */
        .product-card {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            overflow: hidden;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            cursor: pointer;
            display: flex;
            flex-direction: column;
        }

        .product-card:hover {
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            transform: translateY(-4px);
        }

        /* Product Image */
        .product-image {
            width: 100%;
            height: auto;
            aspect-ratio: 4 / 5;
            object-fit: cover;
            background-color: #F9FAFB;
            cursor: pointer;
        }

        /* Product Info */
        .product-info {
            padding: 16px;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }

        .product-name {
            font-family: 'Poppins', sans-serif;
            font-size: 14px;
            font-weight: 600;
            color: #111827;
            margin: 0 0 8px 0;
            line-height: 1.4;
            min-height: 2.8em;
            overflow: hidden;
            text-overflow: ellipsis;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
        }

        .product-desc {
            font-size: 12px;
            color: #4B5563;
            margin: 0 0 10px 0;
            line-height: 1.3;
            min-height: 2.6em;
            overflow: hidden;
            text-overflow: ellipsis;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
        }

        .product-rating {
            font-size: 12px;
            color: #F59E0B;
            margin: 0 0 8px 0;
        }

        .stars {
            color: #F59E0B;
            margin-right: 4px;
        }

        .rating-text {
            color: #4B5563;
        }

        .product-price {
            font-family: 'Poppins', sans-serif;
            font-size: 16px;
            font-weight: 700;
            color: #111827;
            margin-top: auto;
        }

        .price-currency {
            font-size: 14px;
        }

        /* Add to Cart Button */
        .btn-add-cart {
            background-color: #2563EB;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 10px 16px;
            min-height: 44px;
            margin-top: 12px;
            font-weight: 500;
            font-size: 13px;
            cursor: pointer;
            transition: all 0.3s ease;
            width: 100%;
        }

        .btn-add-cart:hover {
            background-color: #1D4ED8;
        }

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

        .nav-user {
            color: #E5E7EB !important;
            font-weight: 500;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .products-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
                gap: 14px;
            }

            .nav-link {
                margin-left: 0;
                padding: 10px 0;
            }

            .navbar .ms-3 {
                margin-left: 0 !important;
                padding: 8px 0;
            }
        }

        @media (max-width: 380px) {
            .products-grid {
                grid-template-columns: 1fr;
            }

            .product-image {
                aspect-ratio: 16 / 10;
            }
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
                        <span class="nav-user">Hi, <%= userObj.getName() %></span>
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

    <!-- ✅ HERO SECTION -->
    <section class="hero">
        <h1>Welcome to Blueberries</h1>
        <p>Modern Men's Fashion for Urban Style</p>
    </section>

    <!-- ✅ PRODUCTS CONTAINER -->
    <div class="container py-5">

        <%
            String searchQuery = (String) request.getAttribute("searchQuery");
            if (searchQuery == null) searchQuery = "";
            String escapedSearchQuery = searchQuery.replace("&", "&amp;")
                    .replace("<", "&lt;").replace(">", "&gt;")
                    .replace("\"", "&quot;").replace("'", "&#x27;");
        %>
        <form class="search-form catalog-filters" action="ProductListServlet" method="get">
            <div class="input-group">
                <input type="search" class="form-control" name="q"
                       placeholder="Search products or categories"
                       value="<%= escapedSearchQuery %>" aria-label="Search products or categories">
                <button class="btn btn-primary" type="submit">Search</button>
            </div>
            <div class="catalog-filter-row">
                <select class="form-select" name="category" aria-label="Filter by category">
                    <option value="">All categories</option>
                    <% List<Category> categories = (List<Category>) request.getAttribute("categories");
                       String selectedCategory = (String) request.getAttribute("selectedCategory");
                       if (categories != null) for (Category category : categories) { %>
                        <option value="<%= category.getCategoryId() %>" <%= String.valueOf(category.getCategoryId()).equals(selectedCategory) ? "selected" : "" %>><%= category.getCategoryName() %></option>
                    <% } %>
                </select>
                <% String selectedSort = (String) request.getAttribute("selectedSort"); %>
                <select class="form-select" name="sort" aria-label="Sort products">
                    <option value="name" <%= "name".equals(selectedSort) ? "selected" : "" %>>Name</option>
                    <option value="price_asc" <%= "price_asc".equals(selectedSort) ? "selected" : "" %>>Price: low to high</option>
                    <option value="price_desc" <%= "price_desc".equals(selectedSort) ? "selected" : "" %>>Price: high to low</option>
                    <option value="rating" <%= "rating".equals(selectedSort) ? "selected" : "" %>>Top rated</option>
                </select>
                <button class="btn btn-outline-primary" type="submit">Apply</button>
            </div>
        </form>

        <%
            List<Product> products = (List<Product>) request.getAttribute("products");
            String currentCategory = "";

            if (products != null && !products.isEmpty()) {
                for (Product product : products) {
                    // Check if category changed
                    if (!currentCategory.equals(product.getCategoryName())) {
                        currentCategory = product.getCategoryName();
        %>
                        <!-- Category Header -->
                        <div class="category-section">
                            <h2><%= currentCategory %></h2>
                        </div>

                        <!-- Products Grid for this Category -->
                        <div class="products-grid">
        <%
                    }
        %>
                            <!-- Product Card -->
                            <div class="product-card">
                                <img src="<%= product.getProductImage() %>" alt="<%= product.getProductName() %>" class="product-image" 
                                    onclick="window.location.href='ProductDetailsServlet?id=<%= product.getProductId() %>'">
                                
                                <div class="product-info">
                                    <h3 class="product-name"><%= product.getProductName() %></h3>
                                    <p class="product-desc"><%= product.getProductDesc() %></p>
                                    
                                    <!-- Rating -->
                                    <div class="product-rating">
                                        <span class="stars">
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
                                        </span>
                                        <span class="rating-text">(<%= product.getRating() %>)</span>
                                    </div>

                                    <!-- Price -->
                                    <div class="product-price">
                                        <span class="price-currency">₹</span><%= String.format("%.2f", product.getProductPrice()) %>
                                    </div>

                                    <!-- Add to Cart Button -->
                                    <button class="btn-add-cart" onclick="addToCart(<%= product.getProductId() %>)">
                                        Add to Cart
                                    </button>
                                </div>
                            </div>

        <%
                    // Close grid if next category or last product
                    if (products.indexOf(product) == products.size() - 1 || 
                        (products.indexOf(product) < products.size() - 1 && 
                         !products.get(products.indexOf(product) + 1).getCategoryName().equals(currentCategory))) {
        %>
                        </div>
        <%
                    }
                }
            } else {
        %>
                <div class="alert alert-info text-center">
                    <h4><%= searchQuery.isEmpty() ? "No products available" : "No products found" %></h4>
                </div>
        <%
            }
        %>
    </div>

    <!-- Footer (Simple) -->
    <footer style="background-color: #111827; color: white; text-align: center; padding: 30px; margin-top: 50px;">
        <p>&copy; <%= java.time.Year.now() %> Blueberries. All rights reserved.</p>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        function addToCart(productId) {
            // default quantity 1 from home page
            window.location.href = 'AddToCartServlet?productId=' + productId + '&quantity=1';
        }
    </script>

<script src="assets/js/theme.js" defer></script></body>
</html>
