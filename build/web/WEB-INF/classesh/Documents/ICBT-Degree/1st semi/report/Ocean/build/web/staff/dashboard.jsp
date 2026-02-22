<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Staff" %>
<%
    // Check if user is logged in
    Staff loggedInStaff = (Staff) session.getAttribute("loggedInStaff");
    if (loggedInStaff == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Staff Dashboard - Ocean</title>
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
            background: #34495e;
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
        
        .tasks-panel {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .tasks-panel h2 {
            color: #2c3e50;
            margin-bottom: 20px;
        }
        
        .task-list {
            list-style: none;
        }
        
        .task-item {
            padding: 15px;
            border-bottom: 1px solid #ecf0f1;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .task-item:last-child {
            border-bottom: none;
        }
        
        .task-title {
            color: #34495e;
            font-weight: 500;
        }
        
        .task-status {
            background: #f39c12;
            color: white;
            padding: 5px 10px;
            border-radius: 3px;
            font-size: 12px;
        }
        
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 15px;
            margin-top: 30px;
        }
        
        .action-btn {
            background: #3498db;
            color: white;
            padding: 12px;
            text-align: center;
            text-decoration: none;
            border-radius: 5px;
            transition: background 0.3s;
        }
        
        .action-btn:hover {
            background: #2980b9;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <div class="logo">Ocean Staff Portal</div>
        <div class="user-info">
            <span>Welcome, <%= loggedInStaff.getFullName() %></span>
            <a href="../LogoutServlet" class="logout-btn">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <h1>Staff Dashboard</h1>
        
        <div class="welcome-card">
            <h2>Welcome back, <%= loggedInStaff.getFullName() %>!</h2>
            <p>You are logged in as a staff member.</p>
        </div>
        
        <div class="stats-grid">
            <div class="stat-card">
                <h3>Pending Tasks</h3>
                <div class="number">5</div>
            </div>
            <div class="stat-card">
                <h3>Completed</h3>
                <div class="number">12</div>
            </div>
            <div class="stat-card">
                <h3>In Progress</h3>
                <div class="number">3</div>
            </div>
            <div class="stat-card">
                <h3>Deadline</h3>
                <div class="number">2 days</div>
            </div>
        </div>
        
        <div class="tasks-panel">
            <h2>Your Tasks</h2>
            <ul class="task-list">
                <li class="task-item">
                    <span class="task-title">Complete monthly report</span>
                    <span class="task-status">In Progress</span>
                </li>
                <li class="task-item">
                    <span class="task-title">Update customer information</span>
                    <span class="task-status">Pending</span>
                </li>
                <li class="task-item">
                    <span class="task-title">Review documents</span>
                    <span class="task-status">Completed</span>
                </li>
                <li class="task-item">
                    <span class="task-title">Team meeting</span>
                    <span class="task-status">Today 2PM</span>
                </li>
            </ul>
            
            <div class="quick-actions">
                <a href="#" class="action-btn">View All Tasks</a>
                <a href="#" class="action-btn">Create Report</a>
                <a href="#" class="action-btn">My Profile</a>
            </div>
        </div>
    </div>
</body>
</html>