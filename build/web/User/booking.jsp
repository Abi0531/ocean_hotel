<%-- booking.jsp - Ocean View Resort 3-Step Booking Wizard --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Book Your Stay - Ocean View Resort</title>
            <meta name="description"
                content="Book your perfect ocean-view room at Ocean View Resort in just 3 simple steps.">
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
                    --success: #00c875;
                    --border: #dce8f5;
                }

                body {
                    font-family: 'Poppins', sans-serif;
                    color: var(--text-dark);
                    background: #f0f7ff;
                    min-height: 100vh;
                }

                /* ===== PAGE HEADER ===== */
                .book-hero {
                    background: linear-gradient(135deg, var(--ocean-dark) 0%, var(--ocean-mid) 100%);
                    padding: 2.5rem 2rem 4rem;
                    text-align: center;
                    color: white;
                    position: relative;
                    overflow: hidden;
                }

                .book-hero::after {
                    content: '';
                    position: absolute;
                    bottom: 0;
                    left: 0;
                    right: 0;
                    height: 60px;
                    background: linear-gradient(to top, #f0f7ff, transparent);
                }

                .book-hero-badge {
                    display: inline-block;
                    background: rgba(255, 255, 255, 0.12);
                    border: 1px solid rgba(255, 255, 255, 0.25);
                    border-radius: 50px;
                    padding: 0.3rem 1rem;
                    font-size: 0.75rem;
                    font-weight: 600;
                    letter-spacing: 2px;
                    text-transform: uppercase;
                    color: #b3e5fc;
                    margin-bottom: 0.8rem;
                }

                .book-hero h1 {
                    font-family: 'Playfair Display', serif;
                    font-size: clamp(1.8rem, 4vw, 2.8rem);
                    margin-bottom: 0.4rem;
                }

                .book-hero p {
                    color: rgba(255, 255, 255, 0.75);
                    font-size: 0.92rem;
                }

                /* ===== STEP PROGRESS ===== */
                .step-progress-wrap {
                    max-width: 680px;
                    margin: -28px auto 0;
                    position: relative;
                    z-index: 10;
                    padding: 0 1.5rem;
                }

                .step-progress {
                    background: white;
                    border-radius: 20px;
                    box-shadow: 0 8px 40px rgba(0, 0, 0, 0.1);
                    padding: 1.5rem 2rem;
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                }

                .step-item {
                    display: flex;
                    flex-direction: column;
                    align-items: center;
                    gap: 0.4rem;
                    flex: 1;
                    position: relative;
                }

                .step-item:not(:last-child)::after {
                    content: '';
                    position: absolute;
                    top: 22px;
                    left: 50%;
                    width: 100%;
                    height: 2px;
                    background: var(--border);
                    z-index: 0;
                    transition: background 0.4s;
                }

                .step-item.completed:not(:last-child)::after {
                    background: var(--ocean-blue);
                }

                .step-circle {
                    width: 44px;
                    height: 44px;
                    border-radius: 50%;
                    border: 2.5px solid var(--border);
                    background: white;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 0.95rem;
                    font-weight: 700;
                    color: var(--text-light);
                    position: relative;
                    z-index: 1;
                    transition: all 0.35s ease;
                }

                .step-item.active .step-circle {
                    border-color: var(--ocean-blue);
                    background: var(--ocean-blue);
                    color: white;
                    box-shadow: 0 4px 18px rgba(2, 119, 189, 0.4);
                }

                .step-item.completed .step-circle {
                    border-color: var(--success);
                    background: var(--success);
                    color: white;
                }

                .step-label {
                    font-size: 0.75rem;
                    font-weight: 600;
                    color: var(--text-light);
                    text-align: center;
                    white-space: nowrap;
                }

                .step-item.active .step-label {
                    color: var(--ocean-blue);
                }

                .step-item.completed .step-label {
                    color: var(--success);
                }

                /* ===== WIZARD CONTAINER ===== */
                .wizard-wrap {
                    max-width: 780px;
                    margin: 2.5rem auto 5rem;
                    padding: 0 1.5rem;
                }

                .wizard-panel {
                    display: none;
                    background: white;
                    border-radius: 22px;
                    box-shadow: 0 8px 40px rgba(0, 0, 0, 0.08);
                    padding: 2.5rem 2.5rem;
                    animation: panelIn 0.4s ease both;
                }

                .wizard-panel.active {
                    display: block;
                }

                @keyframes panelIn {
                    from {
                        opacity: 0;
                        transform: translateY(16px);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                .panel-heading {
                    margin-bottom: 2rem;
                    padding-bottom: 1.2rem;
                    border-bottom: 1.5px solid var(--border);
                }

                .panel-heading h2 {
                    font-family: 'Playfair Display', serif;
                    font-size: 1.5rem;
                    color: var(--text-dark);
                    margin-bottom: 0.3rem;
                }

                .panel-heading p {
                    color: var(--text-light);
                    font-size: 0.87rem;
                }

                /* ===== STEP 1: Room Selection ===== */
                .date-grid {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 1.2rem;
                    margin-bottom: 1.5rem;
                }

                .form-group {
                    display: flex;
                    flex-direction: column;
                    gap: 0.4rem;
                }

                .form-group label {
                    font-size: 0.78rem;
                    font-weight: 700;
                    color: var(--ocean-mid);
                    text-transform: uppercase;
                    letter-spacing: 0.6px;
                }

                .form-group input,
                .form-group select,
                .form-group textarea {
                    padding: 0.75rem 1rem;
                    border: 1.5px solid var(--border);
                    border-radius: 12px;
                    font-family: 'Poppins', sans-serif;
                    font-size: 0.9rem;
                    color: var(--text-dark);
                    background: #fafdff;
                    outline: none;
                    transition: border-color 0.25s, box-shadow 0.25s;
                }

                .form-group input:focus,
                .form-group select:focus,
                .form-group textarea:focus {
                    border-color: var(--ocean-blue);
                    box-shadow: 0 0 0 3px rgba(2, 119, 189, 0.1);
                    background: white;
                }

                .form-group.error input,
                .form-group.error select {
                    border-color: var(--coral);
                }

                .error-msg {
                    color: var(--coral);
                    font-size: 0.75rem;
                    display: none;
                }

                .form-group.error .error-msg {
                    display: block;
                }

                /* Room Type Cards */
                .room-type-section {
                    margin-bottom: 1.5rem;
                }

                .room-type-section label {
                    font-size: 0.78rem;
                    font-weight: 700;
                    color: var(--ocean-mid);
                    text-transform: uppercase;
                    letter-spacing: 0.6px;
                    display: block;
                    margin-bottom: 0.8rem;
                }

                .room-type-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
                    gap: 1rem;
                }

                .room-type-card {
                    border: 2px solid var(--border);
                    border-radius: 14px;
                    padding: 1rem;
                    cursor: pointer;
                    transition: all 0.25s ease;
                    text-align: center;
                    background: #fafdff;
                    user-select: none;
                }

                .room-type-card:hover {
                    border-color: var(--ocean-light);
                    background: var(--light-bg);
                }

                .room-type-card.selected {
                    border-color: var(--ocean-blue);
                    background: #e8f4fd;
                    box-shadow: 0 4px 16px rgba(2, 119, 189, 0.15);
                }

                .room-type-card .rt-icon {
                    font-size: 2rem;
                    margin-bottom: 0.4rem;
                }

                .room-type-card .rt-name {
                    font-size: 0.88rem;
                    font-weight: 700;
                    color: var(--text-dark);
                }

                .room-type-card .rt-price {
                    font-size: 0.78rem;
                    color: var(--text-light);
                    margin-top: 0.2rem;
                }

                .room-type-card input[type="radio"] {
                    display: none;
                }

                /* Stay summary pill */
                .stay-summary {
                    background: var(--light-bg);
                    border-radius: 14px;
                    padding: 1rem 1.4rem;
                    display: flex;
                    gap: 2rem;
                    flex-wrap: wrap;
                    margin-bottom: 1.5rem;
                }

                .stay-stat {
                    font-size: 0.85rem;
                }

                .stay-stat span {
                    display: block;
                    font-size: 0.7rem;
                    color: var(--text-light);
                    font-weight: 600;
                    text-transform: uppercase;
                    letter-spacing: 0.5px;
                }

                .stay-stat strong {
                    color: var(--text-dark);
                    font-weight: 700;
                }

                /* ===== LIVE PRICE CALCULATOR ===== */
                .price-calc-wrap {
                    display: grid;
                    grid-template-columns: 1fr auto;
                    align-items: center;
                    gap: 1rem;
                    margin-bottom: 1.5rem;
                }

                .price-calc-card {
                    background: linear-gradient(135deg, var(--ocean-dark) 0%, var(--ocean-mid) 100%);
                    border-radius: 18px;
                    padding: 1.2rem 1.6rem;
                    color: white;
                    display: flex;
                    flex-direction: column;
                    gap: 0.6rem;
                    min-width: 200px;
                    box-shadow: 0 8px 28px rgba(10, 22, 40, 0.25);
                    position: relative;
                    overflow: hidden;
                }

                .price-calc-card::before {
                    content: '\1F4B0';
                    position: absolute;
                    font-size: 6rem;
                    right: -0.8rem;
                    top: 50%;
                    transform: translateY(-50%);
                    opacity: 0.08;
                    pointer-events: none;
                }

                .calc-row {
                    display: flex;
                    justify-content: space-between;
                    font-size: 0.8rem;
                    opacity: 0.8;
                }

                .calc-row strong {
                    opacity: 1;
                    font-weight: 600;
                }

                .calc-divider {
                    height: 1px;
                    background: rgba(255, 255, 255, 0.18);
                    margin: 0.2rem 0;
                }

                .calc-total-row {
                    display: flex;
                    justify-content: space-between;
                    align-items: baseline;
                }

                .calc-total-label {
                    font-size: 0.78rem;
                    opacity: 0.75;
                }

                .calc-total-amount {
                    font-size: 1.8rem;
                    font-weight: 800;
                    color: var(--gold);
                    letter-spacing: -0.5px;
                    transition: all 0.3s ease;
                }

                .calc-note {
                    font-size: 0.72rem;
                    opacity: 0.6;
                    margin-top: -0.2rem;
                }

                @media (max-width: 600px) {
                    .price-calc-wrap {
                        grid-template-columns: 1fr;
                    }
                }

                /* ===== STEP 2: Guest Details ===== */
                .two-col {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 1.2rem;
                }

                .full-col {
                    grid-column: 1 / -1;
                }

                .section-sub {
                    font-size: 0.78rem;
                    font-weight: 700;
                    color: var(--ocean-mid);
                    text-transform: uppercase;
                    letter-spacing: 0.6px;
                    margin: 1.5rem 0 1rem;
                    padding-bottom: 0.5rem;
                    border-bottom: 1px solid var(--border);
                }

                .checkbox-group {
                    display: flex;
                    align-items: center;
                    gap: 0.6rem;
                    margin-top: 0.5rem;
                }

                .checkbox-group input[type="checkbox"] {
                    accent-color: var(--ocean-blue);
                    width: 17px;
                    height: 17px;
                    cursor: pointer;
                }

                .checkbox-group label {
                    font-size: 0.85rem;
                    color: var(--text-dark);
                    cursor: pointer;
                }

                /* ===== STEP 3: Confirmation ===== */
                .confirm-hero {
                    text-align: center;
                    padding: 1.5rem 0 2rem;
                }

                .confirm-check {
                    width: 80px;
                    height: 80px;
                    border-radius: 50%;
                    background: linear-gradient(135deg, var(--success), #00e090);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 2.2rem;
                    margin: 0 auto 1rem;
                    box-shadow: 0 8px 30px rgba(0, 200, 117, 0.35);
                    animation: popIn 0.5s cubic-bezier(.4, 2, .6, 1) both;
                }

                @keyframes popIn {
                    from {
                        transform: scale(0);
                        opacity: 0;
                    }

                    to {
                        transform: scale(1);
                        opacity: 1;
                    }
                }

                .confirm-hero h2 {
                    font-family: 'Playfair Display', serif;
                    font-size: 1.8rem;
                    color: var(--text-dark);
                    margin-bottom: 0.4rem;
                }

                .confirm-hero p {
                    color: var(--text-light);
                    font-size: 0.9rem;
                }

                .booking-summary-card {
                    background: var(--light-bg);
                    border: 1.5px solid var(--border);
                    border-radius: 18px;
                    padding: 1.5rem 1.8rem;
                    margin: 1.5rem 0;
                }

                .bs-title {
                    font-weight: 700;
                    font-size: 0.88rem;
                    color: var(--text-light);
                    text-transform: uppercase;
                    letter-spacing: 0.5px;
                    margin-bottom: 1rem;
                }

                .bs-row {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    padding: 0.55rem 0;
                    border-bottom: 1px solid var(--border);
                    font-size: 0.88rem;
                }

                .bs-row:last-child {
                    border-bottom: none;
                }

                .bs-row .bs-key {
                    color: var(--text-light);
                }

                .bs-row .bs-val {
                    font-weight: 600;
                    color: var(--text-dark);
                    text-align: right;
                }

                .bs-total {
                    background: var(--ocean-dark);
                    color: white;
                    border-radius: 14px;
                    padding: 1rem 1.8rem;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-top: 1rem;
                }

                .bs-total .total-label {
                    font-size: 0.88rem;
                    opacity: 0.8;
                }

                .bs-total .total-amount {
                    font-size: 1.5rem;
                    font-weight: 800;
                }

                .booking-ref {
                    text-align: center;
                    margin: 1.5rem 0 0.5rem;
                    font-size: 0.88rem;
                    color: var(--text-light);
                }

                .ref-number {
                    display: inline-block;
                    background: #fff;
                    border: 2px dashed var(--ocean-blue);
                    border-radius: 10px;
                    padding: 0.5rem 1.4rem;
                    font-weight: 800;
                    font-size: 1.15rem;
                    color: var(--ocean-mid);
                    letter-spacing: 3px;
                    margin-top: 0.4rem;
                }

                /* ===== NAVIGATION BUTTONS ===== */
                .wizard-actions {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-top: 2rem;
                    padding-top: 1.5rem;
                    border-top: 1.5px solid var(--border);
                    flex-wrap: wrap;
                    gap: 1rem;
                }

                .btn-back {
                    background: white;
                    border: 2px solid var(--border);
                    color: var(--text-dark);
                    padding: 0.75rem 1.8rem;
                    border-radius: 50px;
                    font-family: 'Poppins', sans-serif;
                    font-size: 0.9rem;
                    font-weight: 600;
                    cursor: pointer;
                    transition: all 0.25s;
                }

                .btn-back:hover {
                    border-color: var(--ocean-blue);
                    color: var(--ocean-blue);
                }

                .btn-next {
                    background: linear-gradient(135deg, var(--ocean-mid), var(--ocean-blue));
                    color: white;
                    padding: 0.75rem 2.4rem;
                    border: none;
                    border-radius: 50px;
                    font-family: 'Poppins', sans-serif;
                    font-size: 0.9rem;
                    font-weight: 700;
                    cursor: pointer;
                    box-shadow: 0 6px 20px rgba(2, 119, 189, 0.35);
                    transition: all 0.3s ease;
                }

                .btn-next:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 10px 30px rgba(2, 119, 189, 0.5);
                }

                .btn-confirm {
                    background: linear-gradient(135deg, var(--coral), var(--coral-dark));
                    color: white;
                    padding: 0.75rem 2.4rem;
                    border: none;
                    border-radius: 50px;
                    font-family: 'Poppins', sans-serif;
                    font-size: 0.9rem;
                    font-weight: 700;
                    cursor: pointer;
                    box-shadow: 0 6px 20px rgba(238, 90, 36, 0.35);
                    transition: all 0.3s ease;
                }

                .btn-confirm:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 10px 30px rgba(238, 90, 36, 0.5);
                }

                .btn-home {
                    background: linear-gradient(135deg, var(--success), #00a060);
                    color: white;
                    padding: 0.75rem 2.4rem;
                    border: none;
                    border-radius: 50px;
                    font-family: 'Poppins', sans-serif;
                    font-size: 0.9rem;
                    font-weight: 700;
                    cursor: pointer;
                    text-decoration: none;
                    box-shadow: 0 6px 20px rgba(0, 200, 117, 0.35);
                    transition: all 0.3s ease;
                    display: inline-block;
                }

                .btn-home:hover {
                    transform: translateY(-2px);
                }

                /* ===== RESPONSIVE ===== */
                @media (max-width: 600px) {

                    .date-grid,
                    .two-col {
                        grid-template-columns: 1fr;
                    }

                    .wizard-panel {
                        padding: 1.8rem 1.4rem;
                    }

                    .step-progress {
                        padding: 1.2rem 1rem;
                        gap: 0;
                    }

                    .step-label {
                        font-size: 0.65rem;
                    }
                }
            </style>
        </head>

        <body>

            <%@ include file="nav.jsp" %>

                <!-- Page Hero -->
                <div class="book-hero">
                    <div class="book-hero-badge">&#127754; Ocean View Resort</div>
                    <h1>Book Your Stay</h1>
                    <p>Complete your reservation in 3 simple steps</p>
                </div>

                <!-- Step Progress Indicator -->
                <div class="step-progress-wrap">
                    <div class="step-progress">
                        <div class="step-item active" id="si-1">
                            <div class="step-circle">1</div>
                            <span class="step-label">Dates &amp; Room</span>
                        </div>
                        <div class="step-item" id="si-2">
                            <div class="step-circle">2</div>
                            <span class="step-label">Guest Details</span>
                        </div>
                        <div class="step-item" id="si-3">
                            <div class="step-circle">&#10003;</div>
                            <span class="step-label">Confirmation</span>
                        </div>
                    </div>
                </div>

                <!-- Wizard Panels -->
                <div class="wizard-wrap">

                    <!-- ===== STEP 1: Dates & Room ===== -->
                    <div class="wizard-panel active" id="panel-1">
                        <div class="panel-heading">
                            <h2>&#128197; Select Your Dates &amp; Room</h2>
                            <p>Choose your check-in, check-out dates and the room type you prefer.</p>
                        </div>

                        <div class="date-grid">
                            <div class="form-group" id="fg-checkin">
                                <label for="checkInDate">Check-in Date</label>
                                <input type="date" id="checkInDate" name="checkIn">
                                <span class="error-msg">Please select a check-in date.</span>
                            </div>
                            <div class="form-group" id="fg-checkout">
                                <label for="checkOutDate">Check-out Date</label>
                                <input type="date" id="checkOutDate" name="checkOut">
                                <span class="error-msg">Check-out must be after check-in.</span>
                            </div>
                            <div class="form-group" id="fg-guests">
                                <label for="numGuests">Number of Guests</label>
                                <select id="numGuests">
                                    <option value="1">1 Guest</option>
                                    <option value="2" selected>2 Guests</option>
                                    <option value="3">3 Guests</option>
                                    <option value="4">4 Guests</option>
                                    <option value="5">5 Guests</option>
                                    <option value="6">6 Guests</option>
                                    <option value="7">7+ Guests</option>
                                </select>
                                <span class="error-msg">Please select number of guests.</span>
                            </div>
                            <div class="form-group">
                                <label for="promoCode">Promo Code (optional)</label>
                                <input type="text" id="promoCode" placeholder="e.g. OCEAN10">
                            </div>
                        </div>

                        <!-- Stay Summary + Live Price Calculator -->
                        <div class="price-calc-wrap" id="pricCalcWrap" style="display:none;">
                            <!-- Stay stats -->
                            <div class="stay-summary" id="staySummary" style="flex:1; margin-bottom:0; height:100%;">
                                <div class="stay-stat"><span>Check-in</span><strong id="sumCI">—</strong></div>
                                <div class="stay-stat"><span>Check-out</span><strong id="sumCO">—</strong></div>
                                <div class="stay-stat"><span>Nights</span><strong id="sumNights">—</strong></div>
                                <div class="stay-stat"><span>Guests</span><strong id="sumGuests">—</strong></div>
                                <div class="stay-stat"><span>Room</span><strong id="sumRoom">Standard</strong></div>
                            </div>
                            <!-- Price card -->
                            <div class="price-calc-card">
                                <div class="calc-row">
                                    <span>Rate</span>
                                    <strong id="calcRate">$129/night</strong>
                                </div>
                                <div class="calc-row">
                                    <span>Nights</span>
                                    <strong id="calcNights">1</strong>
                                </div>
                                <div class="calc-row">
                                    <span>Guests</span>
                                    <strong id="calcGuests">2</strong>
                                </div>
                                <div class="calc-divider"></div>
                                <div class="calc-total-row">
                                    <span class="calc-total-label">Est. Total</span>
                                    <span class="calc-total-amount" id="calcTotal">$129</span>
                                </div>
                                <div class="calc-note">Room charge only &bull; Excl. taxes</div>
                            </div>
                        </div>

                        <!-- Room Type Selection -->
                        <div class="room-type-section">
                            <label>Choose Room Type</label>
                            <div class="room-type-grid" id="roomTypeGrid">
                                <label class="room-type-card selected" id="rt-standard"
                                    onclick="selectRoom(this,'Standard','$129/night',129)">
                                    <input type="radio" name="roomType" value="Standard" checked>
                                    <div class="rt-icon">&#127968;</div>
                                    <div class="rt-name">Standard</div>
                                    <div class="rt-price">$129 / night</div>
                                </label>
                                <label class="room-type-card" id="rt-deluxe"
                                    onclick="selectRoom(this,'Deluxe','$199/night',199)">
                                    <input type="radio" name="roomType" value="Deluxe">
                                    <div class="rt-icon">&#127771;</div>
                                    <div class="rt-name">Deluxe</div>
                                    <div class="rt-price">$199 / night</div>
                                </label>
                                <label class="room-type-card" id="rt-suite"
                                    onclick="selectRoom(this,'Suite','$299/night',299)">
                                    <input type="radio" name="roomType" value="Suite">
                                    <div class="rt-icon">&#127754;</div>
                                    <div class="rt-name">Suite</div>
                                    <div class="rt-price">$299 / night</div>
                                </label>
                                <label class="room-type-card" id="rt-executive"
                                    onclick="selectRoom(this,'Executive','$349/night',349)">
                                    <input type="radio" name="roomType" value="Executive">
                                    <div class="rt-icon">&#11088;</div>
                                    <div class="rt-name">Executive</div>
                                    <div class="rt-price">$349 / night</div>
                                </label>
                                <label class="room-type-card" id="rt-presidential"
                                    onclick="selectRoom(this,'Presidential','$599/night',599)">
                                    <input type="radio" name="roomType" value="Presidential">
                                    <div class="rt-icon">&#128081;</div>
                                    <div class="rt-name">Presidential</div>
                                    <div class="rt-price">$599 / night</div>
                                </label>
                            </div>
                            <p id="rtError"
                                style="color:var(--coral);font-size:0.78rem;margin-top:0.6rem;display:none;">Please
                                select a room type.</p>
                        </div>

                        <div class="wizard-actions">
                            <span></span>
                            <button class="btn-next" onclick="goToStep2()">Next: Guest Details &#8594;</button>
                        </div>
                    </div>

                    <!-- ===== STEP 2: Guest Details ===== -->
                    <div class="wizard-panel" id="panel-2">
                        <div class="panel-heading">
                            <h2>&#128100; Guest Details</h2>
                            <p>Fill in the primary guest's information for your reservation.</p>
                        </div>

                        <div class="two-col">
                            <div class="form-group" id="fg-firstName">
                                <label for="firstName">First Name</label>
                                <input type="text" id="firstName" placeholder="John"
                                    value="${sessionScope.loggedInCustomer != null ? sessionScope.loggedInCustomer.firstName : ''}">
                                <span class="error-msg">First name is required.</span>
                            </div>
                            <div class="form-group" id="fg-lastName">
                                <label for="lastName">Last Name</label>
                                <input type="text" id="lastName" placeholder="Smith"
                                    value="${sessionScope.loggedInCustomer != null ? sessionScope.loggedInCustomer.lastName : ''}">
                                <span class="error-msg">Last name is required.</span>
                            </div>
                            <div class="form-group full-col" id="fg-email">
                                <label for="guestEmail">Email Address</label>
                                <input type="email" id="guestEmail" placeholder="john@example.com"
                                    value="${sessionScope.loggedInCustomer != null ? sessionScope.loggedInCustomer.email : ''}">
                                <span class="error-msg">Please enter a valid email address.</span>
                            </div>
                            <div class="form-group" id="fg-phone">
                                <label for="guestPhone">Phone / WhatsApp</label>
                                <input type="tel" id="guestPhone" placeholder="+1 234 567 8900"
                                    value="${sessionScope.loggedInCustomer != null ? sessionScope.loggedInCustomer.phone : ''}">
                                <span class="error-msg">Phone number is required.</span>
                            </div>
                            <div class="form-group" id="fg-country">
                                <label for="guestCountry">Country</label>
                                <select id="guestCountry">
                                    <option value="">— Select country —</option>
                                    <option>United States</option>
                                    <option>United Kingdom</option>
                                    <option>Australia</option>
                                    <option>Canada</option>
                                    <option>France</option>
                                    <option>Germany</option>
                                    <option>Japan</option>
                                    <option>China</option>
                                    <option>India</option>
                                    <option>Sri Lanka</option>
                                    <option>Other</option>
                                </select>
                                <span class="error-msg">Please select a country.</span>
                            </div>
                        </div>

                        <p class="section-sub">&#9889; Special Requests</p>
                        <div class="form-group">
                            <label for="specialReq">Special Requests (optional)</label>
                            <textarea id="specialReq" rows="3"
                                placeholder="Early check-in, high floor, dietary requirements..."></textarea>
                        </div>

                        <p class="section-sub">&#9989; Add-ons</p>
                        <div class="checkbox-group">
                            <input type="checkbox" id="addBreakfast" checked>
                            <label for="addBreakfast">&#9749; Daily Breakfast Buffet (+$25/person/night)</label>
                        </div>
                        <div class="checkbox-group">
                            <input type="checkbox" id="addAirport">
                            <label for="addAirport">&#128652; Airport Transfer (+$45 each way)</label>
                        </div>
                        <div class="checkbox-group">
                            <input type="checkbox" id="addSpa">
                            <label for="addSpa">&#128134; Spa Welcome Package (+$80)</label>
                        </div>

                        <div class="wizard-actions">
                            <button class="btn-back" onclick="goToStep(1)">&#8592; Back</button>
                            <button class="btn-next" onclick="goToStep3()">Review &amp; Confirm &#8594;</button>
                        </div>
                    </div>

                    <!-- ===== STEP 3: Confirmation ===== -->
                    <div class="wizard-panel" id="panel-3">
                        <div class="confirm-hero">
                            <div class="confirm-check">&#128717;</div>
                            <h2>Review Your Booking</h2>
                            <p>Please review your details below before confirming.</p>
                        </div>

                        <div class="booking-summary-card">
                            <div class="bs-title">Booking Details</div>
                            <div class="bs-row"><span class="bs-key">Room Type</span><span class="bs-val"
                                    id="cs-room">—</span></div>
                            <div class="bs-row"><span class="bs-key">Check-in</span><span class="bs-val"
                                    id="cs-checkin">—</span></div>
                            <div class="bs-row"><span class="bs-key">Check-out</span><span class="bs-val"
                                    id="cs-checkout">—</span></div>
                            <div class="bs-row"><span class="bs-key">Nights</span><span class="bs-val"
                                    id="cs-nights">—</span></div>
                            <div class="bs-row"><span class="bs-key">Guests</span><span class="bs-val"
                                    id="cs-guests">—</span></div>
                            <div class="bs-row"><span class="bs-key">Primary Guest</span><span class="bs-val"
                                    id="cs-name">—</span></div>
                            <div class="bs-row"><span class="bs-key">Email</span><span class="bs-val"
                                    id="cs-email">—</span></div>
                            <div class="bs-row"><span class="bs-key">Phone</span><span class="bs-val"
                                    id="cs-phone">—</span></div>
                            <div class="bs-row"><span class="bs-key">Add-ons</span><span class="bs-val"
                                    id="cs-addons">None</span></div>
                            <div class="bs-row"><span class="bs-key">Room Rate</span><span class="bs-val"
                                    id="cs-roomrate">—</span></div>
                            <div class="bs-row"><span class="bs-key">Add-on Cost</span><span class="bs-val"
                                    id="cs-addoncost">$0</span></div>
                        </div>
                        <div class="bs-total">
                            <span class="total-label">Estimated Total</span>
                            <span class="total-amount" id="cs-total">$0</span>
                        </div>

                        <div class="booking-ref" id="refSection" style="display:none;">
                            <p>Your Booking Reference</p>
                            <div class="ref-number" id="refNumber">—</div>
                            <p style="margin-top:0.8rem; color:var(--success);">&#10003; Booking confirmed! A
                                confirmation email has been sent.</p>
                        </div>

                        <div class="wizard-actions" id="confirmActions">
                            <button class="btn-back" onclick="goToStep(2)">&#8592; Back</button>
                            <button class="btn-confirm" onclick="confirmBooking()">&#128197; Confirm Booking</button>
                        </div>
                        <div class="wizard-actions" id="doneActions" style="display:none; justify-content:center;">
                            <a href="rooms.jsp" class="btn-home">&#127754; Browse More Rooms</a>
                            <a href="home.jsp" class="btn-home"
                                style="background:linear-gradient(135deg,var(--ocean-mid),var(--ocean-blue));">&#127968;
                                Back to Home</a>
                        </div>
                    </div>

                </div><!-- end wizard-wrap -->

                <%@ include file="footer.jsp" %>

                    <script>
                        // ===== State =====
                        let selectedRoomType = 'Standard';
                        let selectedRoomPrice = 129;
                        let nights = 0;

                        // ===== Date init =====
                        (function () {
                            const today = new Date().toISOString().split('T')[0];
                            const inEl = document.getElementById('checkInDate');
                            const outEl = document.getElementById('checkOutDate');
                            inEl.min = today;
                            outEl.min = today;
                            inEl.value = today;
                            const tmr = new Date(); tmr.setDate(tmr.getDate() + 1);
                            outEl.value = tmr.toISOString().split('T')[0];
                            updateSummary();

                            // Pre-fill from URL params (e.g. from rooms.jsp search)
                            const params = new URLSearchParams(window.location.search);
                            if (params.get('checkIn')) inEl.value = params.get('checkIn');
                            if (params.get('checkOut')) outEl.value = params.get('checkOut');
                            if (params.get('guests')) document.getElementById('numGuests').value = params.get('guests');
                            updateSummary();

                            inEl.addEventListener('change', function () {
                                if (outEl.value <= inEl.value) {
                                    const next = new Date(inEl.value); next.setDate(next.getDate() + 1);
                                    outEl.value = next.toISOString().split('T')[0];
                                }
                                outEl.min = inEl.value;
                                updateSummary();
                            });
                            outEl.addEventListener('change', updateSummary);
                            document.getElementById('numGuests').addEventListener('change', updateSummary);
                        })();

                        function updateSummary() {
                            const ci = document.getElementById('checkInDate').value;
                            const co = document.getElementById('checkOutDate').value;
                            const g = document.getElementById('numGuests').value;
                            if (!ci || !co || co <= ci) {
                                document.getElementById('pricCalcWrap').style.display = 'none';
                                nights = 0; return;
                            }
                            const d1 = new Date(ci), d2 = new Date(co);
                            nights = Math.round((d2 - d1) / 86400000);

                            // Stay stats
                            document.getElementById('sumCI').textContent = formatDate(ci);
                            document.getElementById('sumCO').textContent = formatDate(co);
                            document.getElementById('sumNights').textContent = nights + (nights === 1 ? ' night' : ' nights');
                            document.getElementById('sumGuests').textContent = g + (parseInt(g) === 1 ? ' guest' : ' guests');
                            document.getElementById('sumRoom').textContent = selectedRoomType;

                            // Price card
                            document.getElementById('calcRate').textContent = '$' + selectedRoomPrice + '/night';
                            document.getElementById('calcNights').textContent = nights;
                            document.getElementById('calcGuests').textContent = g;
                            const total = selectedRoomPrice * nights;
                            document.getElementById('calcTotal').textContent = '$' + total.toLocaleString();

                            document.getElementById('pricCalcWrap').style.display = 'grid';
                        }

                        function formatDate(d) {
                            const dt = new Date(d + 'T00:00:00');
                            return dt.toLocaleDateString('en-US', { day: 'numeric', month: 'short', year: 'numeric' });
                        }

                        function selectRoom(card, name, priceLabel, price) {
                            document.querySelectorAll('.room-type-card').forEach(c => c.classList.remove('selected'));
                            card.classList.add('selected');
                            selectedRoomType = name;
                            selectedRoomPrice = price;
                            updateSummary(); // recalculate total on room change
                        }

                        // ===== Step Navigation =====
                        function goToStep(n) {
                            document.querySelectorAll('.wizard-panel').forEach(p => p.classList.remove('active'));
                            document.getElementById('panel-' + n).classList.add('active');
                            // Progress indicator
                            [1, 2, 3].forEach(i => {
                                const si = document.getElementById('si-' + i);
                                si.classList.remove('active', 'completed');
                                if (i < n) si.classList.add('completed');
                                if (i === n) si.classList.add('active');
                            });
                            window.scrollTo({ top: 0, behavior: 'smooth' });
                        }

                        function goToStep2() {
                            // Validate step 1
                            let valid = true;
                            const ci = document.getElementById('checkInDate').value;
                            const co = document.getElementById('checkOutDate').value;
                            clearError('fg-checkin'); clearError('fg-checkout');

                            if (!ci) { showError('fg-checkin'); valid = false; }
                            if (!co || co <= ci) { showError('fg-checkout'); valid = false; }
                            if (!valid) return;
                            goToStep(2);
                        }

                        function goToStep3() {
                            // Validate step 2
                            let valid = true;
                            const fields = [
                                { id: 'firstName', fg: 'fg-firstName', check: v => v.trim().length > 0 },
                                { id: 'lastName', fg: 'fg-lastName', check: v => v.trim().length > 0 },
                                { id: 'guestEmail', fg: 'fg-email', check: v => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v) },
                                { id: 'guestPhone', fg: 'fg-phone', check: v => v.trim().length >= 6 },
                                { id: 'guestCountry', fg: 'fg-country', check: v => v.trim().length > 0 }
                            ];
                            fields.forEach(f => {
                                clearError(f.fg);
                                if (!f.check(document.getElementById(f.id).value)) { showError(f.fg); valid = false; }
                            });
                            if (!valid) return;

                            // Populate confirmation step
                            populateConfirm();
                            goToStep(3);
                        }

                        function populateConfirm() {
                            const ci = document.getElementById('checkInDate').value;
                            const co = document.getElementById('checkOutDate').value;
                            const g = document.getElementById('numGuests').value;
                            const fn = document.getElementById('firstName').value.trim();
                            const ln = document.getElementById('lastName').value.trim();

                            document.getElementById('cs-room').textContent = selectedRoomType;
                            document.getElementById('cs-checkin').textContent = formatDate(ci);
                            document.getElementById('cs-checkout').textContent = formatDate(co);
                            document.getElementById('cs-nights').textContent = nights + ' night' + (nights !== 1 ? 's' : '');
                            document.getElementById('cs-guests').textContent = g;
                            document.getElementById('cs-name').textContent = fn + ' ' + ln;
                            document.getElementById('cs-email').textContent = document.getElementById('guestEmail').value;
                            document.getElementById('cs-phone').textContent = document.getElementById('guestPhone').value;

                            // Add-ons
                            const addons = [];
                            let addonCost = 0;
                            if (document.getElementById('addBreakfast').checked) { addons.push('Breakfast'); addonCost += 25 * parseInt(g) * nights; }
                            if (document.getElementById('addAirport').checked) { addons.push('Airport Transfer'); addonCost += 45; }
                            if (document.getElementById('addSpa').checked) { addons.push('Spa Package'); addonCost += 80; }
                            document.getElementById('cs-addons').textContent = addons.length ? addons.join(', ') : 'None';
                            document.getElementById('cs-addoncost').textContent = '$' + addonCost;

                            const roomTotal = selectedRoomPrice * nights;
                            document.getElementById('cs-roomrate').textContent = '$' + selectedRoomPrice + ' × ' + nights + ' nights = $' + roomTotal;
                            document.getElementById('cs-total').textContent = '$' + (roomTotal + addonCost);
                        }

                        function confirmBooking() {
                            // Generate booking reference
                            const ref = 'OVR-' + Math.random().toString(36).substr(2, 6).toUpperCase();
                            document.getElementById('refSection').style.display = 'block';
                            document.getElementById('refNumber').textContent = ref;
                            document.getElementById('confirmActions').style.display = 'none';
                            document.getElementById('doneActions').style.display = 'flex';
                            // Update confirm icon to checkmark
                            document.querySelector('.confirm-check').innerHTML = '&#10003;';
                        }

                        // ===== Helpers =====
                        function showError(fgId) { document.getElementById(fgId).classList.add('error'); }
                        function clearError(fgId) { document.getElementById(fgId).classList.remove('error'); }
                    </script>

        </body>

        </html>