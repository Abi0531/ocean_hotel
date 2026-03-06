<%-- Document : sidebar Description: Left sidebar navigation for the staff portal --%>
    <%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
        <% String uri=request.getRequestURI(); if (uri==null) uri="" ; /* Check which page is currently active */ String
            dashActive=(uri.endsWith("dashboard.jsp")) ? "active" : "" ; String
            resActive=(uri.endsWith("reservation.jsp")) ? "active" : "" ; String
            bookingActive=(uri.endsWith("booking.jsp")) ? "active" : "" ; String
            scannerActive=(uri.endsWith("scanner.jsp")) ? "active" : "" ; String billActive=(uri.endsWith("bill.jsp"))
            ? "active" : "" ; String helpActive=(uri.endsWith("help.jsp")) ? "active" : "" ; %>
            <aside class="sidebar">
                <div class="sidebar-header">
                    <h2>Ocean<span>View</span> Staff</h2>
                </div>

                <div class="sidebar-menu">
                    <ul>
                        <li>
                            <a href="${pageContext.request.contextPath}/staff/dashboard.jsp" class="<%= dashActive %>">
                                <i class="fas fa-tachometer-alt"></i> Dashboard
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
                            <a href="help.jsp" class="<%= helpActive %>">
                                <i class="fas fa-question-circle"></i> Help & Support
                            </a>
                        </li>
                    </ul>
                </div>

                <div class="sidebar-footer">
                    &copy; <%= new java.util.Date().getYear() + 1900 %> Ocean View Staff Portal
                </div>
            </aside>