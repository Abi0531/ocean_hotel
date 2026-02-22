<%-- 
    Document   : nav
    Created on : 19 Feb 2026, 11:17:56 am
    Author     : keeth
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%-- This is a navbar component to be included in other JSP pages --%>
<%-- Usage: <%@ include file="nav.jsp" %> --%>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    /* Navigation Bar Styles */
    .navbar {
        background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
        padding: 1rem 2rem;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        position: sticky;
        top: 0;
        z-index: 1000;
    }

    .nav-container {
        max-width: 1200px;
        margin: 0 auto;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .logo {
        display: flex;
        align-items: center;
        gap: 0.5rem;
    }

    .logo h1 {
        color: white;
        font-size: 1.8rem;
        font-weight: 600;
    }

    .logo-icon {
        font-size: 2rem;
    }

    .nav-menu {
        display: flex;
        list-style: none;
        gap: 2rem;
        align-items: center;
    }

    .nav-menu li a {
        color: white;
        text-decoration: none;
        font-size: 1rem;
        font-weight: 500;
        padding: 0.5rem 1rem;
        border-radius: 5px;
        transition: all 0.3s ease;
    }

    .nav-menu li a:hover {
        background-color: rgba(255, 255, 255, 0.2);
        transform: translateY(-2px);
    }

    .nav-menu li a.active {
        background-color: rgba(255, 255, 255, 0.3);
    }

    .book-now-btn {
        background-color: #ff6b6b;
        padding: 0.7rem 1.5rem !important;
        border-radius: 25px !important;
        font-weight: 600 !important;
    }

    .book-now-btn:hover {
        background-color: #ff5252 !important;
        transform: translateY(-2px);
    }

    /* Login Button Styles */
    .login-btn-teal {
        background-color: #20c997;
        padding: 0.7rem 1.5rem !important;
        border-radius: 25px !important;
        font-weight: 600 !important;
        margin-left: 0.5rem;
        box-shadow: 0 4px 6px rgba(32, 201, 151, 0.3);
    }

    .login-btn-teal:hover {
        background-color: #17a2b8 !important;
        transform: translateY(-2px);
        box-shadow: 0 6px 8px rgba(23, 162, 184, 0.4);
    }

    /* User profile section when logged in */
    .user-profile {
        display: flex;
        align-items: center;
        gap: 1rem;
        color: white;
    }

    .user-profile span {
        font-weight: 500;
    }

    .logout-btn {
        background-color: #dc3545;
        padding: 0.5rem 1rem !important;
        border-radius: 5px !important;
        font-size: 0.9rem !important;
    }

    .logout-btn:hover {
        background-color: #c82333 !important;
    }

    /* Mobile Menu Toggle */
    .mobile-toggle {
        display: none;
        flex-direction: column;
        cursor: pointer;
    }

    .mobile-toggle span {
        width: 25px;
        height: 3px;
        background-color: white;
        margin: 3px 0;
        border-radius: 3px;
        transition: 0.3s;
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .mobile-toggle {
            display: flex;
        }

        .nav-menu {
            position: absolute;
            top: 100%;
            left: 0;
            right: 0;
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            flex-direction: column;
            padding: 1rem 0;
            gap: 0;
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.3s ease;
        }

        .nav-menu.active {
            max-height: 500px;
        }

        .nav-menu li {
            width: 100%;
            text-align: center;
            padding: 0.5rem 0;
        }

        .nav-menu li a {
            display: block;
            width: 100%;
        }

        .user-profile {
            flex-direction: column;
            padding: 1rem 0;
        }
    }
</style>

<nav class="navbar">
    <div class="nav-container">
        <div class="logo">
            <span class="logo-icon">🏨</span>
            <h1>LuxStay Hotel</h1>
        </div>

        <ul class="nav-menu" id="navMenu">
            <li><a href="home.jsp" class="<%= request.getRequestURI().contains("home.jsp") ? "active" : "" %>">Home</a></li>
            <li><a href="rooms.jsp" class="<%= request.getRequestURI().contains("rooms.jsp") ? "active" : "" %>">Rooms</a></li>
            <li><a href="facilities.jsp" class="<%= request.getRequestURI().contains("facilities.jsp") ? "active" : "" %>">Facilities</a></li>
            <li><a href="gallery.jsp" class="<%= request.getRequestURI().contains("gallery.jsp") ? "active" : "" %>">Gallery</a></li>
            <li><a href="about.jsp" class="<%= request.getRequestURI().contains("about.jsp") ? "active" : "" %>">About</a></li>
            <li><a href="contact.jsp" class="<%= request.getRequestURI().contains("contact.jsp") ? "active" : "" %>">Contact</a></li>
            <li><a href="booking.jsp" class="book-now-btn">Book Now</a></li>
            
            <%-- Check if user is logged in (you'll need to set this session attribute when user logs in) --%>
            <% if (session.getAttribute("user") != null) { %>
                <li class="user-profile">
                    <span>Welcome, <%= session.getAttribute("userName") != null ? session.getAttribute("userName") : "User" %></span>
                    <a href="LogoutServlet" class="logout-btn">Logout</a>
                </li>
            <% } else { %>
                <li><a href="login.jsp" class="login-btn-teal">Login</a></li>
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
    // Mobile menu toggle
    const mobileToggle = document.getElementById('mobileToggle');
    const navMenu = document.getElementById('navMenu');

    if (mobileToggle) {
        mobileToggle.addEventListener('click', function() {
            navMenu.classList.toggle('active');
        });
    }

    // Close menu when clicking on a link
    const navLinks = document.querySelectorAll('.nav-menu a');
    navLinks.forEach(link => {
        link.addEventListener('click', function() {
            navMenu.classList.remove('active');
        });
    });
    
    // Set active class based on current page
    document.addEventListener('DOMContentLoaded', function() {
        const currentPage = window.location.pathname.split('/').pop();
        navLinks.forEach(link => {
            const href = link.getAttribute('href');
            if (href === currentPage) {
                link.classList.add('active');
            }
        });
    });
</script>