<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="model.Staff" %>
        <% /* Check if user is logged in */ Staff loggedInStaff=(Staff) session.getAttribute("loggedInStaff"); if
            (loggedInStaff==null) { response.sendRedirect("../login.jsp"); return; } %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Staff Dashboard | Ocean View Resort</title>

                <!-- Link to staff portal CSS -->
                <link rel="stylesheet" href="${pageContext.request.contextPath}/staff/css/staff.css">

                <!-- Font Awesome for Icons -->
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
            </head>

            <body>

                <!-- SIDEBAR INCLUDE -->
                <%@ include file="sidebar.jsp" %>

                    <!-- MAIN WRAPPER -->
                    <div class="main-wrapper">

                        <!-- TOP NAV INCLUDE -->
                        <%@ include file="nav.jsp" %>

                            <!-- CONTENT AREA -->
                            <main class="content-area">

                                <div class="page-header">
                                    <h1 class="page-title">Staff Dashboard</h1>
                                    <div class="breadcrumb">
                                        <a href="dashboard.jsp">Home</a> / Dashboard
                                    </div>
                                </div>

                                <!-- Welcome Alert -->
                                <div class="panel" style="border-left: 4px solid var(--staff-primary);">
                                    <div class="panel-body">
                                        <h2
                                            style="font-size: 1.2rem; color: var(--staff-secondary); margin-bottom: 5px;">
                                            Welcome back, <%= loggedInStaff.getName() %>!</h2>
                                        <p style="color: var(--staff-text-light);">You are logged in as a staff member.
                                            Here is your overview for today.</p>
                                    </div>
                                </div>

                                <!-- Dashboard Widget Grid -->
                                <div class="dashboard-grid">
                                    <div class="stat-card">
                                        <div class="stat-icon primary">
                                            <i class="fas fa-tasks"></i>
                                        </div>
                                        <div class="stat-details">
                                            <h3>5</h3>
                                            <p>Pending Tasks</p>
                                        </div>
                                    </div>

                                    <div class="stat-card">
                                        <div class="stat-icon success">
                                            <i class="fas fa-check-circle"></i>
                                        </div>
                                        <div class="stat-details">
                                            <h3>12</h3>
                                            <p>Completed Tasks</p>
                                        </div>
                                    </div>

                                    <div class="stat-card">
                                        <div class="stat-icon warning">
                                            <i class="fas fa-spinner"></i>
                                        </div>
                                        <div class="stat-details">
                                            <h3>3</h3>
                                            <p>In Progress</p>
                                        </div>
                                    </div>

                                    <div class="stat-card">
                                        <div class="stat-icon danger">
                                            <i class="fas fa-clock"></i>
                                        </div>
                                        <div class="stat-details">
                                            <h3>2 Days</h3>
                                            <p>Next Deadline</p>
                                        </div>
                                    </div>
                                </div>

                                <div class="panel">
                                    <div class="panel-header">
                                        <span class="panel-title"><i class="fas fa-list-ul"></i> Your Assigned
                                            Tasks</span>
                                        <button
                                            style="padding: 5px 10px; background: none; border: 1px solid var(--staff-border); border-radius: 4px; cursor: pointer;">View
                                            All</button>
                                    </div>
                                    <div class="panel-body" style="padding: 0;">
                                        <table style="width: 100%; border-collapse: collapse; text-align: left;">
                                            <thead>
                                                <tr style="border-bottom: 2px solid var(--staff-border);">
                                                    <th style="padding: 15px 25px;">Task Title</th>
                                                    <th style="padding: 15px 25px;">Deadline</th>
                                                    <th style="padding: 15px 25px;">Priority</th>
                                                    <th style="padding: 15px 25px;">Status</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr style="border-bottom: 1px solid var(--staff-border);">
                                                    <td style="padding: 15px 25px;">Complete monthly report</td>
                                                    <td style="padding: 15px 25px;">Tomorrow</td>
                                                    <td style="padding: 15px 25px;">High</td>
                                                    <td style="padding: 15px 25px;"><span
                                                            style="padding: 4px 10px; border-radius: 50px; background-color: rgba(243, 156, 18, 0.1); color: var(--staff-warning); font-weight: bold; font-size: 0.8rem;">In
                                                            Progress</span></td>
                                                </tr>
                                                <tr style="border-bottom: 1px solid var(--staff-border);">
                                                    <td style="padding: 15px 25px;">Update customer information</td>
                                                    <td style="padding: 15px 25px;">Next Monday</td>
                                                    <td style="padding: 15px 25px;">Medium</td>
                                                    <td style="padding: 15px 25px;"><span
                                                            style="padding: 4px 10px; border-radius: 50px; background-color: rgba(231, 76, 60, 0.1); color: var(--staff-danger); font-weight: bold; font-size: 0.8rem;">Pending</span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td style="padding: 15px 25px;">Review documents</td>
                                                    <td style="padding: 15px 25px;">Yesterday</td>
                                                    <td style="padding: 15px 25px;">Low</td>
                                                    <td style="padding: 15px 25px;"><span
                                                            style="padding: 4px 10px; border-radius: 50px; background-color: rgba(46, 204, 113, 0.1); color: var(--staff-success); font-weight: bold; font-size: 0.8rem;">Completed</span>
                                                    </td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>

                            </main>

                            <!-- FOOTER INCLUDE -->
                            <%@ include file="footer.jsp" %>

                    </div>

            </body>

            </html>