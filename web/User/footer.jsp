<%-- 
    Document   : footer
    Created on : 19 Feb 2026, 11:18:12 am
    Author     : keeth
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <style>
        /* Footer Styles */
        .footer {
            background-color: #1a1a1a;
            color: white;
            padding: 3rem 2rem 1rem;
            margin-top: auto;
        }

        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            margin-bottom: 2rem;
        }

        .footer-section h3 {
            margin-bottom: 1rem;
            color: #ff6b6b;
            font-size: 1.3rem;
            font-weight: 600;
        }

        .footer-section p {
            color: #ccc;
            line-height: 1.8;
            margin-bottom: 0.5rem;
        }

        .footer-section a {
            color: #ccc;
            text-decoration: none;
            display: block;
            margin-bottom: 0.5rem;
            transition: color 0.3s ease, padding-left 0.3s ease;
        }

        .footer-section a:hover {
            color: #ff6b6b;
            padding-left: 5px;
        }

        .footer-logo {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            margin-bottom: 1rem;
        }

        .footer-logo-icon {
            font-size: 2rem;
        }

        .footer-logo h3 {
            color: white;
            margin: 0;
        }

        .contact-item {
            display: flex;
            align-items: flex-start;
            gap: 0.5rem;
            margin-bottom: 0.8rem;
        }

        .contact-icon {
            font-size: 1.2rem;
            margin-top: 2px;
        }

        .social-links {
            display: flex;
            gap: 1rem;
            margin-top: 1rem;
        }

        .social-link {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: #333;
            color: white;
            font-size: 1.2rem;
            transition: all 0.3s ease;
        }

        .social-link:hover {
            background-color: #ff6b6b;
            transform: translateY(-3px);
        }

        .newsletter-form {
            margin-top: 1rem;
        }

        .newsletter-form input {
            width: 100%;
            padding: 0.8rem;
            border: none;
            border-radius: 5px;
            margin-bottom: 0.5rem;
            font-size: 1rem;
        }

        .newsletter-form button {
            width: 100%;
            padding: 0.8rem;
            background-color: #ff6b6b;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1rem;
            font-weight: 600;
            transition: background-color 0.3s ease;
        }

        .newsletter-form button:hover {
            background-color: #ff5252;
        }

        .footer-bottom {
            text-align: center;
            padding-top: 2rem;
            border-top: 1px solid #333;
            color: #888;
        }

        .footer-bottom-links {
            margin-top: 1rem;
            display: flex;
            justify-content: center;
            gap: 2rem;
            flex-wrap: wrap;
        }

        .footer-bottom-links a {
            color: #888;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .footer-bottom-links a:hover {
            color: #ff6b6b;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .footer-content {
                grid-template-columns: 1fr;
                text-align: center;
            }

            .contact-item {
                justify-content: center;
            }

            .social-links {
                justify-content: center;
            }

            .footer-bottom-links {
                flex-direction: column;
                gap: 0.5rem;
            }
        }
    </style>
</head>
<body>
    <footer class="footer">
        <div class="footer-content">
            <!-- About Section -->
            <div class="footer-section">
                <div class="footer-logo">
                    <span class="footer-logo-icon">🏨</span>
                    <h3>LuxStay Hotel</h3>
                </div>
                <p>Experience unparalleled luxury and comfort at LuxStay Hotel. Your home away from home, where every moment becomes a cherished memory.</p>
                <div class="social-links">
                    <a href="#" class="social-link" title="Facebook">📘</a>
                    <a href="#" class="social-link" title="Instagram">📷</a>
                    <a href="#" class="social-link" title="Twitter">🐦</a>
                    <a href="#" class="social-link" title="LinkedIn">💼</a>
                </div>
            </div>

            <!-- Quick Links Section -->
            <div class="footer-section">
                <h3>Quick Links</h3>
                <a href="home.jsp">Home</a>
                <a href="rooms.jsp">Rooms & Suites</a>
                <a href="facilities.jsp">Facilities</a>
                <a href="gallery.jsp">Gallery</a>
                <a href="about.jsp">About Us</a>
                <a href="contact.jsp">Contact Us</a>
                <a href="booking.jsp">Book Now</a>
            </div>

            <!-- Contact Info Section -->
            <div class="footer-section">
                <h3>Contact Us</h3>
                <div class="contact-item">
                    <span class="contact-icon">📍</span>
                    <p>123 Luxury Avenue,<br>Paradise City, PC 12345</p>
                </div>
                <div class="contact-item">
                    <span class="contact-icon">📞</span>
                    <p>Phone: +1 (555) 123-4567<br>Toll Free: 1-800-LUXSTAY</p>
                </div>
                <div class="contact-item">
                    <span class="contact-icon">✉️</span>
                    <p>info@luxstayhotel.com<br>reservations@luxstayhotel.com</p>
                </div>
                <div class="contact-item">
                    <span class="contact-icon">🕐</span>
                    <p>24/7 Customer Support</p>
                </div>
            </div>

            <!-- Newsletter Section -->
            <div class="footer-section">
                <h3>Newsletter</h3>
                <p>Subscribe to receive exclusive offers and updates</p>
                <form class="newsletter-form" action="newsletter.jsp" method="post">
                    <input type="email" name="email" placeholder="Enter your email" required>
                    <button type="submit">Subscribe</button>
                </form>
                <p style="margin-top: 1rem; font-size: 0.9rem;">We respect your privacy. Unsubscribe anytime.</p>
            </div>
        </div>

        <!-- Footer Bottom -->
        <div class="footer-bottom">
            <p>&copy; <%= java.time.Year.now().getValue() %> LuxStay Hotel. All rights reserved.</p>
            <div class="footer-bottom-links">
                <a href="privacy.jsp">Privacy Policy</a>
                <a href="terms.jsp">Terms & Conditions</a>
                <a href="cancellation.jsp">Cancellation Policy</a>
                <a href="sitemap.jsp">Sitemap</a>
            </div>
        </div>
    </footer>
</body>
</html>

