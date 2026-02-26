<%-- footer.jsp - Ocean View Resort Footer --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

        <style>
            @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap');

            .footer {
                background: linear-gradient(160deg, #060f1e 0%, #0a1628 60%, #0d2040 100%);
                color: #c8d8e8;
                font-family: 'Poppins', 'Segoe UI', sans-serif;
                position: relative;
                overflow: hidden;
            }

            .footer::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 4px;
                background: linear-gradient(90deg, #0096c7, #4fc3f7, #80deea, #4fc3f7, #0096c7);
            }

            .footer-wave {
                width: 100%;
                display: block;
                margin-bottom: -5px;
            }

            .footer-main {
                max-width: 1240px;
                margin: 0 auto;
                padding: 4rem 2rem 2.5rem;
                display: grid;
                grid-template-columns: 1.6fr 1fr 1fr 1.4fr;
                gap: 3rem;
            }

            /* Brand Column */
            .footer-brand {}

            .footer-logo {
                display: flex;
                align-items: center;
                gap: 0.6rem;
                margin-bottom: 1.2rem;
            }

            .footer-logo-icon {
                font-size: 2rem;
                filter: drop-shadow(0 0 8px rgba(79, 195, 247, 0.5));
            }

            .footer-logo h3 {
                font-size: 1.3rem;
                font-weight: 700;
                background: linear-gradient(135deg, #81d4fa, #b3e5fc);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
                margin: 0;
            }

            .footer-brand p {
                font-size: 0.87rem;
                line-height: 1.85;
                color: #8aa0b8;
                margin-bottom: 1.5rem;
            }

            .social-links {
                display: flex;
                gap: 0.7rem;
                flex-wrap: wrap;
            }

            .social-link {
                width: 40px;
                height: 40px;
                border-radius: 12px;
                background: rgba(255, 255, 255, 0.07);
                border: 1px solid rgba(255, 255, 255, 0.1);
                display: inline-flex;
                align-items: center;
                justify-content: center;
                font-size: 1.1rem;
                text-decoration: none;
                color: #c8d8e8;
                transition: all 0.3s ease;
            }

            .social-link:hover {
                background: linear-gradient(135deg, #0096c7, #4fc3f7);
                border-color: transparent;
                transform: translateY(-4px);
                box-shadow: 0 8px 20px rgba(0, 150, 199, 0.4);
            }

            /* Column headings */
            .footer-col h4 {
                font-size: 0.8rem;
                font-weight: 600;
                letter-spacing: 2.5px;
                text-transform: uppercase;
                color: #4fc3f7;
                margin-bottom: 1.4rem;
                position: relative;
                padding-bottom: 0.7rem;
            }

            .footer-col h4::after {
                content: '';
                position: absolute;
                bottom: 0;
                left: 0;
                width: 30px;
                height: 2px;
                background: linear-gradient(90deg, #4fc3f7, transparent);
                border-radius: 2px;
            }

            /* Quick Links */
            .footer-links {
                list-style: none;
            }

            .footer-links li {
                margin-bottom: 0.65rem;
            }

            .footer-links a {
                color: #8aa0b8;
                text-decoration: none;
                font-size: 0.88rem;
                display: inline-flex;
                align-items: center;
                gap: 0.4rem;
                transition: color 0.25s ease, gap 0.25s ease;
            }

            .footer-links a::before {
                content: '›';
                font-size: 1rem;
                color: #4fc3f7;
                transition: transform 0.25s ease;
            }

            .footer-links a:hover {
                color: #e0f7fa;
                gap: 0.7rem;
            }

            .footer-links a:hover::before {
                transform: translateX(3px);
            }

            /* Contact */
            .contact-item {
                display: flex;
                align-items: flex-start;
                gap: 0.8rem;
                margin-bottom: 1rem;
            }

            .contact-icon {
                font-size: 1.1rem;
                flex-shrink: 0;
                margin-top: 1px;
                filter: drop-shadow(0 0 4px rgba(79, 195, 247, 0.5));
            }

            .contact-text {
                font-size: 0.85rem;
                color: #8aa0b8;
                line-height: 1.7;
            }

            /* Newsletter */
            .newsletter-form {
                margin-top: 0.3rem;
            }

            .newsletter-form p {
                font-size: 0.85rem;
                color: #8aa0b8;
                line-height: 1.7;
                margin-bottom: 1rem;
            }

            .newsletter-input-wrap {
                position: relative;
                margin-bottom: 0.8rem;
            }

            .newsletter-form input {
                width: 100%;
                padding: 0.8rem 1rem;
                background: rgba(255, 255, 255, 0.07);
                border: 1px solid rgba(255, 255, 255, 0.12);
                border-radius: 12px;
                font-size: 0.85rem;
                color: white;
                font-family: 'Poppins', sans-serif;
                transition: border-color 0.25s, background 0.25s;
                outline: none;
            }

            .newsletter-form input::placeholder {
                color: #5a7080;
            }

            .newsletter-form input:focus {
                border-color: #4fc3f7;
                background: rgba(255, 255, 255, 0.1);
            }

            .newsletter-form button {
                width: 100%;
                padding: 0.8rem;
                background: linear-gradient(135deg, #0096c7, #0077b6);
                color: white;
                border: none;
                border-radius: 12px;
                font-size: 0.88rem;
                font-weight: 600;
                cursor: pointer;
                font-family: 'Poppins', sans-serif;
                transition: all 0.3s ease;
                box-shadow: 0 4px 15px rgba(0, 119, 182, 0.4);
            }

            .newsletter-form button:hover {
                background: linear-gradient(135deg, #0077b6, #4fc3f7);
                box-shadow: 0 8px 25px rgba(0, 119, 182, 0.6);
                transform: translateY(-2px);
            }

            /* Footer Bottom */
            .footer-bottom {
                border-top: 1px solid rgba(255, 255, 255, 0.07);
                padding: 1.5rem 2rem;
                max-width: 1240px;
                margin: 0 auto;
                display: flex;
                justify-content: space-between;
                align-items: center;
                flex-wrap: wrap;
                gap: 1rem;
            }

            .footer-copy {
                font-size: 0.82rem;
                color: #5a7080;
            }

            .footer-copy span {
                color: #4fc3f7;
                font-weight: 600;
            }

            .footer-bottom-links {
                display: flex;
                gap: 1.5rem;
                flex-wrap: wrap;
            }

            .footer-bottom-links a {
                color: #5a7080;
                text-decoration: none;
                font-size: 0.8rem;
                transition: color 0.25s;
            }

            .footer-bottom-links a:hover {
                color: #4fc3f7;
            }

            /* Responsive */
            @media (max-width: 1024px) {
                .footer-main {
                    grid-template-columns: 1fr 1fr;
                }
            }

            @media (max-width: 600px) {
                .footer-main {
                    grid-template-columns: 1fr;
                    gap: 2rem;
                    padding: 3rem 1.5rem 2rem;
                }

                .footer-bottom {
                    flex-direction: column;
                    text-align: center;
                }

                .footer-bottom-links {
                    justify-content: center;
                }
            }
        </style>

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