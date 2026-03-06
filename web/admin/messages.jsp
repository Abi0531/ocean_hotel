<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Contact Messages | Ocean View Resort</title>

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

            .btn-view {
                background-color: #4CAF50;
                color: white;
            }

            .btn-delete {
                background-color: #f44336;
                color: white;
            }

            .header-actions {
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            /* Modal Styles */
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
                width: 50%;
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

            .close-btn:hover,
            .close-btn:focus {
                color: #333;
                text-decoration: none;
            }

            .view-details-group {
                margin-bottom: 15px;
                border-bottom: 1px solid #eee;
                padding-bottom: 10px;
            }

            .view-details-group label {
                font-weight: bold;
                color: #555;
                display: block;
                font-size: 0.9rem;
            }

            .view-details-group span {
                display: block;
                margin-top: 5px;
                font-size: 1.05rem;
                color: #333;
                white-space: pre-wrap;
                /* Keeps line breaks in messages */
            }
        </style>
    </head>

    <body>

        <!-- SIDEBAR INCLUDE -->
        <%@ include file="sidebar.jsp" %>

            <!-- MAIN WRAPPER -->
            <div class="main-wrapper">

                <!-- TOP NAV INCLUDE -->
                <%@ include file="nav.jsp" %>

                    <!-- CONTENT AREA -->
                    <main class="content-area">

                        <div class="page-header header-actions">
                            <div>
                                <h1 class="page-title">Contact Messages</h1>
                                <div class="breadcrumb">
                                    <a href="dashboard.jsp">Home</a> / Messages
                                </div>
                            </div>
                        </div>

                        <!-- Messages List Panel -->
                        <div class="panel">
                            <div class="panel-header">
                                <span class="panel-title"><i class="fas fa-envelope"></i> Message Inbox</span>
                            </div>
                            <div class="panel-body" style="padding: 0;">
                                <div class="table-responsive">
                                    <table class="data-table" id="messagesTable">
                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>Sender</th>
                                                <th>Email</th>
                                                <th>Subject</th>
                                                <th>Date Received</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody id="messagesTableBody">
                                            <tr>
                                                <td colspan="6" style="text-align: center; padding: 20px;">Loading
                                                    messages...</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>

                    </main>

                    <!-- FOOTER INCLUDE -->
                    <%@ include file="footer.jsp" %>

            </div>

            <!-- The View Details Modal -->
            <div id="viewModal" class="modal">
                <div class="modal-content">
                    <span class="close-btn" onclick="closeModal('viewModal')">&times;</span>
                    <h2
                        style="margin-top: 0; margin-bottom: 20px; color: var(--admin-secondary); border-bottom: 1px solid #ddd; padding-bottom: 10px;">
                        Message Details</h2>

                    <div id="viewContent">
                        <div class="view-details-group">
                            <label>Sender Name:</label>
                            <span id="viewName"></span>
                        </div>
                        <div class="view-details-group">
                            <label>Email Address:</label>
                            <span id="viewEmail"></span>
                        </div>
                        <div class="view-details-group">
                            <label>Phone Number:</label>
                            <span id="viewPhone"></span>
                        </div>
                        <div class="view-details-group">
                            <label>Expected Check-In Date:</label>
                            <span id="viewCheckIn"></span>
                        </div>
                        <div class="view-details-group">
                            <label>Subject:</label>
                            <span id="viewSubject"></span>
                        </div>
                        <div class="view-details-group"
                            style="background-color: #f9f9f9; padding: 15px; border-radius: 5px;">
                            <label>Message Body:</label>
                            <span id="viewMessageBody"
                                style="font-family: inherit; margin-top: 10px; line-height: 1.5;"></span>
                        </div>
                        <div class="view-details-group" style="border-bottom: none;">
                            <label>Date Received:</label>
                            <span id="viewDate"></span>
                        </div>
                    </div>
                    <button onclick="closeModal('viewModal')" class="btn-submit"
                        style="background-color: #666; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; margin-top: 10px;">Close</button>
                </div>
            </div>

            <script>
                let messageData = [];

                document.addEventListener("DOMContentLoaded", function () {
                    loadMessages();
                });

                function loadMessages() {
                    fetch('${pageContext.request.contextPath}/AdminContactController?action=list', {
                        headers: {
                            'Accept': 'application/json'
                        }
                    })
                        .then(response => {
                            if (!response.ok) {
                                throw new Error("Failed to fetch messages");
                            }
                            return response.json();
                        })
                        .then(data => {
                            messageData = data;
                            const tbody = document.getElementById("messagesTableBody");
                            tbody.innerHTML = "";

                            if (data.length === 0) {
                                tbody.innerHTML = '<tr><td colspan="6" style="text-align: center; padding: 20px;">No messages found.</td></tr>';
                                return;
                            }

                            // Populate table rows
                            data.forEach(msg => {
                                const tr = document.createElement("tr");

                                let dateStr = msg.createdAt ? new Date(msg.createdAt).toLocaleString() : 'N/A';
                                let id = msg.id || "-";
                                let name = (msg.firstName || '') + " " + (msg.lastName || '');

                                tr.innerHTML = "<td>" + id + "</td>" +
                                    "<td>" + name + "</td>" +
                                    "<td>" + (msg.email || '') + "</td>" +
                                    "<td>" + (msg.subject || 'No Subject') + "</td>" +
                                    "<td>" + dateStr + "</td>" +
                                    "<td>" +
                                    "<button onclick=\"openViewModal(" + id + ")\" class=\"btn-action btn-view\"><i class=\"fas fa-eye\"></i> View</button> " +
                                    "<button onclick=\"deleteMessage(" + id + ")\" class=\"btn-action btn-delete\"><i class=\"fas fa-trash\"></i> Delete</button>" +
                                    "</td>";
                                tbody.appendChild(tr);
                            });
                        })
                        .catch(error => {
                            console.error("Error loading messages:", error);
                            const tbody = document.getElementById("messagesTableBody");
                            tbody.innerHTML = '<tr><td colspan="6" style="text-align: center; padding: 20px; color: red;">Error loading data. Please try again later.</td></tr>';
                        });
                }

                function openViewModal(id) {
                    const msg = messageData.find(m => m.id == id);

                    if (msg) {
                        document.getElementById('viewName').innerText = (msg.firstName || '') + ' ' + (msg.lastName || '');
                        document.getElementById('viewEmail').innerText = msg.email || 'N/A';
                        document.getElementById('viewPhone').innerText = msg.phone || 'N/A';
                        document.getElementById('viewCheckIn').innerText = msg.checkInDate ? msg.checkInDate : 'N/A';
                        document.getElementById('viewSubject').innerText = msg.subject || 'N/A';
                        document.getElementById('viewMessageBody').innerText = msg.messageBody || 'N/A';
                        document.getElementById('viewDate').innerText = msg.createdAt ? new Date(msg.createdAt).toLocaleString() : 'N/A';

                        document.getElementById('viewModal').style.display = 'block';
                    }
                }

                function closeModal(modalId) {
                    document.getElementById(modalId).style.display = 'none';
                }

                window.onclick = function (event) {
                    if (event.target.classList.contains('modal')) {
                        event.target.style.display = 'none';
                    }
                }

                function deleteMessage(id) {
                    if (confirm("Are you sure you want to delete this message?")) {
                        fetch(`${pageContext.request.contextPath}/AdminContactController?action=delete&id=` + id, {
                            method: 'GET',
                            headers: {
                                'Accept': 'application/json'
                            }
                        })
                            .then(response => {
                                if (!response.ok) {
                                    return response.json().then(err => { throw new Error(err.error || "Failed to delete") });
                                }
                                return response.json();
                            })
                            .then(result => {
                                if (result.success) {
                                    alert(result.message || "Deleted successfully");
                                    loadMessages();
                                } else {
                                    alert(result.error || "Failed to delete");
                                }
                            })
                            .catch(error => {
                                console.error("Error deleting message:", error);
                                alert("An error occurred while deleting: " + error.message);
                            });
                    }
                }
            </script>
    </body>

    </html>