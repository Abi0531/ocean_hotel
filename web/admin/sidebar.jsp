<%-- Document : sidebar Description: Left sidebar navigation for the admin portal --%>
    <%@page contentType="text/html" pageEncoding="UTF-8" %>
        <% String uri=request.getRequestURI(); if (uri==null) uri="" ; String dashActive=(uri.endsWith("dashboard.jsp")
            || uri.contains("DashboardController")) ? "active" : "" ; String roomsActive=uri.endsWith("rooms.jsp")
            ? "active" : "" ; String roomTypesActive=uri.endsWith("room_types.jsp") ? "active" : "" ; String
            resActive=uri.endsWith("reservation.jsp") ? "active" : "" ; String bookingActive=uri.endsWith("booking.jsp")
            ? "active" : "" ; String customersActive=uri.endsWith("customers.jsp") ? "active" : "" ; String
            scannerActive=uri.endsWith("scanner.jsp") ? "active" : "" ; String staffActive=uri.endsWith("staff.jsp")
            ? "active" : "" ; String messagesActive=uri.endsWith("messages.jsp") ? "active" : "" ; String
            helpActive=uri.endsWith("help.jsp") ? "active" : "" ; String settingsActive=uri.endsWith("settings.jsp")
            ? "active" : "" ; %>
            <aside class="sidebar">
                <div class="sidebar-header">
                    <h2>Ocean<span>View</span> Admin</h2>
                </div>

                <div class="sidebar-menu">
                    <ul>
                        <li>
                            <a href="${pageContext.request.contextPath}/DashboardController" class="<%= dashActive %>">
                                <i class="fas fa-tachometer-alt"></i> Dashboard
                            </a>
                        </li>
                        <li>
                            <a href="${pageContext.request.contextPath}/admin/rooms.jsp" class="<%= roomsActive %>">
                                <i class="fas fa-bed"></i> Room Management
                            </a>
                        </li>
                        <li>
                            <a href="${pageContext.request.contextPath}/admin/room_types.jsp"
                                class="<%= roomTypesActive %>">
                                <i class="fas fa-layer-group"></i> Room Types
                            </a>
                        </li>
                        <li>
                            <a href="reservation.jsp" class="<%= resActive %>">
                                <i class="fas fa-calendar-alt"></i> Reservations
                            </a>
                        </li>
                        <li>
                            <a href="booking.jsp" class="<%= bookingActive %>">
                                <i class="fas fa-calendar-check"></i> Bookings
                            </a>
                        </li>
                        <li>
                            <a href="scanner.jsp" class="<%= scannerActive %>">
                                <i class="fas fa-qrcode"></i> Scan QR Check-in
                            </a>
                        </li>
                        <li>
                            <a href="customers.jsp" class="<%= customersActive %>">
                                <i class="fas fa-users"></i> Customers
                            </a>
                        </li>
                        <li>
                            <a href="staff.jsp" class="<%= staffActive %>">
                                <i class="fas fa-user-tie"></i> Staff Directory
                            </a>
                        </li>
                        <li>
                            <a href="messages.jsp" class="<%= messagesActive %>">
                                <i class="fas fa-envelope"></i> Contact Messages
                            </a>
                        </li>
                        <li>
                            <a href="help.jsp" class="<%= helpActive %>">
                                <i class="fas fa-question-circle"></i> Help & Support
                            </a>
                        </li>
                        <li>
                            <a href="#" class="<%= settingsActive %>">
                                <i class="fas fa-cog"></i> Settings
                            </a>
                        </li>
                    </ul>
                </div>

                <div class="sidebar-footer">
                    &copy; 2026 Ocean View Resort
                </div>
            </aside>