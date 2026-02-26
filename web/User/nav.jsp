<%-- nav.jsp - Ocean View Resort Navigation Bar --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

        <style>
            @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap');

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            .navbar {
                background: linear-gradient(120deg, #0a1628 0%, #0d2f5e 55%, #0f4fa8 100%);
                height: 72px;
                display: flex;
                align-items: center;
                padding: 0 2.5rem;
                position: sticky;
                top: 0;
                z-index: 1000;
                font-family: 'Poppins', 'Segoe UI', sans-serif;
                box-shadow: 0 2px 30px rgba(0, 0, 0, 0.4);
                border-bottom: 1px solid rgba(255, 255, 255, 0.07);
            }

            .nav-container {
                max-width: 1280px;
                width: 100%;
                margin: 0 auto;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            /* Logo */
            .logo {
                display: flex;
                align-items: center;
                gap: 0.6rem;
                text-decoration: none;
            }

            .logo-icon {
                font-size: 2rem;
                filter: drop-shadow(0 0 10px rgba(79, 195, 247, 0.7));
                animation: floatIcon 3s ease-in-out infinite;
            }

            @keyframes floatIcon {

                0%,
                100% {
                    transform: translateY(0);
                }

                50% {
                    transform: translateY(-5px);
                }
            }

            .logo h1 {
                font-size: 1.4rem;
                font-weight: 700;
                background: linear-gradient(135deg, #81d4fa, #ffffff, #b3e5fc);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
                letter-spacing: 0.4px;
                white-space: nowrap;
            }

            /* Nav Links */
            .nav-menu {
                display: flex;
                list-style: none;
                gap: 0.2rem;
                align-items: center;
            }

            .nav-menu li a {
                color: rgba(255, 255, 255, 0.8);
                text-decoration: none;
                font-size: 0.88rem;
                font-weight: 500;
                padding: 0.55rem 1rem;
                border-radius: 8px;
                position: relative;
                transition: color 0.25s, background 0.25s;
                letter-spacing: 0.3px;
            }

            .nav-menu li a::after {
                content: '';
                position: absolute;
                bottom: 3px;
                left: 50%;
                transform: translateX(-50%) scaleX(0);
                width: 55%;
                height: 2px;
                background: linear-gradient(90deg, #4fc3f7, #80deea);
                border-radius: 2px;
                transition: transform 0.3s ease;
            }

            .nav-menu li a:hover,
            .nav-menu li a.active {
                color: #fff;
                background: rgba(255, 255, 255, 0.1);
            }

            .nav-menu li a:hover::after,
            .nav-menu li a.active::after {
                transform: translateX(-50%) scaleX(1);
            }

            /* Book Now */
            .book-now-btn {
                background: linear-gradient(135deg, #ff6b6b, #ee5a24) !important;
                color: white !important;
                padding: 0.55rem 1.4rem !important;
                border-radius: 50px !important;
                font-weight: 600 !important;
                font-size: 0.85rem !important;
                box-shadow: 0 4px 18px rgba(238, 90, 36, 0.4) !important;
                letter-spacing: 0.3px;
                transition: transform 0.25s, box-shadow 0.25s !important;
            }

            .book-now-btn::after {
                display: none !important;
            }

            .book-now-btn:hover {
                transform: translateY(-3px) !important;
                box-shadow: 0 8px 28px rgba(238, 90, 36, 0.6) !important;
                background: linear-gradient(135deg, #ee5a24, #ff6b6b) !important;
            }

            /* Login */
            .login-btn-teal {
                background: linear-gradient(135deg, #0096c7, #0077b6) !important;
                color: white !important;
                padding: 0.55rem 1.4rem !important;
                border-radius: 50px !important;
                font-weight: 600 !important;
                font-size: 0.85rem !important;
                box-shadow: 0 4px 18px rgba(0, 119, 182, 0.4) !important;
                letter-spacing: 0.3px;
                transition: transform 0.25s, box-shadow 0.25s !important;
            }

            .login-btn-teal::after {
                display: none !important;
            }

            .login-btn-teal:hover {
                transform: translateY(-3px) !important;
                box-shadow: 0 8px 28px rgba(0, 119, 182, 0.6) !important;
                background: linear-gradient(135deg, #0077b6, #00b4d8) !important;
            }

            /* Profile Pill */
            .user-profile {
                position: relative;
                display: inline-block;
            }

            .user-profile>span {
                display: flex;
                align-items: center;
                gap: 0.55rem;
                cursor: pointer;
                color: white;
                font-weight: 500;
                font-size: 0.88rem;
                background: rgba(255, 255, 255, 0.1);
                border: 1px solid rgba(255, 255, 255, 0.18);
                padding: 0.45rem 1rem 0.45rem 0.6rem;
                border-radius: 50px;
                backdrop-filter: blur(8px);
                white-space: nowrap;
                transition: background 0.25s, box-shadow 0.25s;
            }

            .user-profile>span:hover {
                background: rgba(255, 255, 255, 0.18);
                box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
            }

            .avatar {
                width: 30px;
                height: 30px;
                border-radius: 50%;
                background: linear-gradient(135deg, #4fc3f7, #0277bd);
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 0.78rem;
                font-weight: 700;
                color: white;
                flex-shrink: 0;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.3);
            }

            /* Dropdown */
            .dropdown-content {
                display: none;
                position: absolute;
                right: 0;
                top: calc(100% + 12px);
                background: #ffffff;
                min-width: 200px;
                border-radius: 16px;
                overflow: hidden;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.2), 0 0 0 1px rgba(0, 0, 0, 0.05);
                z-index: 2000;
                animation: dropIn 0.2s ease;
            }

            @keyframes dropIn {
                from {
                    opacity: 0;
                    transform: translateY(-10px) scale(0.97);
                }

                to {
                    opacity: 1;
                    transform: translateY(0) scale(1);
                }
            }

            /* Dropdown header accent */
            .dropdown-content::before {
                content: '';
                display: block;
                height: 4px;
                background: linear-gradient(90deg, #4fc3f7, #0096c7, #4fc3f7);
            }

            .dropdown-content a {
                color: #1a2a4a !important;
                padding: 13px 20px;
                text-decoration: none;
                display: flex;
                align-items: center;
                gap: 0.7rem;
                font-size: 0.87rem;
                font-weight: 500;
                border-bottom: 1px solid rgba(0, 0, 0, 0.04);
                transition: background 0.2s;
            }

            .dropdown-content a:last-child {
                border-bottom: none;
            }

            .dropdown-content a:hover {
                background: #f0f8ff !important;
            }

            .logout-btn-link {
                color: #e53935 !important;
            }

            .logout-btn-link:hover {
                background: #fff5f5 !important;
            }

            .user-profile:hover .dropdown-content {
                display: block;
            }

            /* Mobile Toggle */
            .mobile-toggle {
                display: none;
                flex-direction: column;
                gap: 5px;
                cursor: pointer;
                padding: 6px;
            }

            .mobile-toggle span {
                width: 24px;
                height: 2.5px;
                background: white;
                border-radius: 3px;
                transition: 0.3s;
            }

            /* Responsive */
            @media (max-width: 920px) {
                .mobile-toggle {
                    display: flex;
                }

                .nav-menu {
                    position: absolute;
                    top: 72px;
                    left: 0;
                    right: 0;
                    background: linear-gradient(160deg, #0a1628, #0d2f5e);
                    flex-direction: column;
                    align-items: stretch;
                    padding: 0 1.5rem;
                    gap: 0.3rem;
                    max-height: 0;
                    overflow: hidden;
                    border-top: 1px solid rgba(255, 255, 255, 0.08);
                    transition: max-height 0.35s ease, padding 0.3s ease;
                }

                .nav-menu.active {
                    max-height: 700px;
                    padding: 1.2rem 1.5rem;
                }

                .nav-menu li a {
                    border-radius: 10px;
                    display: block;
                }
            }
        </style>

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
                        <li><a href="booking.jsp" class="book-now-btn">Book Now</a></li>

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
                                        <a href="CustomerController?action=view&id=<%= cId %>">&#128100; My Profile</a>
                                        <a href="changePassword.jsp">&#9881; Settings</a>
                                        <a href="CustomerController?action=logout" class="logout-btn-link">&#128682;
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