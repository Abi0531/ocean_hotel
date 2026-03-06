<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Staff Management | Ocean View Resort</title>

        <!-- Link to the newly generated admin.css -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/css/admin.css">

        <!-- Font Awesome for Icons -->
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

            .btn-delete {
                background-color: #f44336;
                color: white;
            }

            .btn-add {
                background-color: var(--admin-primary);
                color: white;
                padding: 8px 15px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                display: flex;
                align-items: center;
                gap: 8px;
                font-size: 1rem;
            }

            .header-actions {
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            /* Modal Styles */
            .modal {
                display: none;
                /* Hidden by default */
                position: fixed;
                /* Stay in place */
                z-index: 9999;
                /* Sit on top */
                left: 0;
                top: 0;
                width: 100%;
                height: 100%;
                overflow: auto;
                /* Enable scroll if needed */
                background-color: rgba(0, 0, 0, 0.5);
                /* Black w/ opacity */
            }

            .modal-content {
                background-color: #fefefe;
                margin: 5% auto;
                /* 5% from the top and centered */
                padding: 20px 30px;
                border: 1px solid #888;
                width: 50%;
                /* Could be more or less, depending on screen size */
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
                /* To ensure padding doesn't affect 100% width */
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
                                <h1 class="page-title">Staff Management</h1>
                                <div class="breadcrumb">
                                    <a href="dashboard.jsp">Home</a> / Staff Directory
                                </div>
                            </div>
                            <!-- Changed from link to button invoking Modal -->
                            <button onclick="openModal('add')" class="btn-add">
                                <i class="fas fa-plus"></i> Add Staff
                            </button>
                        </div>

                        <!-- Staff List Panel -->
                        <div class="panel">
                            <div class="panel-header">
                                <span class="panel-title"><i class="fas fa-user-tie"></i> Staff Directory</span>
                            </div>
                            <div class="panel-body" style="padding: 0;">
                                <div class="table-responsive">
                                    <table class="data-table" id="staffTable">
                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>Name</th>
                                                <th>Email</th>
                                                <th>Role ID</th>
                                                <th>Date Added</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody id="staffTableBody">
                                            <tr>
                                                <td colspan="6" style="text-align: center; padding: 20px;">Loading staff
                                                    details...</td>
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

            <!-- The Modal -->
            <div id="staffModal" class="modal">
                <!-- Modal content -->
                <div class="modal-content">
                    <span class="close-btn" onclick="closeModal()">&times;</span>
                    <h2 id="modalTitle"
                        style="margin-top: 0; margin-bottom: 20px; color: var(--admin-secondary); border-bottom: 1px solid #ddd; padding-bottom: 10px;">
                        Add Staff</h2>

                    <form id="staffForm">
                        <!-- Hidden inputs for backend identification -->
                        <input type="hidden" name="action" id="staffAction" value="add">
                        <input type="hidden" name="staffId" id="staffId" value="">

                        <div class="form-group">
                            <label for="fullName">Full Name</label>
                            <input type="text" id="fullName" name="fullName" class="form-control" required
                                placeholder="Enter full name">
                        </div>

                        <div class="form-group">
                            <label for="username">Email Address (Username)</label>
                            <input type="email" id="username" name="username" class="form-control" required
                                placeholder="name@example.com">
                        </div>

                        <div class="form-group">
                            <label for="roleId">Role ID</label>
                            <select id="roleId" name="roleId" class="form-control" required>
                                <option value="1">1 - Admin</option>
                                <option value="2">2 - Manager</option>
                                <option value="3">3 - Receptionist</option>
                                <option value="4">4 - Support Staff</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label for="password">Password</label>
                            <input type="password" id="password" name="password" class="form-control"
                                placeholder="Enter password (leave blank to keep existing on edit)">
                            <small id="passwordHelp" style="color: #666; display: none; margin-top: 5px;">Leave blank if
                                you don't want to change the password.</small>
                        </div>

                        <button type="submit" class="btn-submit">Save Staff Member</button>
                    </form>
                </div>
            </div>

            <!-- Scripts for API Fetching & Modal handling -->
            <script>
                // Global variable to keep loaded staff data for easy access by ID
                let staffData = [];

                document.addEventListener("DOMContentLoaded", function () {
                    loadStaff();
                });

                function loadStaff() {
                    // Fetch the JSON response from the StaffController list endpoint
                    fetch('${pageContext.request.contextPath}/StaffController?action=list')
                        .then(response => {
                            if (!response.ok) {
                                throw new Error("Failed to fetch staff details");
                            }
                            return response.json();
                        })
                        .then(data => {
                            staffData = data; // Store globally locally

                            const tbody = document.getElementById("staffTableBody");
                            tbody.innerHTML = ""; // Clear the loading text

                            if (data.length === 0) {
                                tbody.innerHTML = '<tr><td colspan="6" style="text-align: center; padding: 20px;">No staff members found.</td></tr>';
                                return;
                            }

                            // Populate table rows
                            data.forEach(staff => {
                                const tr = document.createElement("tr");

                                // Formatted Date (simple extraction if needed)
                                let dateStr = staff.createdAt ? new Date(staff.createdAt).toLocaleDateString() : 'N/A';
                                let id = staff.staffId || staff.id;

                                tr.innerHTML = "<td>" + (id || "-") + "</td>" +
                                    "<td>" + staff.name + "</td>" +
                                    "<td>" + staff.email + "</td>" +
                                    "<td>" + staff.roleId + "</td>" +
                                    "<td>" + dateStr + "</td>" +
                                    "<td>" +
                                    "<button onclick=\"openModal('update', " + id + ")\" class=\"btn-action btn-edit\"><i class=\"fas fa-edit\"></i> Edit</button> " +
                                    "<button onclick=\"deleteStaff(" + id + ")\" class=\"btn-action btn-delete\"><i class=\"fas fa-trash\"></i> Delete</button>" +
                                    "</td>";
                                tbody.appendChild(tr);
                            });
                        })
                        .catch(error => {
                            console.error("Error loading staff:", error);
                            const tbody = document.getElementById("staffTableBody");
                            tbody.innerHTML = '<tr><td colspan="6" style="text-align: center; padding: 20px; color: red;">Error loading data. Please try again later.</td></tr>';
                        });
                }

                // Modal Logic
                function openModal(action, id = null) {
                    const modal = document.getElementById('staffModal');
                    const form = document.getElementById('staffForm');

                    form.reset(); // clear old values

                    if (action === 'add') {
                        document.getElementById('modalTitle').innerText = 'Add Staff Member';
                        document.getElementById('staffAction').value = 'add';
                        document.getElementById('staffId').value = '';
                        document.getElementById('password').required = true;
                        document.getElementById('passwordHelp').style.display = 'none';
                    }
                    else if (action === 'update' && id !== null) {
                        document.getElementById('modalTitle').innerText = 'Edit Staff Member';
                        document.getElementById('staffAction').value = 'update';

                        // Find the staff object corresponding to this ID from global store
                        const staff = staffData.find(s => (s.staffId || s.id) === id);

                        if (staff) {
                            document.getElementById('staffId').value = id;
                            document.getElementById('fullName').value = staff.name || '';
                            document.getElementById('username').value = staff.email || '';
                            if (staff.roleId) {
                                document.getElementById('roleId').value = staff.roleId;
                            }
                        }

                        // Password should not be rigidly required on update allowing them to submit optionally based on backend implementation
                        // Alternatively, backend might require changing it, but usually update systems allow ignoring. We will make it required if backend mandates or let it pass.
                        // Looking at backend Update controller: it checks password.trim().isEmpty(), so it currently requires it!
                        document.getElementById('password').required = true;
                        document.getElementById('passwordHelp').style.display = 'block';
                    }

                    modal.style.display = 'block';
                }

                function closeModal() {
                    document.getElementById('staffModal').style.display = 'none';
                }

                // Close modal when user clicks anywhere outside of the modal content
                window.onclick = function (event) {
                    const modal = document.getElementById('staffModal');
                    if (event.target == modal) {
                        closeModal();
                    }
                }

                // Handle Form Submission
                document.getElementById("staffForm").onsubmit = function (e) {
                    e.preventDefault();

                    const formData = new FormData(this);
                    const data = new URLSearchParams(formData); // Format to form-urlencoded for Servlets

                    fetch('${pageContext.request.contextPath}/StaffController', {
                        method: 'POST',
                        headers: {
                            'Content-Type': 'application/x-www-form-urlencoded',
                        },
                        body: data
                    })
                        .then(response => {
                            if (!response.ok) {
                                return response.json().then(err => { throw new Error(err.error || "Server error") });
                            }
                            return response.json();
                        })
                        .then(result => {
                            if (result.message) {
                                alert(result.message);
                                closeModal();
                                loadStaff(); // Reload table data with the new addition/update
                            }
                        })
                        .catch(error => {
                            console.error("Error saving staff:", error);
                            alert("Failed to save: " + error.message);
                        });
                };

                function deleteStaff(id) {
                    if (confirm("Are you sure you want to delete this staff member?")) {
                        fetch(`${pageContext.request.contextPath}/StaffController?action=delete&id=` + id, {
                            method: 'GET'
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
                                    loadStaff(); // Reload the table
                                }
                            })
                            .catch(error => {
                                console.error("Error deleting staff:", error);
                                alert("An error occurred while deleting: " + error.message);
                            });
                    }
                }
            </script>
    </body>

    </html>