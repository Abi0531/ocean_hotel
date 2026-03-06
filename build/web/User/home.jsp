<%-- home.jsp - Ocean View Resort Home Page --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Ocean View Resort - Your Luxury Seaside Escape</title>
            <meta name="description"
                content="Experience unparalleled luxury at Ocean View Resort. Premium rooms, world-class amenities, and breathtaking ocean views.">
            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link
                href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;600;700&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/User/css/home.css">
        </head>

        <body>
            <%@ include file="nav.jsp" %>

                <!-- Hero Section -->
                <section class="hero">
                    <div class="hero-content">
                        <div class="hero-badge">&#127754; Welcome to Paradise</div>
                        <h1>Experience the <span>Ocean View</span> Difference</h1>
                        <p>Where the sea meets luxury — breathtaking views, world-class service, unforgettable memories.
                        </p>
                        <div class="cta-buttons">
                            <a href="booking.jsp" class="btn btn-primary">&#128197; Book Your Stay</a>
                            <a href="rooms.jsp" class="btn btn-outline">&#128247; Explore Rooms</a>
                        </div>
                    </div>
                    <div class="scroll-indicator">
                        <span>Scroll</span>
                        <div class="scroll-dot"></div>
                        <div class="scroll-dot"></div>
                        <div class="scroll-dot"></div>
                    </div>
                </section>

                <!-- Stats Bar -->
                <div class="stats-bar">
                    <div class="stats-inner">
                        <div class="stat-item">
                            <div class="stat-number">150+</div>
                            <div class="stat-label">Luxury Rooms</div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-number">98%</div>
                            <div class="stat-label">Guest Satisfaction</div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-number">15+</div>
                            <div class="stat-label">Years of Excellence</div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-number">24/7</div>
                            <div class="stat-label">Concierge Service</div>
                        </div>
                    </div>
                </div>

                <!-- Features Section -->
                <section class="features">
                    <div class="section-header">
                        <span class="section-tag">Why Choose Us</span>
                        <h2>World-Class Amenities</h2>
                        <p>Experience unparalleled comfort and luxury at Ocean View Resort</p>
                    </div>
                    <div class="features-grid">
                        <div class="feature-card">
                            <div class="feature-icon-wrap">&#127946;</div>
                            <h3>Infinity Pool</h3>
                            <p>Relax in our stunning oceanfront infinity pool with panoramic views that stretch to the
                                horizon.</p>
                        </div>
                        <div class="feature-card">
                            <div class="feature-icon-wrap">&#127860;</div>
                            <h3>Fine Dining</h3>
                            <p>Savor exquisite cuisine crafted by award-winning chefs using the freshest local
                                ingredients.</p>
                        </div>
                        <div class="feature-card">
                            <div class="feature-icon-wrap">&#128134;</div>
                            <h3>Premium Spa</h3>
                            <p>Rejuvenate body and soul with our oceanside spa treatments and holistic wellness
                                programs.</p>
                        </div>
                        <div class="feature-card">
                            <div class="feature-icon-wrap">&#127940;</div>
                            <h3>Water Sports</h3>
                            <p>Dive into adventure with our full range of water sports — surfing, kayaking, snorkeling
                                and more.</p>
                        </div>
                        <div class="feature-card">
                            <div class="feature-icon-wrap">&#127774;</div>
                            <h3>Beachfront Access</h3>
                            <p>Step from your room to white sand beaches. Private beach areas reserved exclusively for
                                our guests.</p>
                        </div>
                        <div class="feature-card">
                            <div class="feature-icon-wrap">&#128225;</div>
                            <h3>Concierge 24/7</h3>
                            <p>Our dedicated concierge team is available around the clock to fulfill your every request.
                            </p>
                        </div>
                    </div>
                </section>

                <!-- Rooms Preview Section -->
                <section class="rooms-preview">
                    <div class="section-header">
                        <span class="section-tag">Accommodations</span>
                        <h2>Our Signature Rooms</h2>
                        <p>Handcrafted spaces designed for comfort, elegance, and ocean serenity</p>
                    </div>
                    <div class="rooms-grid">
                        <div class="room-card">
                            <div class="room-image"
                                style="background-image: url('https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=800')">
                                <div class="room-price">$199 / night</div>
                                <div class="room-stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
                            </div>
                            <div class="room-info">
                                <h3>Deluxe Ocean Room</h3>
                                <p>Elegantly appointed room with a private balcony and sweeping ocean views.</p>
                                <div class="room-features">
                                    <span class="room-feature">&#128101; 2 Guests</span>
                                    <span class="room-feature">&#128716; King Bed</span>
                                    <span class="room-feature">&#128207; 35 m&sup2;</span>
                                </div>
                                <div class="room-divider"></div>
                                <div class="room-cta">
                                    <span style="font-size:0.82rem;color:#5a6a7e;">Free breakfast included</span>
                                    <a href="booking.jsp" class="room-btn">Book Now</a>
                                </div>
                            </div>
                        </div>
                        <div class="room-card">
                            <div class="room-image"
                                style="background-image: url('https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800')">
                                <div class="room-price">$349 / night</div>
                                <div class="room-stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
                            </div>
                            <div class="room-info">
                                <h3>Executive Suite</h3>
                                <p>Spacious suite with a separate living area, jacuzzi, and premium amenities.</p>
                                <div class="room-features">
                                    <span class="room-feature">&#128101; 4 Guests</span>
                                    <span class="room-feature">&#128716; King Bed</span>
                                    <span class="room-feature">&#128207; 65 m&sup2;</span>
                                </div>
                                <div class="room-divider"></div>
                                <div class="room-cta">
                                    <span style="font-size:0.82rem;color:#5a6a7e;">Complimentary spa access</span>
                                    <a href="booking.jsp" class="room-btn">Book Now</a>
                                </div>
                            </div>
                        </div>
                        <div class="room-card">
                            <div class="room-image"
                                style="background-image: url('https://images.unsplash.com/photo-1590490360182-c33d57733427?w=800')">
                                <div class="room-price">$599 / night</div>
                                <div class="room-stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
                            </div>
                            <div class="room-info">
                                <h3>Presidential Suite</h3>
                                <p>The pinnacle of luxury — panoramic ocean views and exclusive butler service.</p>
                                <div class="room-features">
                                    <span class="room-feature">&#128101; 6 Guests</span>
                                    <span class="room-feature">&#128716; 2 King Beds</span>
                                    <span class="room-feature">&#128207; 120 m&sup2;</span>
                                </div>
                                <div class="room-divider"></div>
                                <div class="room-cta">
                                    <span style="font-size:0.82rem;color:#5a6a7e;">Full butler service</span>
                                    <a href="booking.jsp" class="room-btn">Book Now</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>

                <!-- Testimonials Section -->
                <section class="testimonials">
                    <div class="section-header">
                        <span class="section-tag">Guest Stories</span>
                        <h2>What Our Guests Say</h2>
                        <p>Real experiences from real travellers who chose Ocean View Resort</p>
                    </div>
                    <div class="testimonial-grid">
                        <div class="testimonial-card">
                            <div class="testimonial-stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
                            <p class="testimonial-text">"Absolutely magnificent! The ocean view from our suite was
                                breathtaking. The staff treated us like royalty from the moment we arrived."</p>
                            <div class="testimonial-author">
                                <div class="author-avatar">S</div>
                                <div>
                                    <div class="author-name">Sarah M.</div>
                                    <div class="author-loc">&#127468;&#127463; United Kingdom</div>
                                </div>
                            </div>
                        </div>
                        <div class="testimonial-card">
                            <div class="testimonial-stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
                            <p class="testimonial-text">"Best resort experience of our lives. The spa treatments and the
                                fine dining restaurant were outstanding. We will definitely be back."</p>
                            <div class="testimonial-author">
                                <div class="author-avatar">R</div>
                                <div>
                                    <div class="author-name">Raj & Priya</div>
                                    <div class="author-loc">&#127470;&#127475; India</div>
                                </div>
                            </div>
                        </div>
                        <div class="testimonial-card">
                            <div class="testimonial-stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
                            <p class="testimonial-text">"We celebrated our anniversary here and it exceeded every
                                expectation. A truly world-class resort with an unbeatable ocean view."</p>
                            <div class="testimonial-author">
                                <div class="author-avatar">J</div>
                                <div>
                                    <div class="author-name">James T.</div>
                                    <div class="author-loc">&#127482;&#127480; United States</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>

                <!-- CTA Section -->
                <section class="cta-section">
                    <div style="position:relative;z-index:1;">
                        <div class="section-tag">Limited Availability</div>
                        <h2>Ready for an Unforgettable Escape?</h2>
                        <p>Book your stay today and enjoy exclusive early bird offers and complimentary breakfast.</p>
                        <div class="cta-buttons">
                            <a href="booking.jsp" class="btn btn-primary">&#128197; Reserve Your Room</a>
                            <a href="contact.jsp" class="btn btn-outline">&#128222; Contact Concierge</a>
                        </div>
                    </div>
                </section>

                <%@ include file="footer.jsp" %>
        </body>

        </html>