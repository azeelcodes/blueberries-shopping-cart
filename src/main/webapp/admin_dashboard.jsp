<%--
    Document   : admin_dashboard
    Created on : 13-Dec-2025, 11:59:08 pm
    Author     : abdul
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.blueberries.model.Admin" %>
<%@ page import="com.blueberries.dao.ProductDAO" %>
<%@ page import="com.blueberries.dao.CategoryDAO" %>
<%@ page import="com.blueberries.dao.UserDAO" %>
<%@ page import="com.blueberries.dao.OrderDAO" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head><script>(function(){try{var t=localStorage.getItem("blueberries-theme")==="dark"?"dark":"light";document.documentElement.dataset.theme=t;document.documentElement.setAttribute("data-bs-theme",t)}catch(e){}})();</script>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin Dashboard | Blueberries</title>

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
        }

        .stat-card {
            background: white;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            padding: 24px;
            text-align: center;
            margin-bottom: 20px;
        }

        .stat-icon {
            font-size: 32px;
            color: #2563EB;
            margin-bottom: 10px;
        }

        .stat-value {
            font-size: 28px;
            font-weight: 700;
            color: #111827;
        }

        .stat-label {
            color: #4B5563;
            font-size: 14px;
            margin-top: 5px;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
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

            .admin-nav {
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .admin-nav-links {
                display: none;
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
%>

<div class="dashboard-container">
    <!-- Sidebar -->
    <div class="admin-nav">
        <h4><i class="fas fa-shield-alt"></i> Admin</h4>
        <a href="admin_dashboard.jsp"><i class="fas fa-chart-line"></i> Dashboard</a>
        <a href="admin_products.jsp"><i class="fas fa-box"></i> Products</a>
        <a href="admin_categories.jsp"><i class="fas fa-tags"></i> Categories</a>
        <a href="admin_orders.jsp"><i class="fas fa-receipt"></i> Orders</a>
        <a href="admin_users.jsp"><i class="fas fa-users"></i> Users</a>
        <a href="AdminContactServlet"><i class="fas fa-envelope"></i> Messages</a>
        <a href="AdminLogoutServlet" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</a>
    </div>

    <!-- Main Content -->
    <div class="dashboard-content">
        <div class="page-title">
            <i class="fas fa-chart-line"></i> Dashboard
        </div>

        <p style="color: #4B5563; margin-bottom: 30px;">
            Welcome, <strong><%= admin.getAdminName() %></strong>! Here's your admin overview.
        </p>

        <!-- Statistics -->
        <div class="stats-grid">
            <%
                ProductDAO prodDao = new ProductDAO();
                CategoryDAO catDao = new CategoryDAO();
                int productCount = prodDao.getAllProducts().size();
                int categoryCount = catDao.getAllCategories().size();
            %>

            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-box"></i></div>
                <div class="stat-value"><%= productCount %></div>
                <div class="stat-label">Total Products</div>
            </div>

            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-tags"></i></div>
                <div class="stat-value"><%= categoryCount %></div>
                <div class="stat-label">Categories</div>
            </div>

            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-receipt"></i></div>
                <div class="stat-value">Orders</div>
                <div class="stat-label">View Orders</div>
            </div>

            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-users"></i></div>
                <div class="stat-value">Users</div>
                <div class="stat-label">Manage Users</div>
            </div>
        </div>

        <div style="background: white; border: 1px solid #E5E7EB; border-radius: 12px; padding: 24px;">
            <h5 style="font-weight: 600; margin-bottom: 15px;">Quick Actions</h5>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 15px;">
                <a href="admin_products.jsp" style="display: block; background: #2563EB; color: white; padding: 15px; border-radius: 8px; text-decoration: none; text-align: center; font-weight: 600;">
                    <i class="fas fa-plus"></i> Add Product
                </a>
                <a href="admin_categories.jsp" style="display: block; background: #2563EB; color: white; padding: 15px; border-radius: 8px; text-decoration: none; text-align: center; font-weight: 600;">
                    <i class="fas fa-plus"></i> Add Category
                </a>
                <a href="admin_orders.jsp" style="display: block; background: #2563EB; color: white; padding: 15px; border-radius: 8px; text-decoration: none; text-align: center; font-weight: 600;">
                    <i class="fas fa-eye"></i> View Orders
                </a>
                <a href="admin_users.jsp" style="display: block; background: #2563EB; color: white; padding: 15px; border-radius: 8px; text-decoration: none; text-align: center; font-weight: 600;">
                    <i class="fas fa-eye"></i> View Users
                </a>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="assets/js/theme.js" defer></script></body>
</html>
