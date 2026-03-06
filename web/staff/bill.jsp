<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Guest Bill | Ocean View Resort</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/css/admin.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
        <style>
            .bill-container {
                background-color: #fff;
                padding: 50px;
                border-radius: 8px;
                box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
                max-width: 900px;
                margin: 20px auto;
                position: relative;
            }

            .bill-header {
                display: flex;
                justify-content: space-between;
                border-bottom: 2px solid #eee;
                padding-bottom: 20px;
                margin-bottom: 30px;
            }

            .hotel-info h1 {
                color: var(--admin-primary);
                margin: 0;
                font-size: 2rem;
            }

            .bill-title {
                text-align: right;
            }

            .bill-title h2 {
                margin: 0;
                color: #555;
                font-size: 1.8rem;
            }

            .info-grid {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 40px;
                margin-bottom: 40px;
            }

            .info-section h3 {
                border-bottom: 1px solid #eee;
                padding-bottom: 8px;
                margin-bottom: 12px;
                color: var(--admin-secondary);
                font-size: 1.1rem;
            }

            .info-row {
                margin-bottom: 5px;
                font-size: 0.95rem;
            }

            .info-label {
                font-weight: 600;
                color: #666;
                width: 120px;
                display: inline-block;
            }

            .bill-table {
                width: 100%;
                border-collapse: collapse;
                margin-bottom: 30px;
            }

            .bill-table th {
                background-color: #f8f9fa;
                padding: 12px;
                text-align: left;
                border-bottom: 2px solid #dee2e6;
            }

            .bill-table td {
                padding: 12px;
                border-bottom: 1px solid #dee2e6;
            }

            .text-right {
                text-align: right;
            }

            .total-section {
                display: flex;
                justify-content: flex-end;
                margin-top: 20px;
            }

            .total-box {
                width: 300px;
            }

            .total-row {
                display: flex;
                justify-content: space-between;
                padding: 10px 0;
                font-size: 1rem;
            }

            .grand-total {
                font-size: 1.4rem;
                font-weight: 700;
                color: var(--admin-primary);
                border-top: 2px solid #eee;
                margin-top: 10px;
                padding-top: 15px;
            }

            .bill-footer {
                margin-top: 50px;
                text-align: center;
                color: #999;
                font-size: 0.9rem;
                border-top: 1px solid #eee;
                padding-top: 20px;
            }

            @media (max-width: 768px) {
                .bill-container {
                    padding: 20px;
                    margin: 10px;
                }

                .bill-header {
                    flex-direction: column;
                    text-align: center;
                    gap: 15px;
                }

                .bill-title {
                    text-align: center;
                }

                .info-grid {
                    grid-template-columns: 1fr;
                    gap: 20px;
                }

                .action-bar {
                    flex-wrap: wrap;
                }

                .total-section {
                    justify-content: center;
                }

                .total-box {
                    width: 100%;
                }
            }

            .action-bar {
                display: flex;
                gap: 10px;
                justify-content: center;
                margin-bottom: 20px;
                background: #fff;
                padding: 15px;
                border-radius: 8px;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            }

            .btn-bill {
                padding: 10px 20px;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                font-weight: 600;
                display: flex;
                align-items: center;
                gap: 8px;
                transition: all 0.2s;
            }

            .btn-print {
                background: #34495e;
                color: white;
            }

            .btn-download {
                background: #27ae60;
                color: white;
            }

            .btn-email {
                background: #2980b9;
                color: white;
            }

            .btn-back {
                background: #95a5a6;
                color: white;
                text-decoration: none;
            }

            .btn-bill:hover {
                opacity: 0.9;
                transform: translateY(-1px);
            }

            @media print {

                .sidebar,
                .nav-header,
                .action-bar,
                .breadcrumb,
                .footer {
                    display: none !important;
                }

                .main-wrapper {
                    margin-left: 0 !important;
                    padding: 0 !important;
                }

                .bill-container {
                    box-shadow: none;
                    border: none;
                    width: 100%;
                    max-width: 100%;
                    margin: 0;
                    padding: 20px;
                }

                body {
                    background: white;
                }
            }
        </style>
    </head>

    <body>
        <%@ include file="sidebar.jsp" %>
            <div class="main-wrapper">
                <%@ include file="nav.jsp" %>
                    <main class="content-area">
                        <div class="breadcrumb" style="margin-bottom: 20px;">
                            <a href="dashboard.jsp">Home</a> / <a href="reservation.jsp">Reservations</a> / Bill
                        </div>

                        <div class="action-bar">
                            <a href="reservation.jsp" class="btn-bill btn-back"><i class="fas fa-arrow-left"></i>
                                Back</a>
                            <button class="btn-bill btn-print" onclick="window.print()"><i class="fas fa-print"></i>
                                Print</button>
                            <button class="btn-bill btn-download" onclick="downloadPDF()"><i
                                    class="fas fa-download"></i> Download PDF</button>
                            <button class="btn-bill btn-email" id="emailBtn" onclick="sendInvoice()"><i
                                    class="fas fa-envelope"></i> Send Email</button>
                        </div>

                        <div class="bill-container" id="printableBill">
                            <div class="bill-header">
                                <div class="hotel-info">
                                    <h1>OCEAN VIEW RESORT</h1>
                                    <p>123 Beachfront Blvd, Coastal Road<br>
                                        Phone: +94 11 234 5678<br>
                                        Email: info@oceanview.com</p>
                                </div>
                                <div class="bill-title">
                                    <h2>INVOICE</h2>
                                    <p>Ref: <span id="billRef" style="font-weight:700;">---</span><br>
                                        Date: <span id="billDate">---</span></p>
                                </div>
                            </div>

                            <div class="info-grid">
                                <div class="info-section">
                                    <h3>Customer Info</h3>
                                    <div class="info-row"><span class="info-label">Name:</span> <span
                                            id="guestName">---</span></div>
                                    <div class="info-row"><span class="info-label">Email:</span> <span
                                            id="guestEmail">---</span></div>
                                    <div class="info-row"><span class="info-label">Phone:</span> <span
                                            id="guestPhone">---</span></div>
                                    <div class="info-row"><span class="info-label">Country:</span> <span
                                            id="guestCountry">---</span></div>
                                </div>
                                <div class="info-section">
                                    <h3>Stay Info</h3>
                                    <div class="info-row"><span class="info-label">Check-in:</span> <span
                                            id="checkIn">---</span></div>
                                    <div class="info-row"><span class="info-label">Check-out:</span> <span
                                            id="checkOut">---</span></div>
                                    <div class="info-row"><span class="info-label">Nights:</span> <span
                                            id="nights">---</span></div>
                                    <div class="info-row"><span class="info-label">Group:</span> <span id="guests">---
                                            Guests</span></div>
                                </div>
                            </div>

                            <table class="bill-table">
                                <thead>
                                    <tr>
                                        <th>Description</th>
                                        <th class="text-right">Rate</th>
                                        <th class="text-right">Price</th>
                                    </tr>
                                </thead>
                                <tbody id="billItems">
                                    <!-- Dynamic content -->
                                </tbody>
                            </table>

                            <div class="total-section">
                                <div class="total-box">
                                    <div class="total-row">
                                        <span>Room Total:</span>
                                        <span id="roomTotal">LKR 0</span>
                                    </div>
                                    <div class="total-row" id="addOnsRow" style="display:none;">
                                        <span>Add-ons:</span>
                                        <span id="addOnTotal">LKR 0</span>
                                    </div>
                                    <div class="total-row grand-total">
                                        <span>Grand Total:</span>
                                        <span id="grandTotal">LKR 0</span>
                                    </div>
                                </div>
                            </div>

                            <div class="bill-footer">
                                <p>Terms: This is a computer-generated invoice. No signature required.</p>
                                <p><b>Thank you for staying at Ocean View Resort!</b></p>
                            </div>
                        </div>
                    </main>
                    <%@ include file="footer.jsp" %>
            </div>

            <script>
                const urlParams = new URLSearchParams(window.location.search);
                const resId = urlParams.get('id');
                const type = urlParams.get('type') || 'reservation';
                let currentGuestEmail = "";

                document.addEventListener('DOMContentLoaded', () => {
                    if (!resId) {
                        alert("No ID found!");
                        window.location.href = type === 'booking' ? 'booking.jsp' : 'reservation.jsp';
                        return;
                    }
                    loadBillData();
                });

                function loadBillData() {
                    const controller = type === 'booking' ? 'BookingController' : 'ReservationController';
                    fetch(`${pageContext.request.contextPath}/\${controller}?action=get&id=\${resId}`)
                        .then(r => r.json())
                        .then(res => {
                            // Update header
                            document.getElementById('billRef').innerText = res.bookingRef;
                            document.getElementById('billDate').innerText = new Date().toLocaleDateString();

                            // Update guest info
                            document.getElementById('guestName').innerText = res.guestFirstName + " " + res.guestLastName;
                            document.getElementById('guestEmail').innerText = res.guestEmail;
                            document.getElementById('guestPhone').innerText = res.guestPhone;
                            document.getElementById('guestCountry').innerText = res.guestCountry || "N/A";

                            // Update stay info
                            document.getElementById('checkIn').innerText = res.checkInDate;
                            document.getElementById('checkOut').innerText = res.checkOutDate;
                            document.getElementById('nights').innerText = res.numNights;
                            document.getElementById('guests').innerText = res.numGuests + " Guests";

                            // Update items table
                            const itemsTbody = document.getElementById('billItems');
                            const roomTypeName = res.roomTypeName || "Room Stay";
                            const roomRate = res.totalRoomRate || res.totalAmount;

                            itemsTbody.innerHTML = `
                                <tr>
                                    <td>\${roomTypeName} (\${res.numNights} nights)</td>
                                    <td class="text-right">--</td>
                                    <td class="text-right">LKR \${Number(roomRate).toLocaleString()}</td>
                                </tr>
                            `;

                            if (res.addOnsCost && Number(res.addOnsCost) > 0) {
                                document.getElementById('addOnsRow').style.display = 'flex';
                                document.getElementById('addOnTotal').innerText = "LKR " + Number(res.addOnsCost).toLocaleString();

                                itemsTbody.innerHTML += `
                                    <tr>
                                        <td>Additional Services (\${res.addOns || 'Add-ons'})</td>
                                        <td class="text-right">--</td>
                                        <td class="text-right">LKR \${Number(res.addOnsCost).toLocaleString()}</td>
                                    </tr>
                                `;
                            } else {
                                document.getElementById('addOnsRow').style.display = 'none';
                            }

                            // Update totals
                            document.getElementById('roomTotal').innerText = "LKR " + Number(roomRate).toLocaleString();
                            document.getElementById('grandTotal').innerText = "LKR " + Number(res.totalAmount).toLocaleString();

                            currentGuestEmail = res.guestEmail;
                        })
                        .catch(err => {
                            console.error(err);
                            alert("Error loading bill details.");
                        });
                }

                function sendInvoice() {
                    const btn = document.getElementById('emailBtn');
                    const originalText = btn.innerHTML;
                    btn.disabled = true;
                    btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Sending...';

                    const controller = type === 'booking' ? 'BookingController' : 'ReservationController';

                    fetch(`${pageContext.request.contextPath}/\${controller}?action=sendBill&id=\${resId}`, {
                        method: 'POST'
                    })
                        .then(r => r.json())
                        .then(res => {
                            if (res.success) {
                                alert("Invoice successfully sent to " + currentGuestEmail);
                            } else {
                                throw new Error(res.error);
                            }
                        })
                        .catch(err => alert("Failed to send invoice: " + err.message))
                        .finally(() => {
                            btn.disabled = false;
                            btn.innerHTML = originalText;
                        });
                }

                function downloadPDF() {
                    const element = document.getElementById('printableBill');
                    const opt = {
                        margin: 0.5,
                        filename: 'Invoice_' + (document.getElementById('billRef').innerText || 'OceanHotel') + '.pdf',
                        image: { type: 'jpeg', quality: 0.98 },
                        html2canvas: { scale: 2 },
                        jsPDF: { unit: 'in', format: 'letter', orientation: 'portrait' }
                    };

                    html2pdf().set(opt).from(element).save();
                }
            </script>
    </body>

    </html>