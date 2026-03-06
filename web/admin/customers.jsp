<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Customer Management | Ocean View Resort</title>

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

            .form-group {
                margin-bottom: 20px;
            }

            .form-group label {
                display: block;
                margin-bottom: 8px;
                font-weight: 600;
                color: var(--admin-secondary);
            }

            .form-control {
                width: 100%;
                padding: 10px 12px;
                border: 1px solid #ddd;
                border-radius: 4px;
                font-size: 1rem;
                box-sizing: border-box;
            }

            .form-control:focus {
                border-color: var(--admin-primary);
                outline: none;
                box-shadow: 0 0 5px rgba(30, 136, 229, 0.3);
            }

            .btn-submit {
                background-color: var(--admin-primary);
                color: white;
                padding: 12px 20px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                width: 100%;
                font-size: 16px;
                font-weight: bold;
                transition: background-color 0.2s;
            }

            .btn-submit:hover {
                opacity: 0.9;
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
                                <h1 class="page-title">Customer Management</h1>
                                <div class="breadcrumb">
                                    <a href="dashboard.jsp">Home</a> / Customers
                                </div>
                            </div>
                        </div>

                        <!-- Customer List Panel -->
                        <div class="panel">
                            <div class="panel-header">
                                <span class="panel-title"><i class="fas fa-users"></i> Customers List</span>
                            </div>
                            <div class="panel-body" style="padding: 0;">
                                <div class="table-responsive">
                                    <table class="data-table" id="customerTable">
                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>Name</th>
                                                <th>Email</th>
                                                <th>Phone</th>
                                                <th>Date Added</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody id="customerTableBody">
                                            <tr>
                                                <td colspan="6" style="text-align: center; padding: 20px;">Loading
                                                    customer details...</td>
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
                        Customer Details</h2>

                    <div id="viewContent">
                        <div class="view-details-group">
                            <label>Customer ID:</label>
                            <span id="viewId"></span>
                        </div>
                        <div class="view-details-group">
                            <label>First Name:</label>
                            <span id="viewFirstName"></span>
                        </div>
                        <div class="view-details-group">
                            <label>Last Name:</label>
                            <span id="viewLastName"></span>
                        </div>
                        <div class="view-details-group">
                            <label>Email:</label>
                            <span id="viewEmail"></span>
                        </div>
                        <div class="view-details-group">
                            <label>Phone:</label>
                            <span id="viewPhone"></span>
                        </div>
                        <div class="view-details-group">
                            <label>Address:</label>
                            <span id="viewAddress"></span>
                        </div>
                        <div class="view-details-group">
                            <label>Date Registered:</label>
                            <span id="viewDate"></span>
                        </div>
                    </div>
                    <button onclick="closeModal('viewModal')" class="btn-submit"
                        style="margin-top: 15px; background-color: #666;">Close</button>
                </div>
            </div>

            <!-- Scripts for API Fetching & Modal handling -->
            <script>
                let customerData = [];

                document.addEventListener("DOMContentLoaded", function () {
                    loadCustomers();
                });

                function loadCustomers() {
                    // CustomerController requires Accept: application/json header to return JSON responses
                    fetch('${pageContext.request.contextPath}/CustomerController?action=list', {
                        headers: {
                            'Accept': 'application/json'
                        }
                    })
                        .then(response => {
                            if (!response.ok) {
                                throw new Error("Failed to fetch customer details");
                            }
                            return response.json();
                        })
                        .then(data => {
                            customerData = data;
                            const tbody = document.getElementById("customerTableBody");
                            tbody.innerHTML = "";

                            if (data.length === 0) {
                                tbody.innerHTML = '<tr><td colspan="6" style="text-align: center; padding: 20px;">No customers found.</td></tr>';
                                return;
                            }

                            // Populate table rows
                            data.forEach(customer => {
                                const tr = document.createElement("tr");

                                let dateStr = customer.createdAt ? new Date(customer.createdAt).toLocaleDateString() : 'N/A';
                                let id = customer.customerId || customer.id || "-";
                                let name = (customer.firstName || '') + " " + (customer.lastName || '');

                                tr.innerHTML = "<td>" + id + "</td>" +
                                    "<td>" + name + "</td>" +
                                    "<td>" + (customer.email || '') + "</td>" +
                                    "<td>" + (customer.phone || '') + "</td>" +
                                    "<td>" + dateStr + "</td>" +
                                    "<td>" +
                                    "<button onclick=\"openViewModal(" + id + ")\" class=\"btn-action btn-view\"><i class=\"fas fa-eye\"></i> View</button> " +
                                    "<button onclick=\"deleteCustomer(" + id + ")\" class=\"btn-action btn-delete\"><i class=\"fas fa-trash\"></i> Delete</button>" +
                                    "</td>";
                                tbody.appendChild(tr);
                            });
                        })
                        .catch(error => {
                            console.error("Error loading customers:", error);
                            const tbody = document.getElementById("customerTableBody");
                            tbody.innerHTML = '<tr><td colspan="6" style="text-align: center; padding: 20px; color: red;">Error loading data. Please try again later.</td></tr>';
                        });
                }

                function openViewModal(id) {
                    const customer = customerData.find(c => (c.customerId || c.id) == id);

                    if (customer) {
                        document.getElementById('viewId').innerText = customer.customerId || customer.id || 'N/A';
                        document.getElementById('viewFirstName').innerText = customer.firstName || 'N/A';
                        document.getElementById('viewLastName').innerText = customer.lastName || 'N/A';
                        document.getElementById('viewEmail').innerText = customer.email || 'N/A';
                        document.getElementById('viewPhone').innerText = customer.phone || 'N/A';
                        document.getElementById('viewAddress').innerText = customer.address || 'N/A';
                        document.getElementById('viewDate').innerText = customer.createdAt ? new Date(customer.createdAt).toLocaleDateString() : 'N/A';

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

                function deleteCustomer(id) {
                    if (confirm("Are you sure you want to delete this customer?")) {
                        fetch(`${pageContext.request.contextPath}/CustomerController?action=delete&id=` + id, {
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
                                if (result.message) {
                                    alert(result.message);
                                    loadCustomers();
                                }
                            })
                            .catch(error => {
                                console.error("Error deleting customer:", error);
                                alert("An error occurred while deleting: " + error.message);
                            });
                    }
                }
            </script>
    </body>

    </html>