<%-- rooms.jsp - Ocean View Resort Rooms Page --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.RoomType" %>
<%@ page import="dao.RoomTypeDAO" %>
<%@ page import="service.RoomTypeService" %>
<%@ page import="util.DBConnection" %>
<%@ page import="java.sql.Connection" %>

<%
    // Fetch distinct Room Types List
    List<RoomType> displayRoomTypes = null;

    try {
        Connection conn = DBConnection.getDatabaseConnection();
        RoomTypeDAO rtDao = new RoomTypeDAO(conn);
        RoomTypeService rtService = new RoomTypeService(rtDao);
        displayRoomTypes = rtService.getAllRoomTypes();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rooms &amp; Suites - Ocean View Resort</title>
    <meta name="description"
        content="Browse our luxury ocean-view rooms and suites at Ocean View Resort. Find your perfect stay.">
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
            background: #f8faff;
            overflow-x: hidden;
        }

        /* ===== PAGE HERO ===== */
        .page-hero {
            background: linear-gradient(135deg, rgba(10, 22, 40, 0.82) 0%, rgba(13, 59, 110, 0.7) 100%),
                url('https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=1920') center/cover no-repeat;
            min-height: 520px;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
            position: relative;
            overflow: hidden;
            padding: 3rem 1.5rem;
        }

        .page-hero::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            height: 80px;
            background: linear-gradient(to top, #f8faff, transparent);
        }

        .page-hero-content {
            position: relative;
            z-index: 1;
            animation: fadeUp 0.9s ease both;
        }

        @keyframes fadeUp {
            from {
                opacity: 0;
                transform: translateY(25px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .page-badge {
            display: inline-block;
            background: rgba(255, 255, 255, 0.12);
            border: 1px solid rgba(255, 255, 255, 0.3);
            backdrop-filter: blur(8px);
            border-radius: 50px;
            padding: 0.35rem 1.1rem;
            font-size: 0.78rem;
            font-weight: 500;
            letter-spacing: 2.5px;
            text-transform: uppercase;
            color: #b3e5fc;
            margin-bottom: 1.1rem;
        }

        .page-hero h1 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(2rem, 5vw, 3.5rem);
            font-weight: 700;
            margin-bottom: 0.8rem;
        }

        .page-hero p {
            font-size: 1rem;
            color: rgba(255, 255, 255, 0.82);
        }

        /* ===== SEARCH BAR ===== */
        .search-bar-wrap {
            background: white;
            box-shadow: 0 8px 40px rgba(0, 0, 0, 0.12);
            border-radius: 80px;
            padding: 0.6rem 0.6rem 0.6rem 1.6rem;
            display: flex;
            align-items: center;
            gap: 0;
            max-width: 820px;
            width: 100%;
            margin: 2rem auto 0;
            flex-wrap: nowrap;
        }

        .search-field {
            display: flex;
            flex-direction: column;
            flex: 1;
            padding: 0.4rem 1.2rem;
            border-right: 1.5px solid #e4edf6;
            min-width: 0;
        }

        .search-field:last-of-type {
            border-right: none;
        }

        .search-field label {
            font-size: 0.72rem;
            font-weight: 700;
            color: var(--ocean-mid);
            letter-spacing: 0.8px;
            text-transform: uppercase;
            margin-bottom: 0.2rem;
            white-space: nowrap;
        }

        .search-field input,
        .search-field select {
            border: none;
            outline: none;
            font-family: 'Poppins', sans-serif;
            font-size: 0.9rem;
            font-weight: 500;
            color: var(--text-dark);
            background: transparent;
            width: 100%;
            cursor: pointer;
        }

        .search-field select option {
            color: var(--text-dark);
        }

        .search-field input[type="date"]::-webkit-calendar-picker-indicator {
            opacity: 0.5;
            cursor: pointer;
        }

        .search-submit-btn {
            flex-shrink: 0;
            background: linear-gradient(135deg, var(--coral), var(--coral-dark));
            color: white;
            border: none;
            padding: 0.9rem 1.8rem;
            border-radius: 60px;
            font-family: 'Poppins', sans-serif;
            font-size: 0.9rem;
            font-weight: 700;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            box-shadow: 0 6px 20px rgba(238, 90, 36, 0.4);
            transition: all 0.3s ease;
            white-space: nowrap;
        }

        .search-submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(238, 90, 36, 0.55);
        }

        .search-divider {
            width: 1px;
            height: 40px;
            background: #e4edf6;
        }

        @media (max-width: 700px) {
            .search-bar-wrap {
                flex-direction: column;
                border-radius: 22px;
                padding: 1rem 1.2rem;
                gap: 0.5rem;
                align-items: stretch;
            }

            .search-field {
                border-right: none;
                border-bottom: 1.5px solid #e4edf6;
                padding: 0.4rem 0;
            }

            .search-field:last-of-type {
                border-bottom: none;
            }

            .search-submit-btn {
                border-radius: 12px;
                justify-content: center;
            }
        }

        /* ===== FILTER BAR ===== */
        .filter-bar {
            background: white;
            box-shadow: 0 4px 25px rgba(0, 0, 0, 0.08);
            padding: 1.2rem 2rem;
            position: sticky;
            top: 72px;
            z-index: 100;
        }

        .filter-inner {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            align-items: center;
            gap: 1rem;
            flex-wrap: wrap;
        }

        .filter-label {
            font-size: 0.82rem;
            font-weight: 600;
            color: var(--text-light);
            letter-spacing: 0.5px;
        }

        .filter-btn {
            padding: 0.5rem 1.3rem;
            border-radius: 50px;
            border: 1.5px solid #e0e8f0;
            background: white;
            font-family: 'Poppins', sans-serif;
            font-size: 0.85rem;
            font-weight: 500;
            color: var(--text-dark);
            cursor: pointer;
            transition: all 0.25s ease;
        }

        .filter-btn:hover,
        .filter-btn.active {
            background: var(--ocean-mid);
            border-color: var(--ocean-mid);
            color: white;
        }

        /* ===== ROOMS CONTAINER ===== */
        .rooms-section {
            padding: 4rem 2rem 6rem;
        }

        .rooms-container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .section-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 2.5rem;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .section-title-group h2 {
            font-family: 'Playfair Display', serif;
            font-size: 1.8rem;
            color: var(--text-dark);
        }

        .section-title-group p {
            color: var(--text-light);
            font-size: 0.88rem;
            margin-top: 0.3rem;
        }

        .room-count {
            font-size: 0.85rem;
            color: var(--text-light);
            background: var(--light-bg);
            padding: 0.45rem 1.1rem;
            border-radius: 50px;
            font-weight: 500;
        }

        /* ===== ROOM CARDS ===== */
        .rooms-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(370px, 1fr));
            gap: 2.2rem;
        }

        .room-card {
            background: white;
            border-radius: 22px;
            overflow: hidden;
            box-shadow: 0 6px 25px rgba(0, 0, 0, 0.08);
            transition: transform 0.35s ease, box-shadow 0.35s ease;
            display: flex;
            flex-direction: column;
        }

        .room-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 55px rgba(13, 59, 110, 0.15);
        }

        .room-image {
            height: 250px;
            background-size: cover;
            background-position: center;
            position: relative;
            overflow: hidden;
        }

        .room-image img-overlay {
            transition: transform 0.5s ease;
        }

        .room-card:hover .room-image {
            background-size: 110%;
        }

        .room-image::after {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(to top, rgba(0, 0, 0, 0.6) 0%, transparent 55%);
        }

        .room-badge {
            position: absolute;
            top: 16px;
            left: 16px;
            z-index: 1;
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .badge-type {
            display: inline-block;
            background: rgba(13, 59, 110, 0.85);
            backdrop-filter: blur(6px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            color: #b3e5fc;
            font-size: 0.72rem;
            font-weight: 600;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            padding: 0.3rem 0.8rem;
            border-radius: 50px;
        }

        .badge-popular {
            display: inline-block;
            background: linear-gradient(135deg, #ff6b6b, #ee5a24);
            color: white;
            font-size: 0.7rem;
            font-weight: 700;
            padding: 0.25rem 0.7rem;
            border-radius: 50px;
        }

        .room-price {
            position: absolute;
            bottom: 16px;
            right: 16px;
            z-index: 1;
            text-align: right;
        }

        .price-amount {
            display: block;
            font-size: 1.4rem;
            font-weight: 800;
            color: white;
            line-height: 1;
        }

        .price-per {
            font-size: 0.72rem;
            color: rgba(255, 255, 255, 0.75);
        }

        .room-stars {
            position: absolute;
            bottom: 16px;
            left: 16px;
            color: var(--gold);
            font-size: 0.85rem;
            z-index: 1;
            letter-spacing: 2px;
        }

        .room-info {
            padding: 1.8rem;
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        .room-info h3 {
            font-family: 'Playfair Display', serif;
            font-size: 1.35rem;
            color: var(--text-dark);
            margin-bottom: 0.5rem;
        }

        .room-info p {
            color: var(--text-light);
            font-size: 0.87rem;
            line-height: 1.75;
            margin-bottom: 1.3rem;
        }

        .room-features {
            display: flex;
            gap: 0.6rem;
            flex-wrap: wrap;
            margin-bottom: 1.4rem;
        }

        .room-feature {
            display: inline-flex;
            align-items: center;
            gap: 0.3rem;
            font-size: 0.8rem;
            color: var(--text-light);
            background: var(--light-bg);
            padding: 0.3rem 0.8rem;
            border-radius: 50px;
            font-weight: 500;
        }

        .room-amenities {
            display: flex;
            gap: 0.8rem;
            margin-bottom: 1.5rem;
            flex-wrap: wrap;
        }

        .amenity {
            font-size: 1.1rem;
        }

        .room-divider {
            height: 1px;
            background: linear-gradient(90deg, #e8f0f8, transparent);
            margin: auto 0 1.5rem;
        }

        .room-cta {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 1rem;
        }

        .room-details-link {
            font-size: 0.85rem;
            color: var(--ocean-blue);
            font-weight: 500;
            text-decoration: none;
            transition: color 0.2s;
        }

        .room-details-link:hover {
            color: var(--ocean-mid);
        }

        .room-btn {
            background: linear-gradient(135deg, var(--ocean-mid), var(--ocean-blue));
            color: white;
            padding: 0.65rem 1.6rem;
            border-radius: 50px;
            font-size: 0.87rem;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(2, 119, 189, 0.3);
            white-space: nowrap;
        }

        .room-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(2, 119, 189, 0.5);
        }

        /* ===== BOOKING BANNER ===== */
        .booking-banner {
            background: linear-gradient(135deg, var(--ocean-dark), var(--ocean-mid));
            border-radius: 24px;
            padding: 3rem;
            margin: 3rem 0 0;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 2rem;
            flex-wrap: wrap;
            position: relative;
            overflow: hidden;
        }

        .booking-banner::before {
            content: '&#127754;';
            position: absolute;
            font-size: 18rem;
            opacity: 0.04;
            right: -2rem;
            top: 50%;
            transform: translateY(-50%);
            pointer-events: none;
        }

        .banner-text h3 {
            font-family: 'Playfair Display', serif;
            font-size: 1.7rem;
            color: white;
            margin-bottom: 0.5rem;
        }

        .banner-text p {
            color: rgba(255, 255, 255, 0.75);
            font-size: 0.92rem;
        }

        .banner-btn {
            background: linear-gradient(135deg, var(--coral), var(--coral-dark));
            color: white;
            padding: 0.9rem 2.2rem;
            border-radius: 50px;
            font-size: 0.95rem;
            font-weight: 700;
            text-decoration: none;
            box-shadow: 0 6px 25px rgba(238, 90, 36, 0.45);
            transition: all 0.3s ease;
            white-space: nowrap;
            flex-shrink: 0;
        }

        .banner-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 35px rgba(238, 90, 36, 0.6);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .rooms-grid {
                grid-template-columns: 1fr;
            }

            .booking-banner {
                flex-direction: column;
                text-align: center;
            }

            .filter-inner {
                gap: 0.6rem;
            }
        }
    </style>
</head>

<body>

    <%@ include file="nav.jsp" %>

    <!-- Page Hero -->
    <section class="page-hero">
        <div class="page-hero-content"
            style="width:100%; max-width:900px; padding:0 1.5rem;">
            <div class="page-badge">&#127754; Ocean View Resort</div>
            <h1>Rooms &amp; Suites</h1>
            <p>Discover your perfect ocean sanctuary &mdash; from cozy rooms
                to grand presidential suites
            </p>

            <!-- Search / Availability Bar -->
            <div class="search-bar-wrap" id="availabilitySearchBar">
                <div class="search-field">
                    <label for="checkInDate">&#128197; Check-in</label>
                    <input type="date" id="checkInDate" name="checkIn"
                        aria-label="Check-in date">
                </div>
                <div class="search-field">
                    <label for="checkOutDate">&#128197; Check-out</label>
                    <input type="date" id="checkOutDate" name="checkOut"
                        aria-label="Check-out date">
                </div>
                <div class="search-field">
                    <label for="numGuests">&#128101; Guests</label>
                    <select id="numGuests" name="guests"
                        aria-label="Number of guests">
                        <option value="1">1 Guest</option>
                        <option value="2" selected>2 Guests</option>
                        <option value="3">3 Guests</option>
                        <option value="4">4 Guests</option>
                        <option value="5">5 Guests</option>
                        <option value="6">6 Guests</option>
                        <option value="7">7+ Guests</option>
                    </select>
                </div>
                <button class="search-submit-btn"
                    onclick="searchAvailability()">
                    &#128269; Search
                </button>
            </div>
            <div id="searchError"
                style="color:#ffd700; font-size:0.82rem; margin-top:0.6rem; display:none;">
            </div>
        </div>
    </section>

    <!-- Filter Bar -->
    <div class="filter-bar">
        <div class="filter-inner">
            <span class="filter-label">Filter by:</span>
            <button class="filter-btn active"
                onclick="filterRooms('all', this)">All Rooms</button>
            <% if (displayRoomTypes != null) { 
                for (RoomType rt : displayRoomTypes) { 
                    String catFilter = rt.getTypeName().toLowerCase().replace(" ", "-"); %>
                <button class="filter-btn"
                    onclick="filterRooms('<%= catFilter %>', this)">
                    <%= rt.getTypeName() %>
                </button>
            <% } 
               } %>
        </div>
    </div>

    <!-- Rooms Section -->
    <section class="rooms-section">
        <div class="rooms-container">

            <div class="section-header">
                <div class="section-title-group">
                    <h2>Available Accommodations</h2>
                    <p>All rates include complimentary breakfast and Wi-Fi
                    </p>
                </div>
                <span class="room-count" id="roomCount">
                    <%= displayRoomTypes != null ? displayRoomTypes.size() : 0 %>
                    Room Types Available
                </span>
            </div>

            <div class="rooms-grid" id="roomsGrid">

                <% if (displayRoomTypes != null && !displayRoomTypes.isEmpty()) { 
                    for (RoomType rt : displayRoomTypes) { 
                        String category = rt.getTypeName().toLowerCase().replace(" ", "-");
                        String imageUrl = "images/rooms/placeholder.jpg";
                        if (rt.getImageUrl() != null && !rt.getImageUrl().isEmpty()) { 
                            imageUrl = rt.getImageUrl(); 
                        }
                        String imageFullUrl = request.getContextPath() + "/" + imageUrl;
                %>
                <!-- Dynamic Room Card -->
                <div class="room-card" data-category="<%= category %>">
                    <div class="room-image"
                        style="background-image: url('<%= imageFullUrl %>')">

                        <div class="room-badge">
                            <span class="badge-type">
                                <%= rt.getTypeName() %>
                            </span>
                        </div>
                        <div class="room-stars">
                            &#9733;&#9733;&#9733;&#9733;
                        </div>
                        <div class="room-price">
                            <span class="price-amount">$<%=
                                String.format("%.2f", rt.getBasePrice()) %></span>
                            <span class="price-per">per night</span>
                        </div>
                    </div>
                    <div class="room-info">
                        <h3>
                            <%= rt.getTypeName() %>
                        </h3>
                        <p>
                            <%= rt.getDescription() != null ?
                                rt.getDescription() : "A comfortable and luxurious stay awaits you." %>
                        </p>
                        <div class="room-features">
                            <span class="room-feature">&#128101; <%=
                                rt.getMaxAdults() %> Guests</span>
                            <span class="room-feature">&#128716; <%=
                                rt.getBedType() != null ? rt.getBedType() : "Standard Bed" %></span>
                            <span class="room-feature">&#128273; <%=
                                rt.getTotalRooms() %> Available</span>
                        </div>
                        <div class="room-amenities">
                            <span class="amenity"
                                title="Free Wi-Fi">&#128225;</span>
                            <span class="amenity"
                                title="Air Conditioning">&#10052;</span>
                            <span class="amenity"
                                title="Room Service">&#127860;</span>
                            <span class="amenity"
                                title="TV">&#128250;</span>
                        </div>
                        <div class="room-divider"></div>
                        <div class="room-cta">
                            <a href="#" class="room-details-link">View
                                details &rarr;</a>
                            <% if (session.getAttribute("loggedInCustomer") != null) { %>
                                <a href="booking.jsp?type=<%= rt.getTypeId() %>"
                                    class="room-btn">&#128197; Book Now</a>
                            <% } else { 
                                String loginRedirect = request.getContextPath() + "/login.jsp?redirect=" + 
                                    request.getContextPath() + "/booking.jsp?type=" + rt.getTypeId();
                            %>
                                <a href="<%= loginRedirect %>"
                                    class="room-btn"
                                    onclick="alert('Please login first to book a room.');">&#128197;
                                    Book Now</a>
                            <% } %>
                        </div>
                    </div>
                </div>
                <% } } else { %>
                    <div
                        style="grid-column: 1 / -1; text-align: center; padding: 40px; background: #fff; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05);">
                        <i class="fas fa-bed"
                            style="font-size: 3rem; color: #ccc; margin-bottom: 15px;"></i>
                        <h3 style="color: var(--ocean-mid);">No Rooms
                            Currently Available</h3>
                        <p style="color: var(--text-light);">We are fully
                            booked or updating our inventory. Please check
                            back later.</p>
                    </div>
                <% } %>

            </div>

            <!-- Booking Banner -->
            <div class="booking-banner">
                <div class="banner-text">
                    <h3>Not Sure Which Room to Choose?</h3>
                    <p>Our expert concierge team is available 24/7 to help
                        you find your perfect stay.</p>
                </div>
                <a href="contact.jsp" class="banner-btn">&#128222; Talk to
                    Concierge</a>
            </div>

        </div>
    </section>

    <%@ include file="footer.jsp" %>

    <script>
        // ========== AVAILABILITY SEARCH ==========
        (function setMinDates() {
            const today = new Date().toISOString().split('T')[0];
            const inp = document.getElementById('checkInDate');
            const out = document.getElementById('checkOutDate');
            inp.min = today;
            out.min = today;
            // default check-in = today, check-out = tomorrow
            inp.value = today;
            const tmr = new Date();
            tmr.setDate(tmr.getDate() + 1);
            out.value = tmr.toISOString().split('T')[0];
            inp.addEventListener('change', function () {
                if (out.value <= inp.value) {
                    const next = new Date(inp.value);
                    next.setDate(next.getDate() + 1);
                    out.value = next.toISOString().split('T')[0];
                }
            });
        })();

        function searchAvailability() {
            const checkIn = document.getElementById('checkInDate').value;
            const checkOut = document.getElementById('checkOutDate').value;
            const guests = document.getElementById('numGuests').value;
            const errEl = document.getElementById('searchError');

            errEl.style.display = 'none';

            if (!checkIn || !checkOut) {
                errEl.textContent = 'Please select both check-in and check-out dates.';
                errEl.style.display = 'block';
                return;
            }
            if (checkOut <= checkIn) {
                errEl.textContent = 'Check-out date must be after check-in date.';
                errEl.style.display = 'block';
                return;
            }

            const guestNum = parseInt(guests);

            // Filter cards by guest capacity embedded in the feature tags
            const cards = document.querySelectorAll('.room-card');
            let visible = 0;
            cards.forEach(card => {
                const featureEl = card.querySelector('.room-feature');
                // Extract max guest count from the first feature chip (e.g. "2 Guests")
                let cap = 10;
                card.querySelectorAll('.room-feature').forEach(f => {
                    const m = f.textContent.match(/(\d+)\s*Guest/);
                    if (m) cap = parseInt(m[1]);
                });
                if (guestNum <= cap) {
                    card.style.display = 'flex';
                    card.style.animation = 'none';
                    setTimeout(() => { card.style.animation = 'fadeUp 0.4s ease both'; }, 10);
                    visible++;
                    // Update Book Now links with search params
                    card.querySelectorAll('a.room-btn').forEach(a => {
                        const params = '&checkIn=' + encodeURIComponent(checkIn)
                            + '&checkOut=' + encodeURIComponent(checkOut)
                            + '&guests=' + encodeURIComponent(guests);

                        // If the link is a login redirect, we must append the params to the embedded booking.jsp URL
                        if (a.href.includes('login.jsp?redirect=')) {
                            const baseUrl = a.href.split('&checkIn=')[0]; // strip old params if they exist
                            a.href = baseUrl + params;
                        } else {
                            const baseUrl = a.href.split('&checkIn=')[0]; // strip old params if they exist
                            // Ensure we append using & since the base URL already has ?type=...
                            a.href = baseUrl + params;
                        }
                    });
                } else {
                    card.style.display = 'none';
                }
            });

            // Reset filter buttons to "All"
            document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
            document.querySelector('.filter-btn').classList.add('active');
            document.getElementById('roomCount').textContent =
                visible + ' Room' + (visible !== 1 ? 's' : '') + ' Available';

            // Scroll down to rooms section smoothly
            document.querySelector('.rooms-section').scrollIntoView({ behavior: 'smooth' });
        }

        // ========== ROOM TYPE FILTER ==========
        function filterRooms(category, btn) {
            // Toggle active state on buttons
            document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');

            const cards = document.querySelectorAll('.room-card');
            let visibleCount = 0;

            cards.forEach(card => {
                if (category === 'all' || card.dataset.category === category) {
                    card.style.display = 'flex';
                    card.style.animation = 'none';
                    setTimeout(() => { card.style.animation = 'fadeUp 0.4s ease both'; }, 10);
                    visibleCount++;
                } else {
                    card.style.display = 'none';
                }
            });

            document.getElementById('roomCount').textContent = visibleCount + ' Room' + (visibleCount !== 1 ? 's' : '') + ' Available';
        }
    </script>

</body>

</html>