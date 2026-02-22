<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Staff" %>
<%
    // Check if user is logged in and is admin
    Staff loggedInStaff = (Staff) session.getAttribute("loggedInStaff");
    if (loggedInStaff == null || loggedInStaff.getRoleId() != 1) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Ocean</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: #f0f2f5;
        }
        
        .navbar {
            background: #2c3e50;
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .logo {
            font-size: 24px;
            font-weight: bold;
            color: #fff;
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .user-info span {
            color: #ecf0f1;
        }
        
        .logout-btn {
            background: #e74c3c;
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-size: 14px;
        }
        
        .logout-btn:hover {
            background: #c0392b;
        }
        
        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }
        
        h1 {
            color: #2c3e50;
            margin-bottom: 30px;
        }
        
        .welcome-card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .stat-card h3 {
            color: #7f8c8d;
            font-size: 14px;
            margin-bottom: 10px;
        }
        
        .stat-card .number {
            color: #2c3e50;
            font-size: 28px;
            font-weight: bold;
        }
        
        .admin-panel {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .admin-panel h2 {
            color: #2c3e50;
            margin-bottom: 20px;
        }
        
        .admin-links {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
        }
        
        .admin-link {
            background: #3498db;
            color: white;
            padding: 15px;
            text-align: center;
            text-decoration: none;
            border-radius: 5px;
            transition: background 0.3s;
        }
        
        .admin-link:hover {
            background: #2980b9;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <div class="logo">Ocean Admin</div>
        <div class="user-info">
            <span>Welcome, <%= loggedInStaff.getFullName() %> (Admin)</span>
            <a href="../LogoutServlet" class="logout-btn">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <h1>Admin Dashboard</h1>
        
        <div class="welcome-card">
            <h2>Welcome back, <%= loggedInStaff.getFullName() %>!</h2>
            <p>You have full administrative access to manage the system.</p>
        </div>
        
        <div class="stats-grid">
            <div class="stat-card">
                <h3>Total Staff</h3>
                <div class="number">25</div>
            </div>
            <div class="stat-card">
                <h3>Active Users</h3>
                <div class="number">18</div>
            </div>
            <div class="stat-card">
                <h3>Reports</h3>
                <div class="number">12</div>
            </div>
            <div class="stat-card">
                <h3>System Status</h3>
                <div class="number">Online</div>
            </div>
        </div>
        
        <div class="admin-panel">
            <h2>Admin Controls</h2>
            <div class="admin-links">
                <a href="../StaffController?action=list" class="admin-link">Manage Staff</a>
                <a href="#" class="admin-link">User Reports</a>
                <a href="#" class="admin-link">System Settings</a>
                <a href="#" class="admin-link">View Logs</a>
            </div>
        </div>
    </div>
</body>
</html>