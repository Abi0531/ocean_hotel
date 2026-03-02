<%-- footer.jsp - Ocean View Resort Footer --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

        <link rel="stylesheet" href="${pageContext.request.contextPath}/User/css/footer.css">

        <footer class="footer">
            <svg class="footer-wave" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1440 60" preserveAspectRatio="none"
                style="height:60px;">
                <path fill="#f0f7ff"
                    d="M0,32L80,37.3C160,43,320,53,480,48C640,43,800,21,960,16C1120,11,1280,21,1360,26.7L1440,32L1440,0L1360,0C1280,0,1120,0,960,0C800,0,640,0,480,0C320,0,160,0,80,0L0,0Z" />
            </svg>

            <div class="footer-main">
                <!-- Brand -->
                <div class="footer-brand">
                    <div class="footer-logo">
                        <span class="footer-logo-icon">&#127754;</span>
                        <h3>Ocean View Resort</h3>
                    </div>
                    <p>Experience unparalleled luxury where the ocean meets the sky. Your sanctuary of comfort,
                        elegance, and breathtaking seascape views awaits.</p>
                    <div class="social-links">
                        <a href="#" class="social-link" title="Facebook">&#128218;</a>
                        <a href="#" class="social-link" title="Instagram">&#128247;</a>
                        <a href="#" class="social-link" title="Twitter">&#128038;</a>
                        <a href="#" class="social-link" title="YouTube">&#127916;</a>
                    </div>
                </div>

                <!-- Quick Links -->
                <div class="footer-col">
                    <h4>Quick Links</h4>
                    <ul class="footer-links">
                        <li><a href="home.jsp">Home</a></li>
                        <li><a href="rooms.jsp">Rooms &amp; Suites</a></li>
                        <li><a href="facilities.jsp">Facilities</a></li>
                        <li><a href="gallery.jsp">Gallery</a></li>
                        <li><a href="about.jsp">About Us</a></li>
                        <li><a href="contact.jsp">Contact</a></li>
                        <li><a href="booking.jsp">Book Now</a></li>
                    </ul>
                </div>

                <!-- Contact -->
                <div class="footer-col">
                    <h4>Contact Us</h4>
                    <div class="contact-item">
                        <span class="contact-icon">&#128205;</span>
                        <div class="contact-text">123 Ocean Drive,<br>Beachfront City, BC 56789</div>
                    </div>
                    <div class="contact-item">
                        <span class="contact-icon">&#128222;</span>
                        <div class="contact-text">+1 (555) 987-6543<br>Toll Free: 1-800-OCEAN-VR</div>
                    </div>
                    <div class="contact-item">
                        <span class="contact-icon">&#9993;</span>
                        <div class="contact-text">info@oceanviewresort.com<br>reservations@oceanviewresort.com</div>
                    </div>
                    <div class="contact-item">
                        <span class="contact-icon">&#128336;</span>
                        <div class="contact-text">24/7 Concierge Service</div>
                    </div>
                </div>

                <!-- Newsletter -->
                <div class="footer-col">
                    <h4>Stay Updated</h4>
                    <div class="newsletter-form">
                        <p>Subscribe for exclusive offers, seasonal deals, and resort news.</p>
                        <input type="email" placeholder="Your email address">
                        <button type="button">&#128231; Subscribe Now</button>
                    </div>
                </div>
            </div>

            <!-- Footer Bottom -->
            <div class="footer-bottom">
                <p class="footer-copy">
                    &copy; <%= java.time.Year.now().getValue() %> <span>Ocean View Resort</span>. All rights reserved.
                </p>
                <div class="footer-bottom-links">
                    <a href="privacy.jsp">Privacy Policy</a>
                    <a href="terms.jsp">Terms &amp; Conditions</a>
                    <a href="cancellation.jsp">Cancellation Policy</a>
                </div>
            </div>
        </footer>