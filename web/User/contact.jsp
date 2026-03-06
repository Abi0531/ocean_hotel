<%-- contact.jsp - Ocean View Resort Contact Page --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Contact Us - Ocean View Resort</title>
            <meta name="description"
                content="Get in touch with Ocean View Resort — contact us for reservations, inquiries, event bookings, or any assistance you may need.">
            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link
                href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;600;700&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/User/css/contact.css">
        </head>

        <body>
            <%@ include file="nav.jsp" %>

                <!-- Page Hero -->
                <section class="page-hero">
                    <div class="page-hero-content">
                        <div class="page-badge">&#128222; Reach Out</div>
                        <h1>Get in <span>Touch</span></h1>
                        <p>Whether it's a reservation, a question, or a special request — our team is always ready to
                            help.</p>
                    </div>
                </section>

                <!-- Breadcrumb -->
                <div class="breadcrumb-bar">
                    <div class="breadcrumb-inner">
                        <a href="home.jsp">&#127968; Home</a>
                        <span>&#8250;</span>
                        <span>Contact Us</span>
                    </div>
                </div>

                <!-- Quick Contact Cards -->
                <section class="quick-cards">
                    <div class="quick-cards-inner">
                        <a href="tel:+15559876543" class="qc-card">
                            <div class="qc-icon">&#128222;</div>
                            <h4>Call Us</h4>
                            <p>+1 (555) 987-6543<br>Toll Free: 1-800-OCEAN-VR</p>
                            <span class="qc-link">Available 24 / 7 ›</span>
                        </a>
                        <a href="mailto:info@oceanviewresort.com" class="qc-card">
                            <div class="qc-icon">&#9993;</div>
                            <h4>Email Us</h4>
                            <p>info@oceanviewresort.com<br>reservations@oceanviewresort.com</p>
                            <span class="qc-link">Reply within 2 hours ›</span>
                        </a>
                        <div class="qc-card">
                            <div class="qc-icon">&#128205;</div>
                            <h4>Our Location</h4>
                            <p>123 Ocean Drive<br>Beachfront City, BC 56789</p>
                            <span class="qc-link">Get directions ›</span>
                        </div>
                        <div class="qc-card">
                            <div class="qc-icon">&#128337;</div>
                            <h4>Opening Hours</h4>
                            <p>Concierge: 24 / 7<br>Front Desk: Always open</p>
                            <span class="qc-link">See full schedule ›</span>
                        </div>
                    </div>
                </section>

                <!-- Contact Form + Info -->
                <section class="contact-section">
                    <div class="contact-inner">

                        <!-- Info Panel -->
                        <div class="contact-info">
                            <span class="section-tag">We're Here For You</span>
                            <h2>Let's Start a <span>Conversation</span></h2>
                            <p>Our dedicated guest relations team is here to make your experience seamless — from the
                                first inquiry to the last goodbye. Reach out through any channel that suits you.</p>

                            <ul class="info-list">
                                <li class="info-item">
                                    <div class="info-icon">&#128205;</div>
                                    <div class="info-text">
                                        <h5>Address</h5>
                                        <p>123 Ocean Drive, Beachfront City, BC 56789</p>
                                    </div>
                                </li>
                                <li class="info-item">
                                    <div class="info-icon">&#128222;</div>
                                    <div class="info-text">
                                        <h5>Phone</h5>
                                        <p><a href="tel:+15559876543">+1 (555) 987-6543</a><br><a
                                                href="tel:18006232367">1-800-OCEAN-VR</a></p>
                                    </div>
                                </li>
                                <li class="info-item">
                                    <div class="info-icon">&#9993;</div>
                                    <div class="info-text">
                                        <h5>Email</h5>
                                        <p><a href="mailto:info@oceanviewresort.com">info@oceanviewresort.com</a><br>
                                            <a
                                                href="mailto:reservations@oceanviewresort.com">reservations@oceanviewresort.com</a>
                                        </p>
                                    </div>
                                </li>
                                <li class="info-item">
                                    <div class="info-icon">&#128247;</div>
                                    <div class="info-text">
                                        <h5>Social Media</h5>
                                        <p>@OceanViewResort on Instagram, Facebook &amp; Twitter</p>
                                    </div>
                                </li>
                            </ul>

                            <div class="hours-grid">
                                <h5>&#128336; Reception Hours</h5>
                                <div class="hours-row"><strong>Front Desk</strong><span>24 Hours / 7 Days</span></div>
                                <div class="hours-row"><strong>Concierge</strong><span>24 Hours / 7 Days</span></div>
                                <div class="hours-row"><strong>Reservations Office</strong><span>8:00 AM – 10:00
                                        PM</span></div>
                                <div class="hours-row"><strong>Spa Bookings</strong><span>8:00 AM – 9:00 PM</span></div>
                                <div class="hours-row"><strong>Restaurant</strong><span>6:30 AM – 11:00 PM</span></div>
                            </div>
                        </div>

                        <!-- Contact Form -->
                        <div class="contact-form-wrap">
                            <h3>Send Us a Message</h3>
                            <p>Fill in the form and we'll get back to you within 2 hours.</p>

                            <div class="success-msg" id="successMsg">
                                &#10003;&nbsp; Thank you! Your message has been sent. We'll be in touch shortly.
                            </div>

                            <form id="contactForm" novalidate>
                                <div class="form-row">
                                    <div class="form-group">
                                        <label for="firstName">First Name *</label>
                                        <input type="text" id="firstName" name="firstName" placeholder="John"
                                            value="${sessionScope.loggedInCustomer != null ? sessionScope.loggedInCustomer.firstName : ''}"
                                            required>
                                    </div>
                                    <div class="form-group">
                                        <label for="lastName">Last Name *</label>
                                        <input type="text" id="lastName" name="lastName" placeholder="Smith"
                                            value="${sessionScope.loggedInCustomer != null ? sessionScope.loggedInCustomer.lastName : ''}"
                                            required>
                                    </div>
                                </div>
                                <div class="form-row">
                                    <div class="form-group">
                                        <label for="email">Email Address *</label>
                                        <input type="email" id="email" name="email" placeholder="john@example.com"
                                            value="${sessionScope.loggedInCustomer != null ? sessionScope.loggedInCustomer.email : ''}"
                                            required>
                                    </div>
                                    <div class="form-group">
                                        <label for="phone">Phone Number</label>
                                        <input type="tel" id="phone" name="phone" placeholder="+1 555 000 0000"
                                            value="${sessionScope.loggedInCustomer != null ? sessionScope.loggedInCustomer.phone : ''}">
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label for="subject">Subject *</label>
                                    <select id="subject" name="subject" required>
                                        <option value="" disabled selected>Select a topic...</option>
                                        <option value="reservation">Room Reservation</option>
                                        <option value="spa">Spa &amp; Wellness Booking</option>
                                        <option value="dining">Dining Reservation</option>
                                        <option value="event">Events &amp; Weddings</option>
                                        <option value="feedback">Feedback / Review</option>
                                        <option value="other">General Inquiry</option>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label for="checkIn">Preferred Check-in Date (optional)</label>
                                    <input type="date" id="checkIn" name="checkIn">
                                </div>
                                <div class="form-group">
                                    <label for="message">Your Message *</label>
                                    <textarea id="message" name="message" placeholder="Tell us how we can help you..."
                                        required></textarea>
                                </div>
                                <button type="submit" class="submit-btn" id="submitBtn">
                                    &#128231; Send Message
                                </button>
                            </form>
                        </div>
                    </div>
                </section>

                <!-- Map Section -->
                <section class="map-section">
                    <div class="map-inner">
                        <h3>Find Us</h3>
                        <p>We're located right on the beachfront — easy to find, impossible to forget.</p>
                        <div class="map-frame">
                            <div class="map-placeholder">
                                <div class="big-pin">&#128205;</div>
                                <h4>Ocean View Resort</h4>
                                <p>123 Ocean Drive, Beachfront City, BC 56789</p>
                                <a href="https://maps.google.com" target="_blank" rel="noopener" class="map-btn">
                                    &#128506; Open in Google Maps
                                </a>
                            </div>
                        </div>
                    </div>
                </section>

                <!-- CTA Section -->
                <section class="cta-section">
                    <div class="section-tag">Ready to Escape?</div>
                    <h2>Book Your Dream Stay</h2>
                    <p>Skip the message and reserve your room directly — our booking process is quick and easy.</p>
                    <div class="cta-buttons">
                        <a href="booking.jsp" class="btn btn-primary">&#128197; Book Now</a>
                        <a href="rooms.jsp" class="btn btn-outline">&#127968; View Rooms</a>
                    </div>
                </section>

                <%@ include file="footer.jsp" %>

                    <script>
                        const form = document.getElementById('contactForm');
                        const successMsg = document.getElementById('successMsg');
                        const submitBtn = document.getElementById('submitBtn');

                        form.addEventListener('submit', function (e) {
                            e.preventDefault();

                            // Basic validation
                            const required = ['firstName', 'lastName', 'email', 'subject', 'message'];
                            let valid = true;

                            required.forEach(id => {
                                const el = document.getElementById(id);
                                if (!el.value.trim()) {
                                    el.style.borderColor = '#ee5a24';
                                    el.style.boxShadow = '0 0 0 4px rgba(238,90,36,0.12)';
                                    valid = false;
                                } else {
                                    el.style.borderColor = '';
                                    el.style.boxShadow = '';
                                }
                            });

                            if (!valid) return;

                            // Submit data to backend via fetch
                            submitBtn.textContent = '⏳ Sending...';
                            submitBtn.disabled = true;

                            const formData = new URLSearchParams(new FormData(form));

                            fetch('ContactController', {
                                method: 'POST',
                                headers: {
                                    'Content-Type': 'application/x-www-form-urlencoded'
                                },
                                body: formData.toString()
                            })
                                .then(response => response.json())
                                .then(data => {
                                    if (data.success) {
                                        successMsg.classList.add('show');
                                        form.reset();
                                    } else {
                                        alert('Failed to send message: ' + (data.message || 'Unknown error'));
                                    }
                                })
                                .catch(error => {
                                    console.error('Error:', error);
                                    alert('An error occurred while sending the message. Please try again later.');
                                })
                                .finally(() => {
                                    submitBtn.innerHTML = '📬 Send Message';
                                    submitBtn.disabled = false;
                                    successMsg.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
                                });
                        });

                        // Clear red border on input
                        document.querySelectorAll('#contactForm input, #contactForm select, #contactForm textarea').forEach(el => {
                            el.addEventListener('input', () => {
                                el.style.borderColor = '';
                                el.style.boxShadow = '';
                            });
                        });
                    </script>
        </body>

        </html>