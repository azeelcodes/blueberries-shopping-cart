<%--
    Document   : admin_products
    Created on : 14-Dec-2025, 12:00:12 am
    Author     : abdul
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.blueberries.model.Admin" %>
<%@ page import="com.blueberries.model.Product" %>
<%@ page import="com.blueberries.model.Category" %>
<%@ page import="com.blueberries.dao.ProductDAO" %>
<%@ page import="com.blueberries.dao.CategoryDAO" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head><script>(function(){try{var t=localStorage.getItem("blueberries-theme")==="dark"?"dark":"light";document.documentElement.dataset.theme=t;document.documentElement.setAttribute("data-bs-theme",t)}catch(e){}})();</script>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Manage Products | Blueberries Admin</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500&family=Poppins:wght@600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/style.css">

    <style>
        body { background-color: #F9FAFB; }

        .admin-nav {
            background-color: #111827;
            color: white;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        .admin-nav h4 {
            font-family: 'Poppins', sans-serif;
            font-weight: 700;
            margin: 0 0 20px 0;
        }

        .admin-nav a {
            display: block;
            color: #E5E7EB;
            text-decoration: none;
            padding: 10px 15px;
            border-radius: 6px;
            margin-bottom: 8px;
            transition: all 0.3s ease;
        }

        .admin-nav a:hover {
            background-color: #2563EB;
            color: white;
        }

        .dashboard-container {
            display: grid;
            grid-template-columns: 250px 1fr;
            min-height: 100vh;
        }

        .dashboard-content {
            padding: 30px;
        }

        .page-title {
            font-family: 'Poppins', sans-serif;
            font-size: 28px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .btn-add-new {
            background-color: #2563EB;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            text-decoration: none;
        }

        .btn-add-new:hover {
            background-color: #1D4ED8;
        }

        .products-table {
            background: white;
            border-radius: 12px;
            border: 1px solid #E5E7EB;
            overflow: hidden;
        }

        .products-table table {
            margin-bottom: 0;
        }

        .products-table th {
            background-color: #F9FAFB;
            border-bottom: 2px solid #E5E7EB;
            font-weight: 600;
        }

        .products-table td {
            vertical-align: middle;
            padding: 15px;
        }

        .product-img {
            width: 50px;
            height: 50px;
            object-fit: cover;
            border-radius: 6px;
        }

        .btn-edit, .btn-delete {
            border: none;
            padding: 6px 12px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 12px;
            font-weight: 600;
            margin-right: 5px;
        }

        .btn-edit {
            background-color: #2563EB;
            color: white;
        }

        .btn-edit:hover {
            background-color: #1D4ED8;
        }

        .btn-delete {
            background-color: #DC2626;
            color: white;
        }

        .btn-delete:hover {
            background-color: #991B1B;
        }

        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5);
            z-index: 1000;
        }

        .modal.show {
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .modal-content {
            background: white;
            border-radius: 12px;
            padding: 30px;
            width: 90%;
            max-width: 500px;
            max-height: 90vh;
            overflow-y: auto;
        }

        .modal-close {
            float: right;
            font-size: 24px;
            font-weight: bold;
            cursor: pointer;
            color: #4B5563;
        }

        .modal-close:hover {
            color: #111827;
        }

        .form-label {
            font-weight: 600;
            margin-bottom: 8px;
            color: #111827;
        }

        .form-control {
            border-radius: 8px;
            border: 1px solid #E5E7EB;
        }

        .btn-submit {
            background-color: #111827;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            width: 100%;
            margin-top: 15px;
        }

        .btn-submit:hover {
            background-color: #1F2933;
        }

        .alert {
            border-radius: 8px;
            border: none;
            margin-bottom: 20px;
        }

        .logout-btn {
            background-color: #DC2626;
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 6px;
            cursor: pointer;
            width: 100%;
            margin-top: 20px;
            font-weight: 600;
        }

        .logout-btn:hover {
            background-color: #991B1B;
        }

        @media (max-width: 768px) {
            .dashboard-container {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 768px) {
            .dashboard-container { grid-template-columns: 1fr; }
            .admin-nav { display: flex; flex-wrap: wrap; align-items: center; gap: 6px; padding: 14px; }
            .admin-nav h4 { flex: 1 0 100%; margin: 0 0 8px; }
            .admin-nav a { flex: 1 1 auto; margin: 0; text-align: center; padding: 9px 10px; }
            .admin-nav .logout-btn { width: auto; margin: 0; }
            .dashboard-content { min-width: 0; padding: 20px 14px; }
            .page-title { font-size: 23px; margin-bottom: 20px; }
            .products-table, .orders-table, .users-table, .categories-table { overflow-x: auto; }
            .products-table table, .orders-table table, .users-table table, .categories-table table { min-width: 620px; }
            .modal-content { width: calc(100% - 24px); max-height: calc(100vh - 24px); overflow-y: auto; }
        }
        @media (max-width: 420px) {
            .admin-nav a { flex: 1 1 calc(50% - 6px); }
            .dashboard-content { padding-inline: 12px; }
            .stat-card, .stat-box { padding: 16px; }
        }
    </style>
</head>
<body>

<%
    Admin admin = (Admin) session.getAttribute("adminObj");
    if (admin == null) {
        response.sendRedirect("admin_login.jsp?error=Please login first");
        return;
    }

    ProductDAO prodDao = new ProductDAO();
    CategoryDAO catDao = new CategoryDAO();
    List<Product> products = prodDao.getAllProducts();
    List<Category> categories = catDao.getAllCategories();
%>

<div class="dashboard-container">
    <!-- Sidebar -->
    <div class="admin-nav">
        <h4><i class="fas fa-shield-alt"></i> Admin</h4>
        <a href="admin_dashboard.jsp"><i class="fas fa-chart-line"></i> Dashboard</a>
        <a href="admin_products.jsp" style="background-color: #2563EB;"><i class="fas fa-box"></i> Products</a>
        <a href="admin_categories.jsp"><i class="fas fa-tags"></i> Categories</a>
        <a href="admin_orders.jsp"><i class="fas fa-receipt"></i> Orders</a>
        <a href="admin_users.jsp"><i class="fas fa-users"></i> Users</a>
        <a href="AdminContactServlet"><i class="fas fa-envelope"></i> Messages</a>
        <a href="AdminLogoutServlet" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</a>
    </div>

    <!-- Main Content -->
    <div class="dashboard-content">
        <div class="page-title">
            <span><i class="fas fa-box"></i> Manage Products</span>
            <button class="btn-add-new" onclick="openAddModal()"><i class="fas fa-plus"></i> Add Product</button>
        </div>

        <%
            String success = request.getParameter("success");
            String error = request.getParameter("error");
            if (success != null) {
        %>
            <div class="alert alert-success"><%= success %></div>
        <%
            }
            if (error != null) {
        %>
            <div class="alert alert-danger"><%= error %></div>
        <%
            }
        %>

        <div class="products-table">
            <table class="table table-hover">
                <thead>
                    <tr>
                        <th>Image</th>
                        <th>Name</th>
                        <th>Category</th>
                        <th>Price</th>
                        <th>Stock</th>
                        <th>Rating</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (products != null && !products.isEmpty()) {
                            for (Product product : products) {
                    %>
                        <tr>
                            <td><img src="<%= product.getProductImage() %>" alt="<%= product.getProductName() %>" class="product-img"></td>
                            <td><strong><%= product.getProductName() %></strong></td>
                            <td><%= product.getCategoryName() %></td>
                            <td>₹<%= String.format("%.2f", product.getProductPrice()) %></td>
                            <td><%= product.getStock() %></td>
                            <td><%= product.getRating() %> ⭐</td>
                            <td>
                                <button class="btn-edit" onclick="openEditModal(<%= product.getProductId() %>, '<%= product.getProductName() %>', '<%= product.getProductDesc() %>', <%= product.getProductPrice() %>, '<%= product.getProductImage() %>', <%= product.getCategoryId() %>, <%= product.getStock() %>, <%= product.getRating() %>)">
                                    <i class="fas fa-edit"></i> Edit
                                </button>
                                <button class="btn-delete" onclick="deleteProduct(<%= product.getProductId() %>)">
                                    <i class="fas fa-trash"></i> Delete
                                </button>
                            </td>
                        </tr>
                    <%
                            }
                        } else {
                    %>
                        <tr>
                            <td colspan="7" style="text-align: center; padding: 20px;">No products found</td>
                        </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Add/Edit Modal -->
<div id="productModal" class="modal">
    <div class="modal-content">
        <span class="modal-close" onclick="closeModal()">&times;</span>
        <h5 id="modalTitle">Add New Product</h5>

        <form id="productForm" action="AddProductServlet" method="post">
            <input type="hidden" id="productId" name="productId">

            <div class="mb-3">
                <label class="form-label">Product Name</label>
                <input type="text" id="productName" name="productName" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Description</label>
                <textarea id="productDesc" name="productDesc" class="form-control" rows="3" required></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Price</label>
                <input type="number" id="productPrice" name="productPrice" class="form-control" step="0.01" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Image URL</label>
                <input type="text" id="productImage" name="productImage" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Category</label>
                <select id="categoryId" name="categoryId" class="form-control" required>
                    <option value="">Select Category</option>
                    <%
                        for (Category cat : categories) {
                    %>
                        <option value="<%= cat.getCategoryId() %>"><%= cat.getCategoryName() %></option>
                    <%
                        }
                    %>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Stock</label>
                <input type="number" id="stock" name="stock" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Rating</label>
                <input type="number" id="rating" name="rating" class="form-control" step="0.1" min="0" max="5" required>
            </div>

            <button type="submit" class="btn-submit">Save Product</button>
        </form>
    </div>
</div>

<script>
    function openAddModal() {
        document.getElementById('modalTitle').innerText = 'Add New Product';
        document.getElementById('productForm').action = 'AddProductServlet';
        document.getElementById('productId').value = '';
        document.getElementById('productName').value = '';
        document.getElementById('productDesc').value = '';
        document.getElementById('productPrice').value = '';
        document.getElementById('productImage').value = '';
        document.getElementById('categoryId').value = '';
        document.getElementById('stock').value = '';
        document.getElementById('rating').value = '';
        document.getElementById('productModal').classList.add('show');
    }

    function openEditModal(id, name, desc, price, image, catId, stock, rating) {
        document.getElementById('modalTitle').innerText = 'Edit Product';
        document.getElementById('productForm').action = 'UpdateProductServlet';
        document.getElementById('productId').value = id;
        document.getElementById('productName').value = name;
        document.getElementById('productDesc').value = desc;
        document.getElementById('productPrice').value = price;
        document.getElementById('productImage').value = image;
        document.getElementById('categoryId').value = catId;
        document.getElementById('stock').value = stock;
        document.getElementById('rating').value = rating;
        document.getElementById('productModal').classList.add('show');
    }

    function closeModal() {
        document.getElementById('productModal').classList.remove('show');
    }

    function deleteProduct(id) {
        if (confirm('Are you sure you want to delete this product?')) {
            window.location.href = 'DeleteProductServlet?productId=' + id;
        }
    }

    window.onclick = function(event) {
        var modal = document.getElementById('productModal');
        if (event.target == modal) {
            modal.classList.remove('show');
        }
    }
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="assets/js/theme.js" defer></script></body>
</html>
