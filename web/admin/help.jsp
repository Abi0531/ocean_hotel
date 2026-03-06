<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>User Manual & Help | Ocean View Resort Admin</title>

        <!-- Admin CSS -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/css/admin.css">

        <!-- Font Awesome for Icons -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

        <style>
            :root {
                --help-bg: #f0f4f8;
                --help-card-bg: #ffffff;
                --help-accent: #1a73e8;
            }

            .help-container {
                max-width: 1100px;
                margin: 0 auto;
            }

            /* Welcome Header */
            .help-hero {
                background: linear-gradient(135deg, #1a73e8 0%, #0d47a1 100%);
                color: white;
                padding: 40px;
                border-radius: 15px;
                margin-bottom: 30px;
                text-align: center;
                box-shadow: 0 10px 30px rgba(26, 115, 232, 0.2);
            }

            .help-hero h1 {
                font-size: 2.2rem;
                margin-bottom: 10px;
            }

            .help-hero p {
                opacity: 0.9;
                font-size: 1.1rem;
            }

            /* Navigation Tabs */
            .help-tabs {
                display: flex;
                gap: 10px;
                overflow-x: auto;
                padding-bottom: 10px;
                margin-bottom: 30px;
                scrollbar-width: none;
            }

            .help-tab {
                padding: 12px 25px;
                background: white;
                border-radius: 50px;
                white-space: nowrap;
                cursor: pointer;
                font-weight: 600;
                color: #555;
                box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
                transition: all 0.3s;
                border: 1px solid transparent;
            }

            .help-tab.active {
                background: var(--admin-primary);
                color: white;
            }

            /* Step Cards */
            .step-section {
                display: none;
                animation: fadeIn 0.5s ease;
            }

            .step-section.active {
                display: block;
            }

            @keyframes fadeIn {
                from {
                    opacity: 0;
                    transform: translateY(10px);
                }

                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .instruction-card {
                background: white;
                border-radius: 12px;
                padding: 30px;
                margin-bottom: 25px;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
                display: flex;
                gap: 25px;
                align-items: flex-start;
            }

            .step-number {
                background: var(--help-accent);
                color: white;
                width: 40px;
                height: 40px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                font-weight: bold;
                flex-shrink: 0;
                font-size: 1.2rem;
            }

            .step-content h3 {
                margin-top: 5px;
                margin-bottom: 10px;
                color: var(--admin-secondary);
            }

            .step-content p {
                color: #666;
                line-height: 1.6;
                margin-bottom: 15px;
            }

            .visual-hint {
                background: #f8f9fa;
                padding: 10px 15px;
                border-radius: 6px;
                border-left: 4px solid #ffca28;
                font-size: 0.9rem;
                color: #444;
                display: inline-flex;
                align-items: center;
                gap: 10px;
            }

            /* Simplified Icon Grid for Non-English Users */
            .icon-guide {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
                gap: 20px;
                margin-top: 40px;
            }

            .icon-item {
                background: white;
                padding: 20px;
                border-radius: 10px;
                text-align: center;
                border: 1px solid #eee;
            }

            .icon-item i {
                font-size: 2rem;
                color: var(--admin-primary);
                margin-bottom: 10px;
                display: block;
            }

            .icon-item span {
                font-weight: 600;
                font-size: 0.9rem;
                display: block;
                margin-bottom: 5px;
            }

            .icon-item small {
                color: #888;
                display: block;
            }

            .btn-action-help {
                padding: 6px 12px;
                border-radius: 4px;
                font-size: 0.8rem;
                font-weight: bold;
                color: white;
                display: inline-block;
            }

            @media (max-width: 768px) {
                .instruction-card {
                    flex-direction: column;
                    gap: 15px;
                }
            }
        </style>
    </head>

    <body>

        <%@ include file="sidebar.jsp" %>

            <div class="main-wrapper">
                <%@ include file="nav.jsp" %>

                    <main class="content-area">
                        <div class="help-container">

                            <!-- Hero Section -->
                            <div class="help-hero">
                                <h1>Admin User Guide</h1>
                                <p>Simple steps to manage Ocean View Resort effectively. No technical knowledge
                                    required!</p>
                            </div>

                            <!-- Tabs for Categories -->
                            <div class="help-tabs">
                                <div class="help-tab active" data-target="billing">💰 Billing & Money</div>
                                <div class="help-tab" data-target="booking">📅 Bookings & Guests</div>
                                <div class="help-tab" data-target="rooms">🏨 Room Setup</div>
                                <div class="help-tab" data-target="scanner">📷 QR Check-in</div>
                                <div class="help-tab" data-target="icons">💡 Icon Cheat-Sheet</div>
                            </div>

                            <!-- BILLING SECTION -->
                            <div id="billing" class="step-section active">
                                <div class="instruction-card">
                                    <div class="step-number">1</div>
                                    <div class="step-content">
                                        <h3>Go to Bookings</h3>
                                        <p>Find the <b>"Bookings"</b> link in the left sidebar menu. This shows all
                                            people currently staying or about to stay.</p>
                                        <div class="visual-hint"><i class="fas fa-search"></i> Look for the <i
                                                class="fas fa-calendar-check"></i> icon.</div>
                                    </div>
                                </div>
                                <div class="instruction-card">
                                    <div class="step-number">2</div>
                                    <div class="step-content">
                                        <h3>Click the "Bill" Button</h3>
                                        <p>In the list of guests, look for the blue button labeled <b>"Bill"</b> on the
                                            right side of their name. This creates their final invoice.</p>
                                    </div>
                                </div>
                                <div class="instruction-card">
                                    <div class="step-number">3</div>
                                    <div class="step-content">
                                        <h3>Send or Print</h3>
                                        <p>On the bill page, you can choose:</p>
                                        <ul style="margin-left: 20px; color: #666; margin-bottom: 10px;">
                                            <li><b>Send Email:</b> Sends a professional bill to the guest's email.</li>
                                            <li><b>Download PDF:</b> Saves a copy to your computer.</li>
                                            <li><b>Print:</b> Prints a paper copy for the guest.</li>
                                        </ul>
                                    </div>
                                </div>
                            </div>

                            <!-- BOOKING SECTION -->
                            <div id="booking" class="step-section">
                                <div class="instruction-card">
                                    <div class="step-number">1</div>
                                    <div class="step-content">
                                        <h3>Pending Reservations</h3>
                                        <p>New requests arrive in <b>"Reservations"</b>. You must check if the details
                                            are correct.</p>
                                    </div>
                                </div>
                                <div class="instruction-card">
                                    <div class="step-number">2</div>
                                    <div class="step-content">
                                        <h3>Confirming a Guest</h3>
                                        <p>Click the <span class="btn-action-help"
                                                style="background:#2ecc71;">Confirm</span> button to accept them. This
                                            moves them to the <b>"Bookings"</b> list automatically.</p>
                                    </div>
                                </div>
                            </div>

                            <!-- ROOMS SECTION -->
                            <div id="rooms" class="step-section">
                                <div class="instruction-card">
                                    <div class="step-number">1</div>
                                    <div class="step-content">
                                        <h3>Adding New Rooms</h3>
                                        <p>Use <b>"Room Management"</b>. Click the yellow button at the top to add a new
                                            room number to the system.</p>
                                    </div>
                                </div>
                                <div class="instruction-card">
                                    <div class="step-number">2</div>
                                    <div class="step-content">
                                        <h3>Cleaning/Maintenance</h3>
                                        <p>If a room is broken or being cleaned, click <b>"Edit"</b> and change status
                                            to <b>"Maintenance"</b> so no one can book it.</p>
                                    </div>
                                </div>
                            </div>

                            <!-- SCANNER SECTION -->
                            <div id="scanner" class="step-section">
                                <div class="instruction-card">
                                    <div class="step-number">1</div>
                                    <div class="step-content">
                                        <h3>Open the Scanner</h3>
                                        <p>Click <b>"Scan QR Check-in"</b>. Allow the computer to use your camera when
                                            the box pops up.</p>
                                    </div>
                                </div>
                                <div class="instruction-card">
                                    <div class="step-number">2</div>
                                    <div class="step-content">
                                        <h3>Scan the Guest Email</h3>
                                        <p>Hold the guest's confirmation QR code (from their email) in front of the
                                            camera. The system will automatically check them in!</p>
                                    </div>
                                </div>
                            </div>

                            <!-- ICON CHEAT SHEET -->
                            <div id="icons" class="step-section">
                                <h2 style="text-align: center; color: var(--admin-secondary); margin-bottom: 20px;">What
                                    do these icons mean?</h2>
                                <div class="icon-guide">
                                    <div class="icon-item">
                                        <i class="fas fa-bed"></i>
                                        <span>Room</span>
                                        <small>Hotel Bedroom</small>
                                    </div>
                                    <div class="icon-item">
                                        <i class="fas fa-calendar-alt"></i>
                                        <span>Reservation</span>
                                        <small>Planned Visit</small>
                                    </div>
                                    <div class="icon-item">
                                        <i class="fas fa-calendar-check"></i>
                                        <span>Booking</span>
                                        <small>Confirmed Stay</small>
                                    </div>
                                    <div class="icon-item">
                                        <i class="fas fa-qrcode"></i>
                                        <span>Camera/Scan</span>
                                        <small>Check-in Guest</small>
                                    </div>
                                    <div class="icon-item">
                                        <i class="fas fa-envelope"></i>
                                        <span>Message</span>
                                        <small>Customer Question</small>
                                    </div>
                                    <div class="icon-item">
                                        <i class="fas fa-users"></i>
                                        <span>Customers</span>
                                        <small>People details</small>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </main>

                    <%@ include file="footer.jsp" %>
            </div>

            <script>
                // Tab Switching Logic
                document.querySelectorAll('.help-tab').forEach(tab => {
                    tab.addEventListener('click', () => {
                        // Remove active class from all
                        document.querySelectorAll('.help-tab').forEach(t => t.classList.remove('active'));
                        document.querySelectorAll('.step-section').forEach(s => s.classList.remove('active'));

                        // Add active class to clicked
                        tab.classList.add('active');
                        const target = tab.getAttribute('data-target');
                        document.getElementById(target).classList.add('active');
                    });
                });
            </script>

    </body>

    </html>