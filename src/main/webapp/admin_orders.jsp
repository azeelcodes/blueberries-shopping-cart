<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.blueberries.model.Admin" %>
<%@ page import="com.blueberries.model.Order" %>
<%@ page import="com.blueberries.dao.OrderDAO" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head><script>(function(){try{var t=localStorage.getItem("blueberries-theme")==="dark"?"dark":"light";document.documentElement.dataset.theme=t;document.documentElement.setAttribute("data-bs-theme",t)}catch(e){}})();</script>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Manage Orders | Blueberries Admin</title>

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

        .orders-table {
            background: white;
            border-radius: 12px;
            border: 1px solid #E5E7EB;
            overflow: hidden;
        }

        .orders-table table {
            margin-bottom: 0;
        }

        .orders-table th {
            background-color: #F9FAFB;
            border-bottom: 2px solid #E5E7EB;
            font-weight: 600;
        }

        .orders-table td {
            vertical-align: middle;
            padding: 15px;
            font-size: 14px;
        }

        .status-badge {
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
        }

        .status-pending {
            background-color: #FEF3C7;
            color: #92400E;
        }

        .status-shipped {
            background-color: #DBEAFE;
            color: #0C4A6E;
        }

        .status-delivered {
            background-color: #DCFCE7;
            color: #166534;
        }

        .stat-box {
            background: white;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
        }

        .stat-value {
            font-size: 32px;
            font-weight: 700;
            color: #2563EB;
        }

        .stat-label {
            color: #4B5563;
            margin-top: 5px;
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

    OrderDAO orderDao = new OrderDAO();
    List<Order> orders = orderDao.getAllOrders();
%>

<div class="dashboard-container">
    <!-- Sidebar -->
    <div class="admin-nav">
        <h4><i class="fas fa-shield-alt"></i> Admin</h4>
        <a href="admin_dashboard.jsp"><i class="fas fa-chart-line"></i> Dashboard</a>
        <a href="admin_products.jsp"><i class="fas fa-box"></i> Products</a>
        <a href="admin_categories.jsp"><i class="fas fa-tags"></i> Categories</a>
        <a href="admin_orders.jsp" style="background-color: #2563EB;"><i class="fas fa-receipt"></i> Orders</a>
        <a href="admin_users.jsp"><i class="fas fa-users"></i> Users</a>
        <a href="AdminContactServlet"><i class="fas fa-envelope"></i> Messages</a>
        <a href="AdminLogoutServlet" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</a>
    </div>

    <!-- Main Content -->
    <div class="dashboard-content">
        <div class="page-title">
            <i class="fas fa-receipt"></i> View All Orders
        </div>

        <!-- Statistics -->
        <div class="stat-box">
            <div class="stat-value"><%= orders != null ? orders.size() : 0 %></div>
            <div class="stat-label">Total Orders</div>
        </div>

        <!-- Orders Table -->
        <div class="orders-table">
            <table class="table table-hover">
                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Customer Name</th>
                        <th>Email</th>
                        <th>Order Date</th>
                        <th>Total Amount</th>
                        <th>Order Status</th>
                        <th>Payment Status</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (orders != null && !orders.isEmpty()) {
                            for (Order order : orders) {
                    %>
                        <tr>
                            <td><strong>#<%= order.getOrderId() %></strong></td>
                            <td><%= order.getUserName() %></td>
                            <td><%= order.getUserEmail() %></td>
                            <td><%= order.getOrderDate() %></td>
                            <td>₹<%= String.format("%.2f", order.getTotalAmount()) %></td>
                            <td>
                                <span class="status-badge status-<%= order.getOrderStatus().toLowerCase() %>">
                                    <%= order.getOrderStatus() %>
                                </span>
                            </td>
                            <td>
                                <span class="status-badge status-<%= order.getPaymentStatus().toLowerCase() %>">
                                    <%= order.getPaymentStatus() %>
                                </span>
                            </td>
                        </tr>
                    <%
                            }
                        } else {
                    %>
                        <tr>
                            <td colspan="7" style="text-align: center; padding: 20px; color: #4B5563;">
                                <i class="fas fa-info-circle"></i> No orders yet
                            </td>
                        </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="assets/js/theme.js" defer></script></body>
</html>
