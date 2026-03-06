<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Booking Management | Ocean View Resort</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/css/admin.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            .table-responsive {
                overflow-x: auto;
            }

            .data-table {
                width: 100%;
                border-collapse: collapse;
                text-align: left;
                margin-top: 20px;
            }

            .data-table th,
            .data-table td {
                padding: 12px 15px;
                border-bottom: 1px solid var(--admin-border);
            }

            .data-table th {
                background-color: #f4f6f9;
                color: var(--admin-secondary);
                font-weight: 600;
            }

            .btn-action {
                padding: 6px 12px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                text-decoration: none;
                display: inline-block;
                font-size: 0.9rem;
                margin-right: 5px;
            }

            .btn-edit {
                background-color: #2196F3;
                color: white;
            }

            .btn-bill {
                background-color: #607d8b;
                color: white;
            }

            .status-badge {
                padding: 4px 10px;
                border-radius: 50px;
                font-size: 0.8rem;
                font-weight: bold;
                display: inline-block;
            }

            .status-pending {
                background-color: #fff3cd;
                color: #856404;
            }

            .status-confirm,
            .status-confirmed {
                background-color: #d4edda;
                color: #155724;
            }

            .status-cancel,
            .status-cancelled {
                background-color: #f8d7da;
                color: #721c24;
            }

            .status-checked_in {
                background-color: #d1ecf1;
                color: #0c5460;
            }

            .status-complete {
                background-color: #e2e3e5;
                color: #383d41;
            }

            .modal {
                display: none;
                position: fixed;
                z-index: 9999;
                left: 0;
                top: 0;
                width: 100%;
                height: 100%;
                overflow: auto;
                background-color: rgba(0, 0, 0, 0.5);
            }

            .modal-content {
                background-color: #fefefe;
                margin: 5% auto;
                padding: 20px 30px;
                border: 1px solid #888;
                width: 60%;
                max-width: 650px;
                border-radius: 8px;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
                animation: fadeIn 0.3s;
            }

            @keyframes fadeIn {
                from {
                    opacity: 0;
                    transform: translateY(-10px);
                }

                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .close-btn {
                color: #aaa;
                float: right;
                font-size: 28px;
                font-weight: bold;
                cursor: pointer;
                line-height: 1;
            }

            .close-btn:hover {
                color: #333;
            }

            .header-actions {
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .search-box {
                padding: 10px 15px;
                border: 1px solid #ddd;
                border-radius: 4px;
                width: 280px;
                font-size: 0.9rem;
            }

            .detail-grid {
                display: grid;
                grid-template-columns: 140px 1fr;
                gap: 15px;
                margin-top: 15px;
            }

            .detail-label {
                font-weight: 600;
                color: var(--admin-secondary);
            }

            .detail-value {
                color: var(--admin-text);
            }

            .form-control {
                width: 100%;
                padding: 8px 12px;
                border: 1px solid #ddd;
                border-radius: 4px;
                box-sizing: border-box;
            }

            .btn-submit {
                background-color: var(--admin-primary);
                color: white;
                padding: 10px 20px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                font-weight: bold;
            }

            .btn-delete {
                background-color: #f44336;
                color: white;
                padding: 10px 20px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                font-weight: bold;
            }
        </style>
    </head>

    <body>
        <%@ include file="sidebar.jsp" %>
            <div class="main-wrapper">
                <%@ include file="nav.jsp" %>
                    <main class="content-area">
                        <div class="page-header header-actions">
                            <div>
                                <h1 class="page-title">Booking Management</h1>
                                <div class="breadcrumb">
                                    <a href="dashboard.jsp">Home</a> / Bookings
                                </div>
                            </div>
                            <div class="header-tools">
                                <input type="text" id="bookingSearch" class="search-box"
                                    placeholder="Search by name, ref, or email..." onkeyup="filterTable()">
                            </div>
                        </div>

                        <div class="panel">
                            <div class="panel-header">
                                <span class="panel-title"><i class="fas fa-calendar-check"></i> Active Bookings</span>
                            </div>
                            <div class="panel-body" style="padding: 0;">
                                <div class="table-responsive">
                                    <table class="data-table" id="bookingTable">
                                        <thead>
                                            <tr>
                                                <th>Ref</th>
                                                <th>Guest Name</th>
                                                <th>Check In</th>
                                                <th>Check Out</th>
                                                <th>Status</th>
                                                <th>Amount</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody id="bookingTableBody">
                                            <tr>
                                                <td colspan="7" style="text-align: center; padding: 20px;">Loading
                                                    bookings...</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </main>
                    <%@ include file="footer.jsp" %>
            </div>

            <!-- Details Modal -->
            <div id="bookingModal" class="modal">
                <div class="modal-content">
                    <span class="close-btn" onclick="closeModal()">&times;</span>
                    <h2 id="modalTitle"
                        style="margin-top: 0; margin-bottom: 20px; color: var(--admin-secondary); border-bottom: 1px solid #ddd; padding-bottom: 10px;">
                        Booking Details</h2>
                    <div id="modalContent"><!-- Loaded dynamically --></div>
                    <div
                        style="margin-top: 25px; padding-top: 20px; border-top: 1px solid #eee; display: flex; gap: 10px; align-items: center; justify-content: flex-end;">
                        <label style="font-weight: 600;">Update Status:</label>
                        <select id="updateStatusSelect" class="form-control" style="width: 160px;">
                            <option value="pending">Pending</option>
                            <option value="checked_in">Checked-in</option>
                            <option value="complete">Complete</option>
                            <option value="cancel">Cancelled</option>
                        </select>
                        <button class="btn-submit" onclick="updateStatus()">Update</button>
                        <button class="btn-bill" style="padding: 10px 20px; border-radius: 4px; font-weight: bold;"
                            onclick="window.location.href='bill.jsp?id=' + currentId + '&type=booking'">
                            <i class="fas fa-file-invoice"></i> Bill
                        </button>
                        <button class="btn-delete" onclick="deleteRecord()"><i class="fas fa-trash"></i> Delete</button>
                    </div>
                </div>
            </div>

            <script>
                let bookings = [];
                let currentId = null;

                document.addEventListener("DOMContentLoaded", loadBookings);

                function loadBookings() {
                    fetch('${pageContext.request.contextPath}/BookingController?action=list')
                        .then(r => r.json())
                        .then(data => {
                            bookings = data;
                            renderTable(data);
                        })
                        .catch(() => {
                            document.getElementById("bookingTableBody").innerHTML = '<tr><td colspan="7" style="text-align:center; padding:20px; color:red;">Error loading data.</td></tr>';
                        });
                }

                function renderTable(data) {
                    const tbody = document.getElementById("bookingTableBody");
                    tbody.innerHTML = "";
                    if (data.length === 0) {
                        tbody.innerHTML = '<tr><td colspan="7" style="text-align:center; padding:20px;">No bookings found.</td></tr>';
                        return;
                    }
                    data.forEach(b => {
                        const tr = document.createElement("tr");
                        const statusClass = "status-" + b.status.toLowerCase();
                        tr.innerHTML = `
                    <td style="font-weight: 600;">\${b.bookingRef}</td>
                    <td>\${b.guestFirstName} \${b.guestLastName}</td>
                    <td>\${b.checkInDate}</td>
                    <td>\${b.checkOutDate}</td>
                    <td><span class="status-badge \${statusClass}">\${b.status}</span></td>
                    <td style="font-weight: 600;">LKR \${b.totalAmount.toLocaleString()}</td>
                    <td>
                        <button class="btn-action btn-edit" onclick="viewDetails(\${b.bookingId})"><i class="fas fa-eye"></i> View</button>
                        <a href="bill.jsp?id=\${b.bookingId}&type=booking" class="btn-action btn-bill"><i class="fas fa-file-invoice"></i> Bill</a>
                    </td>
                `;
                        tbody.appendChild(tr);
                    });
                }

                function filterTable() {
                    const query = document.getElementById("bookingSearch").value.toLowerCase();
                    renderTable(bookings.filter(b =>
                        b.bookingRef.toLowerCase().includes(query) ||
                        b.guestFirstName.toLowerCase().includes(query) ||
                        b.guestLastName.toLowerCase().includes(query) ||
                        b.guestEmail.toLowerCase().includes(query)
                    ));
                }

                function viewDetails(id) {
                    currentId = id;
                    const b = bookings.find(item => item.bookingId === id);
                    if (!b) return;
                    document.getElementById("modalContent").innerHTML = `
                <div class="detail-grid">
                    <div class="detail-label">Booking Ref:</div><div class="detail-value" style="font-weight:700;">\${b.bookingRef}</div>
                    <div class="detail-label">Guest Name:</div><div class="detail-value">\${b.guestFirstName} \${b.guestLastName}</div>
                    <div class="detail-label">Email:</div><div class="detail-value">\${b.guestEmail}</div>
                    <div class="detail-label">Phone:</div><div class="detail-value">\${b.guestPhone}</div>
                    <div class="detail-label">Dates:</div><div class="detail-value">\${b.checkInDate} to \${b.checkOutDate} (\${b.numNights} nights)</div>
                    <div class="detail-label">Guests:</div><div class="detail-value">\${b.numGuests}</div>
                    <div class="detail-label">Total Amount:</div><div class="detail-value" style="color:var(--admin-primary); font-weight:700;">LKR \${b.totalAmount.toLocaleString()}</div>
                    <div class="detail-label">Created At:</div><div class="detail-value">\${new Date(b.createdAt).toLocaleString()}</div>
                </div>
            `;
                    document.getElementById("updateStatusSelect").value = b.status.toLowerCase();
                    document.getElementById("bookingModal").style.display = "block";
                }

                function closeModal() { document.getElementById("bookingModal").style.display = "none"; }
                window.onclick = e => { if (e.target == document.getElementById("bookingModal")) closeModal(); }

                function updateStatus() {
                    const status = document.getElementById("updateStatusSelect").value;
                    const params = new URLSearchParams({ action: 'updateStatus', id: currentId, status: status });
                    fetch('${pageContext.request.contextPath}/BookingController', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                        body: params
                    }).then(r => r.json()).then(res => {
                        if (res.success) { alert("Status updated successfully!"); closeModal(); loadBookings(); }
                        else throw new Error(res.error || "Update failed");
                    }).catch(err => alert(err.message));
                }

                function deleteRecord() {
                    if (confirm("Confirm deletion of this booking?")) {
                        fetch('${pageContext.request.contextPath}/BookingController?action=delete&id=' + currentId, { method: 'POST' })
                            .then(r => r.json()).then(res => {
                                if (res.success) { alert("Booking deleted."); closeModal(); loadBookings(); }
                                else throw new Error(res.error || "Delete failed");
                            }).catch(err => alert(err.message));
                    }
                }
            </script>
    </body>

    </html>