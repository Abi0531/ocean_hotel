<%-- nav.jsp - Ocean View Resort Navigation Bar --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

        <link rel="stylesheet" href="${pageContext.request.contextPath}/User/css/nav.css">

        <nav class="navbar">
            <div class="nav-container">
                <div class="logo">
                    <span class="logo-icon">&#127754;</span>
                    <h1>Ocean View Resort</h1>
                </div>

                <% String uri=request.getRequestURI(); String isHome=uri.contains("home.jsp") ? "active" : "" ; String
                    isRooms=uri.contains("rooms.jsp") ? "active" : "" ; String isFac=uri.contains("facilities.jsp")
                    ? "active" : "" ; String isGal=uri.contains("gallery.jsp") ? "active" : "" ; String
                    isAbt=uri.contains("about.jsp") ? "active" : "" ; String isCon=uri.contains("contact.jsp")
                    ? "active" : "" ; %>

                    <ul class="nav-menu" id="navMenu">
                        <li><a href="home.jsp" class="<%= isHome %>">Home</a></li>
                        <li><a href="rooms.jsp" class="<%= isRooms %>">Rooms</a></li>
                        <li><a href="facilities.jsp" class="<%= isFac %>">Facilities</a></li>
                        <li><a href="gallery.jsp" class="<%= isGal %>">Gallery</a></li>
                        <li><a href="about.jsp" class="<%= isAbt %>">About</a></li>
                        <li><a href="contact.jsp" class="<%= isCon %>">Contact</a></li>
                        <% if (session.getAttribute("loggedInCustomer") !=null) { %>
                            <li><a href="booking.jsp" class="book-now-btn">Book Now</a></li>
                            <% } else { %>
                                <li><a href="${pageContext.request.contextPath}/login.jsp?redirect=booking.jsp"
                                        class="book-now-btn"
                                        onclick="alert('Please login first to access booking.');">Book Now</a></li>
                                <% } %>

                                    <%-- Profile or Login --%>
                                        <% if (session.getAttribute("loggedInCustomer") !=null) { String cName=(String)
                                            session.getAttribute("customerName"); Integer cId=(Integer)
                                            session.getAttribute("customerId"); if (cName==null) cName="User" ; String
                                            initial=String.valueOf(cName.charAt(0)).toUpperCase(); %>
                                            <li class="user-profile">
                                                <span>
                                                    <span class="avatar">
                                                        <%= initial %>
                                                    </span>
                                                    <%= cName %> &#9662;
                                                </span>
                                                <div class="dropdown-content">
                                                    <a
                                                        href="${pageContext.request.contextPath}/CustomerController?action=view&id=<%= cId %>">&#128100;
                                                        My Profile</a>
                                                    <a href="${pageContext.request.contextPath}/changePassword.jsp">&#9881;
                                                        Settings</a>
                                                    <a href="${pageContext.request.contextPath}/CustomerController?action=logout"
                                                        class="logout-btn-link">&#128682;
                                                        Logout</a>
                                                </div>
                                            </li>
                                            <% } else { %>
                                                <li><a href="${pageContext.request.contextPath}/login.jsp"
                                                        class="login-btn-teal">Login</a></li>
                                                <% } %>
                    </ul>

                    <div class="mobile-toggle" id="mobileToggle">
                        <span></span>
                        <span></span>
                        <span></span>
                    </div>
            </div>
        </nav>

        <script>
            const mobileToggle = document.getElementById('mobileToggle');
            const navMenu = document.getElementById('navMenu');

            if (mobileToggle) {
                mobileToggle.addEventListener('click', function () {
                    navMenu.classList.toggle('active');
                });
            }

            document.querySelectorAll('.nav-menu a').forEach(link => {
                link.addEventListener('click', function () {
                    navMenu.classList.remove('active');
                });
            });
        </script>