<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Reservation Management | Ocean View Resort</title>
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

            /* Modal Styles from staff.jsp */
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
                                <h1 class="page-title">Reservation Management</h1>
                                <div class="breadcrumb">
                                    <a href="dashboard.jsp">Home</a> / Reservations
                                </div>
                            </div>
                            <div class="header-tools">
                                <input type="text" id="reservationSearch" class="search-box"
                                    placeholder="Search by name, ref, or email..." onkeyup="filterTable()">
                            </div>
                        </div>

                        <div class="panel">
                            <div class="panel-header">
                                <span class="panel-title"><i class="fas fa-calendar-alt"></i> All Reservations</span>
                            </div>
                            <div class="panel-body" style="padding: 0;">
                                <div class="table-responsive">
                                    <table class="data-table" id="reservationTable">
                                        <thead>
                                            <tr>
                                                <th>Ref</th>
                                                <th>Guest Name</th>
                                                <th>Room Type</th>
                                                <th>Check In</th>
                                                <th>Check Out</th>
                                                <th>Status</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody id="reservationTableBody">
                                            <tr>
                                                <td colspan="7" style="text-align: center; padding: 20px;">Loading
                                                    reservations...</td>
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
            <div id="resModal" class="modal">
                <div class="modal-content">
                    <span class="close-btn" onclick="closeModal()">&times;</span>
                    <h2 id="modalTitle"
                        style="margin-top: 0; margin-bottom: 20px; color: var(--admin-secondary); border-bottom: 1px solid #ddd; padding-bottom: 10px;">
                        Reservation Details</h2>

                    <div id="modalContent">
                        <!-- Loaded dynamically -->
                    </div>

                    <div
                        style="margin-top: 25px; padding-top: 20px; border-top: 1px solid #eee; display: flex; gap: 15px; align-items: center; justify-content: flex-end;">
                        <label style="font-weight: 600;">Update Status:</label>
                        <select id="updateStatusSelect" class="form-control" style="width: 160px;">
                            <option value="pending">Pending</option>
                            <option value="confirm">Confirm</option>
                            <option value="cancel">Cancel</option>
                            <option value="checked_in">Checked-in</option>
                            <option value="complete">Complete</option>
                        </select>
                        <button class="btn-submit" onclick="updateStatus()">Update</button>
                        <button class="btn-delete" onclick="deleteRecord()"><i class="fas fa-trash"></i> Delete</button>
                    </div>
                </div>
            </div>

            <script>
                let reservations = [];
                let currentId = null;

                document.addEventListener("DOMContentLoaded", loadReservations);

                function loadReservations() {
                    fetch('${pageContext.request.contextPath}/ReservationController?action=list')
                        .then(r => r.json())
                        .then(data => {
                            reservations = data;
                            renderTable(data);
                        })
                        .catch(() => {
                            document.getElementById("reservationTableBody").innerHTML = '<tr><td colspan="7" style="text-align:center; padding:20px; color:red;">Error loading data.</td></tr>';
                        });
                }

                function renderTable(data) {
                    const tbody = document.getElementById("reservationTableBody");
                    tbody.innerHTML = "";

                    if (data.length === 0) {
                        tbody.innerHTML = '<tr><td colspan="7" style="text-align:center; padding:20px;">No reservations found.</td></tr>';
                        return;
                    }

                    data.forEach(res => {
                        const tr = document.createElement("tr");
                        const statusClass = "status-" + res.status.toLowerCase();
                        tr.innerHTML = `
                        <td style="font-weight: 600;">\${res.bookingRef}</td>
                        <td>\${res.guestFirstName} \${res.guestLastName}</td>
                        <td>\${res.roomTypeName}</td>
                        <td>\${res.checkInDate}</td>
                        <td>\${res.checkOutDate}</td>
                        <td><span class="status-badge \${statusClass}">\${res.status}</span></td>
                        <td>
                            <button class="btn-action btn-edit" onclick="viewDetails(\${res.reservationId})"><i class="fas fa-eye"></i> View</button>
                        </td>
                    `;
                        tbody.appendChild(tr);
                    });
                }

                function filterTable() {
                    const query = document.getElementById("reservationSearch").value.toLowerCase();
                    renderTable(reservations.filter(res =>
                        res.bookingRef.toLowerCase().includes(query) ||
                        res.guestFirstName.toLowerCase().includes(query) ||
                        res.guestLastName.toLowerCase().includes(query) ||
                        res.guestEmail.toLowerCase().includes(query)
                    ));
                }

                function viewDetails(id) {
                    currentId = id;
                    const res = reservations.find(r => r.reservationId === id);
                    if (!res) return;

                    document.getElementById("modalContent").innerHTML = `
                    <div class="detail-grid">
                        <div class="detail-label">Booking Ref:</div><div class="detail-value" style="font-weight:700;">\${res.bookingRef}</div>
                        <div class="detail-label">Guest Name:</div><div class="detail-value">\${res.guestFirstName} \${res.guestLastName}</div>
                        <div class="detail-label">Email:</div><div class="detail-value">\${res.guestEmail}</div>
                        <div class="detail-label">Phone:</div><div class="detail-value">\${res.guestPhone}</div>
                        <div class="detail-label">Country:</div><div class="detail-value">\${res.guestCountry}</div>
                        <div class="detail-label">Dates:</div><div class="detail-value">\${res.checkInDate} to \${res.checkOutDate} (\${res.numNights} nights)</div>
                        <div class="detail-label">Guests:</div><div class="detail-value">\${res.numGuests}</div>
                        <div class="detail-label">Room Type:</div><div class="detail-value">\${res.roomTypeName}</div>
                        <div class="detail-label">Total Amount:</div><div class="detail-value" style="color:var(--admin-primary); font-weight:700;">LKR \${res.totalAmount.toLocaleString()}</div>
                        <div class="detail-label">Special Requests:</div><div class="detail-value">\${res.specialRequests || '<i>None</i>'}</div>
                        <div class="detail-label">Created At:</div><div class="detail-value">\${new Date(res.createdAt).toLocaleString()}</div>
                    </div>
                `;
                    document.getElementById("updateStatusSelect").value = res.status.toLowerCase();
                    document.getElementById("resModal").style.display = "block";
                }

                function closeModal() { document.getElementById("resModal").style.display = "none"; }
                window.onclick = e => { if (e.target == document.getElementById("resModal")) closeModal(); }

                function updateStatus() {
                    const status = document.getElementById("updateStatusSelect").value;
                    const params = new URLSearchParams({ action: 'updateStatus', id: currentId, status: status });

                    fetch('${pageContext.request.contextPath}/ReservationController', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                        body: params
                    })
                        .then(r => r.json())
                        .then(res => {
                            if (res.success) {
                                alert("Status updated successfully!");
                                closeModal();
                                loadReservations();
                            } else {
                                throw new Error(res.error || "Update failed");
                            }
                        })
                        .catch(err => alert(err.message));
                }

                function deleteRecord() {
                    if (confirm("Confirm deletion of this reservation?")) {
                        fetch('${pageContext.request.contextPath}/ReservationController?action=delete&id=' + currentId)
                            .then(r => r.json())
                            .then(res => {
                                if (res.success) {
                                    alert("Reservation deleted.");
                                    closeModal();
                                    loadReservations();
                                } else {
                                    throw new Error(res.error || "Delete failed");
                                }
                            })
                            .catch(err => alert(err.message));
                    }
                }
            </script>
    </body>

    </html>