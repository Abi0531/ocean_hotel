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
            <style>
                * {
                    margin: 0;
                    padding: 0;
                    box-sizing: border-box;
                }

                :root {
                    --ocean-dark: #0a1628;
                    --ocean-mid: #0d3b6e;
                    --ocean-blue: #0277bd;
                    --ocean-light: #4fc3f7;
                    --coral: #ff6b6b;
                    --coral-dark: #ee5a24;
                    --gold: #ffd700;
                    --text-dark: #1a2a4a;
                    --text-light: #5a6a7e;
                    --white: #ffffff;
                    --light-bg: #f0f7ff;
                }

                body {
                    font-family: 'Poppins', sans-serif;
                    color: var(--text-dark);
                    line-height: 1.6;
                    overflow-x: hidden;
                }

                /* ===== HERO SECTION ===== */
                .hero {
                    position: relative;
                    height: 100vh;
                    min-height: 650px;
                    background: linear-gradient(160deg, rgba(9, 18, 40, 0.75) 0%, rgba(13, 59, 110, 0.55) 100%),
                        url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=1920') center/cover no-repeat;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    text-align: center;
                    color: white;
                    overflow: hidden;
                }

                .hero::before {
                    content: '';
                    position: absolute;
                    bottom: 0;
                    left: 0;
                    right: 0;
                    height: 120px;
                    background: linear-gradient(to top, #f0f7ff, transparent);
                    z-index: 1;
                }

                .hero-content {
                    position: relative;
                    z-index: 2;
                    max-width: 820px;
                    padding: 2rem;
                    animation: heroFadeUp 1.2s ease both;
                }

                @keyframes heroFadeUp {
                    from {
                        opacity: 0;
                        transform: translateY(40px);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                .hero-badge {
                    display: inline-block;
                    background: rgba(255, 255, 255, 0.15);
                    border: 1px solid rgba(255, 255, 255, 0.3);
                    backdrop-filter: blur(8px);
                    border-radius: 50px;
                    padding: 0.4rem 1.2rem;
                    font-size: 0.82rem;
                    font-weight: 500;
                    letter-spacing: 2px;
                    text-transform: uppercase;
                    margin-bottom: 1.5rem;
                    color: #b3e5fc;
                }

                .hero h1 {
                    font-family: 'Playfair Display', serif;
                    font-size: clamp(2.8rem, 6vw, 5rem);
                    font-weight: 700;
                    line-height: 1.15;
                    margin-bottom: 1.2rem;
                    text-shadow: 0 2px 20px rgba(0, 0, 0, 0.4);
                }

                .hero h1 span {
                    background: linear-gradient(135deg, #81d4fa, #b3e5fc);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                    background-clip: text;
                }

                .hero p {
                    font-size: 1.15rem;
                    margin-bottom: 2.5rem;
                    color: rgba(255, 255, 255, 0.88);
                    max-width: 550px;
                    margin-left: auto;
                    margin-right: auto;
                }

                .cta-buttons {
                    display: flex;
                    gap: 1rem;
                    justify-content: center;
                    flex-wrap: wrap;
                }

                .btn {
                    padding: 0.85rem 2.2rem;
                    font-size: 0.95rem;
                    font-weight: 600;
                    border: none;
                    border-radius: 50px;
                    cursor: pointer;
                    text-decoration: none;
                    transition: all 0.3s ease;
                    display: inline-flex;
                    align-items: center;
                    gap: 0.5rem;
                    letter-spacing: 0.3px;
                }

                .btn-primary {
                    background: linear-gradient(135deg, var(--coral), var(--coral-dark));
                    color: white;
                    box-shadow: 0 6px 25px rgba(238, 90, 36, 0.45);
                }

                .btn-primary:hover {
                    transform: translateY(-3px);
                    box-shadow: 0 12px 35px rgba(238, 90, 36, 0.6);
                }

                .btn-outline {
                    background: rgba(255, 255, 255, 0.1);
                    border: 1.5px solid rgba(255, 255, 255, 0.55);
                    color: white;
                    backdrop-filter: blur(8px);
                }

                .btn-outline:hover {
                    background: rgba(255, 255, 255, 0.22);
                    border-color: white;
                    transform: translateY(-3px);
                }

                /* Scroll indicator */
                .scroll-indicator {
                    position: absolute;
                    bottom: 140px;
                    left: 50%;
                    transform: translateX(-50%);
                    z-index: 2;
                    display: flex;
                    flex-direction: column;
                    align-items: center;
                    gap: 6px;
                    color: rgba(255, 255, 255, 0.6);
                    font-size: 0.75rem;
                    letter-spacing: 1px;
                    animation: bounce 2s infinite;
                }

                .scroll-dot {
                    width: 6px;
                    height: 6px;
                    border-radius: 50%;
                    background: rgba(255, 255, 255, 0.6);
                }

                @keyframes bounce {

                    0%,
                    100% {
                        transform: translateX(-50%) translateY(0);
                    }

                    50% {
                        transform: translateX(-50%) translateY(8px);
                    }
                }

                /* ===== STATS BAR ===== */
                .stats-bar {
                    background: white;
                    padding: 2rem;
                    box-shadow: 0 4px 30px rgba(0, 0, 0, 0.1);
                    position: relative;
                    z-index: 3;
                }

                .stats-inner {
                    max-width: 1100px;
                    margin: 0 auto;
                    display: flex;
                    justify-content: space-around;
                    flex-wrap: wrap;
                    gap: 1.5rem;
                }

                .stat-item {
                    text-align: center;
                }

                .stat-number {
                    font-size: 2.2rem;
                    font-weight: 800;
                    background: linear-gradient(135deg, var(--ocean-mid), var(--ocean-light));
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                    background-clip: text;
                    line-height: 1;
                }

                .stat-label {
                    font-size: 0.82rem;
                    color: var(--text-light);
                    font-weight: 500;
                    letter-spacing: 0.5px;
                    margin-top: 0.3rem;
                }

                /* ===== SECTION STYLES ===== */
                .section-header {
                    text-align: center;
                    margin-bottom: 3.5rem;
                }

                .section-tag {
                    display: inline-block;
                    font-size: 0.78rem;
                    font-weight: 600;
                    letter-spacing: 3px;
                    text-transform: uppercase;
                    color: var(--ocean-blue);
                    background: rgba(4, 119, 189, 0.1);
                    padding: 0.4rem 1rem;
                    border-radius: 50px;
                    margin-bottom: 1rem;
                }

                .section-header h2 {
                    font-family: 'Playfair Display', serif;
                    font-size: clamp(1.8rem, 4vw, 2.8rem);
                    color: var(--text-dark);
                    margin-bottom: 0.8rem;
                }

                .section-header p {
                    color: var(--text-light);
                    font-size: 1rem;
                    max-width: 520px;
                    margin: 0 auto;
                }

                /* ===== FEATURES SECTION ===== */
                .features {
                    padding: 6rem 2rem;
                    background: var(--light-bg);
                }

                .features-grid {
                    max-width: 1200px;
                    margin: 0 auto;
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                    gap: 2rem;
                }

                .feature-card {
                    background: white;
                    padding: 2.5rem 2rem;
                    border-radius: 20px;
                    text-align: center;
                    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.06);
                    transition: transform 0.35s ease, box-shadow 0.35s ease;
                    border: 1px solid rgba(0, 0, 0, 0.04);
                    position: relative;
                    overflow: hidden;
                }

                .feature-card::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 4px;
                    background: linear-gradient(90deg, var(--ocean-mid), var(--ocean-light));
                    transform: scaleX(0);
                    transition: transform 0.3s ease;
                }

                .feature-card:hover {
                    transform: translateY(-10px);
                    box-shadow: 0 20px 50px rgba(13, 59, 110, 0.12);
                }

                .feature-card:hover::before {
                    transform: scaleX(1);
                }

                .feature-icon-wrap {
                    width: 75px;
                    height: 75px;
                    border-radius: 20px;
                    background: linear-gradient(135deg, #e3f2fd, #bbdefb);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    margin: 0 auto 1.5rem;
                    font-size: 2rem;
                }

                .feature-card h3 {
                    font-size: 1.2rem;
                    font-weight: 700;
                    color: var(--text-dark);
                    margin-bottom: 0.8rem;
                }

                .feature-card p {
                    color: var(--text-light);
                    font-size: 0.9rem;
                    line-height: 1.8;
                }

                /* ===== ROOMS SECTION ===== */
                .rooms-preview {
                    padding: 6rem 2rem;
                    background: white;
                }

                .rooms-grid {
                    max-width: 1200px;
                    margin: 0 auto;
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(360px, 1fr));
                    gap: 2rem;
                }

                .room-card {
                    border-radius: 22px;
                    overflow: hidden;
                    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.1);
                    transition: transform 0.35s ease, box-shadow 0.35s ease;
                    background: white;
                }

                .room-card:hover {
                    transform: translateY(-8px);
                    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.18);
                }

                .room-image {
                    height: 260px;
                    background-size: cover;
                    background-position: center;
                    position: relative;
                    overflow: hidden;
                }

                .room-image::after {
                    content: '';
                    position: absolute;
                    inset: 0;
                    background: linear-gradient(to top, rgba(0, 0, 0, 0.55), transparent 60%);
                }

                .room-price {
                    position: absolute;
                    top: 18px;
                    right: 18px;
                    background: linear-gradient(135deg, var(--coral), var(--coral-dark));
                    color: white;
                    padding: 0.4rem 1rem;
                    border-radius: 50px;
                    font-weight: 700;
                    font-size: 0.88rem;
                    z-index: 1;
                    box-shadow: 0 4px 15px rgba(238, 90, 36, 0.4);
                }

                .room-stars {
                    position: absolute;
                    bottom: 18px;
                    left: 18px;
                    color: var(--gold);
                    font-size: 0.9rem;
                    z-index: 1;
                }

                .room-info {
                    padding: 1.8rem;
                }

                .room-info h3 {
                    font-family: 'Playfair Display', serif;
                    font-size: 1.4rem;
                    color: var(--text-dark);
                    margin-bottom: 0.5rem;
                }

                .room-info p {
                    color: var(--text-light);
                    font-size: 0.9rem;
                    margin-bottom: 1.2rem;
                }

                .room-features {
                    display: flex;
                    gap: 1rem;
                    margin-bottom: 1.5rem;
                    flex-wrap: wrap;
                }

                .room-feature {
                    display: inline-flex;
                    align-items: center;
                    gap: 0.35rem;
                    font-size: 0.82rem;
                    color: var(--text-light);
                    background: var(--light-bg);
                    padding: 0.3rem 0.8rem;
                    border-radius: 50px;
                    font-weight: 500;
                }

                .room-divider {
                    height: 1px;
                    background: #f0f0f0;
                    margin-bottom: 1.5rem;
                }

                .room-cta {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                }

                .room-btn {
                    background: linear-gradient(135deg, var(--ocean-mid), var(--ocean-blue));
                    color: white;
                    padding: 0.6rem 1.5rem;
                    border-radius: 50px;
                    font-size: 0.88rem;
                    font-weight: 600;
                    text-decoration: none;
                    transition: all 0.3s ease;
                    box-shadow: 0 4px 15px rgba(2, 119, 189, 0.35);
                }

                .room-btn:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 8px 25px rgba(2, 119, 189, 0.5);
                }

                /* ===== CTA SECTION ===== */
                .cta-section {
                    background: linear-gradient(135deg, var(--ocean-dark) 0%, var(--ocean-mid) 60%, var(--ocean-blue) 100%);
                    color: white;
                    padding: 7rem 2rem;
                    text-align: center;
                    position: relative;
                    overflow: hidden;
                }

                .cta-section::before {
                    content: '🌊';
                    position: absolute;
                    font-size: 25rem;
                    opacity: 0.03;
                    top: 50%;
                    left: 50%;
                    transform: translate(-50%, -50%);
                    pointer-events: none;
                }

                .cta-section .section-tag {
                    color: var(--ocean-light);
                    background: rgba(79, 195, 247, 0.15);
                }

                .cta-section h2 {
                    font-family: 'Playfair Display', serif;
                    font-size: clamp(2rem, 4vw, 3rem);
                    margin-bottom: 1.2rem;
                }

                .cta-section p {
                    font-size: 1.05rem;
                    color: rgba(255, 255, 255, 0.8);
                    max-width: 550px;
                    margin: 0 auto 2.5rem;
                }

                /* ===== TESTIMONIAL ===== */
                .testimonials {
                    padding: 6rem 2rem;
                    background: var(--light-bg);
                }

                .testimonial-grid {
                    max-width: 1100px;
                    margin: 0 auto;
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                    gap: 2rem;
                }

                .testimonial-card {
                    background: white;
                    border-radius: 18px;
                    padding: 2rem;
                    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.06);
                    border: 1px solid rgba(0, 0, 0, 0.04);
                }

                .testimonial-stars {
                    color: var(--gold);
                    font-size: 1rem;
                    margin-bottom: 1rem;
                }

                .testimonial-text {
                    font-size: 0.92rem;
                    color: var(--text-light);
                    line-height: 1.8;
                    margin-bottom: 1.5rem;
                    font-style: italic;
                }

                .testimonial-author {
                    display: flex;
                    align-items: center;
                    gap: 0.8rem;
                }

                .author-avatar {
                    width: 44px;
                    height: 44px;
                    border-radius: 50%;
                    background: linear-gradient(135deg, var(--ocean-mid), var(--ocean-light));
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 1.2rem;
                    font-weight: 700;
                    color: white;
                    flex-shrink: 0;
                }

                .author-name {
                    font-weight: 600;
                    font-size: 0.92rem;
                    color: var(--text-dark);
                }

                .author-loc {
                    font-size: 0.78rem;
                    color: var(--text-light);
                }

                /* ===== RESPONSIVE ===== */
                @media (max-width: 768px) {
                    .stats-inner {
                        gap: 2rem;
                    }

                    .rooms-grid {
                        grid-template-columns: 1fr;
                    }

                    .cta-buttons {
                        flex-direction: column;
                        align-items: center;
                    }
                }
            </style>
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