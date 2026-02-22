 <%-- 
    Document   : home
    Created on : 19 Feb 2026, 11:18:26 am
    Author     : keeth
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LuxStay Hotel - Your Luxury Escape</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.6;
            color: #333;
        }

        /* Hero Section */
        .hero {
            background: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), 
                        url('https://images.unsplash.com/photo-1566073271433-0ab51e6b4c9e?w=1600') center/cover;
            height: 90vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
            position: relative;
        }

        .hero-content {
            max-width: 800px;
            padding: 2rem;
            animation: fadeInUp 1s ease;
        }

        .hero h2 {
            font-size: 3.5rem;
            margin-bottom: 1rem;
            font-weight: 700;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
        }

        .hero p {
            font-size: 1.4rem;
            margin-bottom: 2rem;
            text-shadow: 1px 1px 2px rgba(0,0,0,0.5);
        }

        .cta-buttons {
            display: flex;
            gap: 1rem;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            padding: 1rem 2.5rem;
            font-size: 1.1rem;
            border: none;
            border-radius: 30px;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
            font-weight: 600;
            display: inline-block;
        }

        .btn-primary {
            background-color: #ff6b6b;
            color: white;
        }

        .btn-primary:hover {
            background-color: #ff5252;
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(255, 107, 107, 0.3);
        }

        .btn-secondary {
            background-color: transparent;
            color: white;
            border: 2px solid white;
        }

        .btn-secondary:hover {
            background-color: white;
            color: #1e3c72;
            transform: translateY(-3px);
        }

        /* Features Section */
        .features {
            padding: 5rem 2rem;
            background-color: #f8f9fa;
        }

        .section-title {
            text-align: center;
            margin-bottom: 3rem;
        }

        .section-title h2 {
            font-size: 2.5rem;
            color: #1e3c72;
            margin-bottom: 0.5rem;
        }

        .section-title p {
            font-size: 1.1rem;
            color: #666;
        }

        .features-grid {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 2rem;
        }

        .feature-card {
            background: white;
            padding: 2rem;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }

        .feature-icon {
            font-size: 3rem;
            margin-bottom: 1rem;
        }

        .feature-card h3 {
            color: #1e3c72;
            margin-bottom: 1rem;
            font-size: 1.5rem;
        }

        .feature-card p {
            color: #666;
            line-height: 1.8;
        }

        /* Rooms Preview Section */
        .rooms-preview {
            padding: 5rem 2rem;
            background: white;
        }

        .rooms-grid {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 2rem;
        }

        .room-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }

        .room-card:hover {
            transform: scale(1.03);
        }

        .room-image {
            height: 250px;
            background-size: cover;
            background-position: center;
            position: relative;
        }

        .room-price {
            position: absolute;
            top: 20px;
            right: 20px;
            background-color: #ff6b6b;
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 25px;
            font-weight: 600;
        }

        .room-info {
            padding: 1.5rem;
        }

        .room-info h3 {
            color: #1e3c72;
            margin-bottom: 0.5rem;
            font-size: 1.5rem;
        }

        .room-info p {
            color: #666;
            margin-bottom: 1rem;
        }

        .room-features {
            display: flex;
            gap: 1rem;
            margin-bottom: 1rem;
            flex-wrap: wrap;
        }

        .room-feature {
            font-size: 0.9rem;
            color: #555;
        }

        /* Call to Action Section */
        .cta-section {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            color: white;
            padding: 5rem 2rem;
            text-align: center;
        }

        .cta-section h2 {
            font-size: 2.5rem;
            margin-bottom: 1rem;
        }

        .cta-section p {
            font-size: 1.2rem;
            margin-bottom: 2rem;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }

        /* Footer */
        .footer {
            background-color: #1a1a1a;
            color: white;
            padding: 3rem 2rem 1rem;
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
        }

        .footer-section p,
        .footer-section a {
            color: #ccc;
            text-decoration: none;
            display: block;
            margin-bottom: 0.5rem;
        }

        .footer-section a:hover {
            color: #ff6b6b;
        }

        .footer-bottom {
            text-align: center;
            padding-top: 2rem;
            border-top: 1px solid #333;
            color: #888;
        }

        /* Animations */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Responsive */
        @media (max-width: 768px) {
            .hero h2 {
                font-size: 2.5rem;
            }

            .hero p {
                font-size: 1.1rem;
            }

            .section-title h2 {
                font-size: 2rem;
            }

            .cta-buttons {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <!-- Include Navigation -->
    <%@ include file="nav.jsp" %>

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-content">
            <h2>Experience Luxury & Comfort</h2>
            <p>Discover your perfect escape in the heart of paradise</p>
            <div class="cta-buttons">
                <a href="booking.jsp" class="btn btn-primary">Book Your Stay</a>
                <a href="rooms.jsp" class="btn btn-secondary">Explore Rooms</a>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features">
        <div class="section-title">
            <h2>Why Choose LuxStay Hotel?</h2>
            <p>Experience world-class amenities and exceptional service</p>
        </div>
        <div class="features-grid">
            <div class="feature-card">
                <div class="feature-icon">🏊</div>
                <h3>Infinity Pool</h3>
                <p>Relax and unwind in our stunning rooftop infinity pool with panoramic city views</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🍽️</div>
                <h3>Fine Dining</h3>
                <p>Savor exquisite cuisine prepared by our award-winning chefs at our signature restaurants</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">💆</div>
                <h3>Luxury Spa</h3>
                <p>Rejuvenate your body and mind with our premium spa treatments and wellness facilities</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🏋️</div>
                <h3>Fitness Center</h3>
                <p>Stay active with our state-of-the-art gym equipped with the latest fitness technology</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🚗</div>
                <h3>Free Parking</h3>
                <p>Complimentary valet parking service available for all our guests 24/7</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">📶</div>
                <h3>High-Speed WiFi</h3>
                <p>Stay connected with complimentary high-speed internet throughout the property</p>
            </div>
        </div>
    </section>

    <!-- Rooms Preview Section -->
    <section class="rooms-preview">
        <div class="section-title">
            <h2>Our Luxury Rooms</h2>
            <p>Choose from our selection of elegant accommodations</p>
        </div>
        <div class="rooms-grid">
            <div class="room-card">
                <div class="room-image" style="background-image: url('https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=800')">
                    <div class="room-price">$199/night</div>
                </div>
                <div class="room-info">
                    <h3>Deluxe Room</h3>
                    <p>Elegant room with modern amenities and stunning city views</p>
                    <div class="room-features">
                        <span class="room-feature">👥 2 Guests</span>
                        <span class="room-feature">🛏️ King Bed</span>
                        <span class="room-feature">📏 35 m²</span>
                    </div>
                    <a href="booking.jsp" class="btn btn-primary">Book Now</a>
                </div>
            </div>
            <div class="room-card">
                <div class="room-image" style="background-image: url('https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800')">
                    <div class="room-price">$349/night</div>
                </div>
                <div class="room-info">
                    <h3>Executive Suite</h3>
                    <p>Spacious suite with separate living area and premium amenities</p>
                    <div class="room-features">
                        <span class="room-feature">👥 4 Guests</span>
                        <span class="room-feature">🛏️ King Bed</span>
                        <span class="room-feature">📏 65 m²</span>
                    </div>
                    <a href="booking.jsp" class="btn btn-primary">Book Now</a>
                </div>
            </div>
            <div class="room-card">
                <div class="room-image" style="background-image: url('https://images.unsplash.com/photo-1590490360182-c33d57733427?w=800')">
                    <div class="room-price">$599/night</div>
                </div>
                <div class="room-info">
                    <h3>Presidential Suite</h3>
                    <p>Ultimate luxury with panoramic views and exclusive services</p>
                    <div class="room-features">
                        <span class="room-feature">👥 6 Guests</span>
                        <span class="room-feature">🛏️ 2 King Beds</span>
                        <span class="room-feature">📏 120 m²</span>
                    </div>
                    <a href="booking.jsp" class="btn btn-primary">Book Now</a>
                </div>
            </div>
        </div>
    </section>

    <!-- Call to Action Section -->
    <section class="cta-section">
        <h2>Ready for an Unforgettable Experience?</h2>
        <p>Book your stay today and enjoy exclusive member benefits and special offers</p>
        <a href="booking.jsp" class="btn btn-primary">Reserve Your Room</a>
    </section>

    <!-- Include Footer -->
    <%@ include file="footer.jsp" %>
</body>
</html>

