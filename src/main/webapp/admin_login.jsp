<%--
    Document   : admin_login
    Created on : 13-Dec-2025, 11:58:01 pm
    Author     : abdul
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head><script>(function(){try{var t=localStorage.getItem("blueberries-theme")==="dark"?"dark":"light";document.documentElement.dataset.theme=t;document.documentElement.setAttribute("data-bs-theme",t)}catch(e){}})();</script>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin Login | Blueberries</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500&family=Poppins:wght@600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">

    <style>
        body {
            background: linear-gradient(135deg, #111827 0%, #1F2933 100%);
            min-height: 100vh;
        }

        .auth-container {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .auth-card {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            padding: 40px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.15);
            width: 100%;
            max-width: 400px;
        }

        .auth-title {
            font-family: 'Poppins', sans-serif;
            font-size: 24px;
            font-weight: 700;
            color: #111827;
            text-align: center;
            margin-bottom: 10px;
        }

        .auth-subtitle {
            text-align: center;
            color: #4B5563;
            font-size: 14px;
            margin-bottom: 30px;
        }

        .form-label {
            font-weight: 600;
            color: #111827;
            margin-bottom: 8px;
        }

        .form-control {
            border-radius: 8px;
            border: 1px solid #E5E7EB;
            padding: 10px 12px;
            margin-bottom: 15px;
        }

        .btn-login {
            background-color: #111827;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 12px;
            font-weight: 600;
            width: 100%;
            margin-top: 10px;
        }

        .btn-login:hover {
            background-color: #1F2933;
        }

        .alert {
            border-radius: 8px;
            border: none;
            margin-bottom: 20px;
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

<div class="auth-container">
    <div class="auth-card">
        <h2 class="auth-title">Blueberries Admin</h2>
        <p class="auth-subtitle">Admin Portal Login</p>

        <%
            String error = request.getParameter("error");
            if (error != null && error.equals("1")) {
        %>
            <div class="alert alert-danger alert-dismissible fade show">
                <strong>Login Failed!</strong> Invalid email or password.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <%
            }
        %>

        <form action="AdminLoginServlet" method="post">
            <div class="mb-3">
                <label class="form-label">Admin Email</label>
                <input type="email" name="email" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" required>
            </div>

            <button type="submit" class="btn-login">Login to Admin Panel</button>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="assets/js/theme.js" defer></script></body>
</html>
