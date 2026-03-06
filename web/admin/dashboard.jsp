<%-- Document : dashboard.jsp Description: Main Dashboard for Ocean View Resort Admin Portal --%>
    <%@page contentType="text/html" pageEncoding="UTF-8" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Admin Dashboard | Ocean View Resort</title>

            <!-- Link to the newly generated admin.css -->
            <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/css/admin.css">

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
                                <h1 class="page-title">Dashboard Overview</h1>
                                <div class="breadcrumb">
                                    <a href="dashboard.jsp">Home</a> / Dashboard
                                </div>
                            </div>

                            <!-- Welcome Alert -->
                            <div class="panel" style="border-left: 4px solid var(--admin-primary);">
                                <div class="panel-body">
                                    <h2 style="font-size: 1.2rem; color: var(--admin-secondary); margin-bottom: 5px;">
                                        Welcome back, ${sessionScope.loggedInStaff != null ?
                                        sessionScope.loggedInStaff.name : 'Administrator'}!</h2>
                                    <p style="color: var(--admin-text-light);">Here's what is happening with your hotel
                                        today.</p>
                                </div>
                            </div>

                            <!-- Dashboard Widget Grid -->
                            <div class="dashboard-grid">

                                <div class="stat-card">
                                    <div class="stat-icon primary">
                                        <i class="fas fa-bed"></i>
                                    </div>
                                    <div class="stat-details">
                                        <h3>24</h3>
                                        <p>Available Rooms</p>
                                    </div>
                                </div>

                                <div class="stat-card">
                                    <div class="stat-icon success">
                                        <i class="fas fa-calendar-check"></i>
                                    </div>
                                    <div class="stat-details">
                                        <h3>15</h3>
                                        <p>Today's Bookings</p>
                                    </div>
                                </div>

                                <div class="stat-card">
                                    <div class="stat-icon warning">
                                        <i class="fas fa-users"></i>
                                    </div>
                                    <div class="stat-details">
                                        <h3>186</h3>
                                        <p>Total Customers</p>
                                    </div>
                                </div>

                                <div class="stat-card">
                                    <div class="stat-icon danger">
                                        <i class="fas fa-envelope"></i>
                                    </div>
                                    <div class="stat-details">
                                        <h3>8</h3>
                                        <p>New Messages</p>
                                    </div>
                                </div>

                            </div>

                            <!-- Recent Activity Panel -->
                            <div class="panel">
                                <div class="panel-header">
                                    <span class="panel-title"><i class="fas fa-clock"></i> Recent Activity</span>
                                    <button
                                        style="padding: 5px 10px; background: none; border: 1px solid var(--admin-border); border-radius: 4px; cursor: pointer;">View
                                        All</button>
                                </div>
                                <div class="panel-body" style="padding: 0;">
                                    <table style="width: 100%; border-collapse: collapse; text-align: left;">
                                        <thead>
                                            <tr style="border-bottom: 2px solid var(--admin-border);">
                                                <th style="padding: 15px 25px;">Action</th>
                                                <th style="padding: 15px 25px;">User</th>
                                                <th style="padding: 15px 25px;">Date & Time</th>
                                                <th style="padding: 15px 25px;">Status</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <!-- Mock Data -->
                                            <tr style="border-bottom: 1px solid var(--admin-border);">
                                                <td style="padding: 15px 25px;">New Booking #10432</td>
                                                <td style="padding: 15px 25px;">John Smith</td>
                                                <td style="padding: 15px 25px;">Just now</td>
                                                <td style="padding: 15px 25px;"><span
                                                        style="padding: 4px 10px; border-radius: 50px; background-color: rgba(76, 175, 80, 0.1); color: var(--admin-success); font-weight: bold; font-size: 0.8rem;">Confirmed</span>
                                                </td>
                                            </tr>
                                            <tr style="border-bottom: 1px solid var(--admin-border);">
                                                <td style="padding: 15px 25px;">Contact Msg Received</td>
                                                <td style="padding: 15px 25px;">Sarah Davis</td>
                                                <td style="padding: 15px 25px;">1 hour ago</td>
                                                <td style="padding: 15px 25px;"><span
                                                        style="padding: 4px 10px; border-radius: 50px; background-color: rgba(255, 152, 0, 0.1); color: var(--admin-warning); font-weight: bold; font-size: 0.8rem;">Pending</span>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="padding: 15px 25px;">Room 204 Checkout</td>
                                                <td style="padding: 15px 25px;">Mike Johnson</td>
                                                <td style="padding: 15px 25px;">3 hours ago</td>
                                                <td style="padding: 15px 25px;"><span
                                                        style="padding: 4px 10px; border-radius: 50px; background-color: rgba(30, 136, 229, 0.1); color: var(--admin-primary); font-weight: bold; font-size: 0.8rem;">Completed</span>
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