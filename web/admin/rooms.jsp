<%-- Document : rooms Description: Admin page to manage individual Rooms --%>
    <%@page contentType="text/html" pageEncoding="UTF-8" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Manage Rooms | Ocean View Resort</title>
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

                .status-badge {
                    padding: 4px 10px;
                    border-radius: 50px;
                    font-size: 0.8rem;
                    font-weight: bold;
                    display: inline-block;
                }

                .status-Available {
                    background-color: rgba(76, 175, 80, 0.1);
                    color: var(--admin-success);
                }

                .status-Occupied {
                    background-color: rgba(255, 152, 0, 0.1);
                    color: var(--admin-warning);
                }

                .status-Maintenance {
                    background-color: rgba(244, 67, 54, 0.1);
                    color: var(--admin-danger);
                }

                .status-Reserved {
                    background-color: rgba(30, 136, 229, 0.1);
                    color: var(--admin-primary);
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
                    width: 50%;
                    max-width: 500px;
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
                }

                .header-actions {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                }

                .filter-panel {
                    margin-bottom: 20px;
                    display: flex;
                    gap: 15px;
                    align-items: center;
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
                                    <h1 class="page-title">Manage Rooms</h1>
                                    <div class="breadcrumb">
                                        <a href="dashboard.jsp">Home</a> / Room Management
                                    </div>
                                </div>
                                <button class="btn-add" onclick="openAddModal()">
                                    <i class="fas fa-plus"></i> Add Room
                                </button>
                            </div>

                            <div class="panel filter-panel">
                                <div style="flex: 1; max-width: 300px;">
                                    <label
                                        style="font-size: 0.9rem; font-weight: 600; color: var(--admin-secondary); display:block; margin-bottom: 5px;">Filter
                                        by Status</label>
                                    <select id="statusFilter" class="form-control" onchange="filterRooms()">
                                        <option value="All">All Statuses</option>
                                        <option value="Available">Available</option>
                                        <option value="Occupied">Occupied</option>
                                        <option value="Maintenance">Maintenance</option>
                                        <option value="Reserved">Reserved</option>
                                    </select>
                                </div>
                            </div>

                            <div id="alertMessage"
                                style="display: none; padding: 15px; margin-bottom: 20px; border-radius: 4px;"></div>

                            <div class="panel">
                                <div class="panel-header">
                                    <span class="panel-title"><i class="fas fa-bed"></i> Room Inventory</span>
                                </div>
                                <div class="panel-body" style="padding: 0;">
                                    <div class="table-responsive">
                                        <table class="data-table" id="roomsTable">
                                            <thead>
                                                <tr>
                                                    <th>Room Number</th>
                                                    <th>Room Type</th>
                                                    <th>Floor</th>
                                                    <th>Status</th>
                                                    <th style="text-align:center;">Active</th>
                                                    <th>Actions</th>
                                                </tr>
                                            </thead>
                                            <tbody id="roomsTableBody">
                                                <tr>
                                                    <td colspan="6" style="text-align: center; padding: 20px;">Loading
                                                        room details...</td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>

                        </main>

                        <%@ include file="footer.jsp" %>

                </div>

                <!-- Add/Edit Room Modal -->
                <div id="roomModal" class="modal">
                    <div class="modal-content">
                        <span class="close-btn" onclick="closeModal()">&times;</span>
                        <h2 id="modalTitle"
                            style="margin-top: 0; margin-bottom: 20px; color: var(--admin-secondary); border-bottom: 1px solid #ddd; padding-bottom: 10px;">
                            Add Room</h2>

                        <form id="roomForm">
                            <input type="hidden" id="roomId" name="roomId">
                            <input type="hidden" id="action" name="action" value="add">

                            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px;">
                                <div class="form-group">
                                    <label for="roomNumber">Room Number *</label>
                                    <input type="text" id="roomNumber" name="roomNumber" class="form-control" required
                                        placeholder="e.g. 101">
                                </div>
                                <div class="form-group">
                                    <label for="floorNumber">Floor Number *</label>
                                    <input type="number" id="floorNumber" name="floorNumber" class="form-control"
                                        required placeholder="e.g. 1">
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="typeId">Room Type *</label>
                                <select id="typeId" name="typeId" class="form-control" required>
                                    <option value="">Select Room Type...</option>
                                </select>
                            </div>

                            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px;">
                                <div class="form-group">
                                    <label for="status">Status *</label>
                                    <select id="status" name="status" class="form-control" required>
                                        <option value="Available">Available</option>
                                        <option value="Occupied">Occupied</option>
                                        <option value="Maintenance">Maintenance</option>
                                        <option value="Reserved">Reserved</option>
                                    </select>
                                </div>
                                <div class="form-group"
                                    style="display: flex; flex-direction: column; justify-content: center; padding-top: 25px;">
                                    <label
                                        style="display: flex; align-items: center; gap: 10px; font-weight: normal; cursor:pointer;">
                                        <input type="checkbox" id="isActive" name="isActive" value="true" checked
                                            style="width: 18px; height: 18px;">
                                        Room Active
                                    </label>
                                </div>
                            </div>

                            <button type="submit" class="btn-submit" id="saveBtn">Save Room</button>
                        </form>
                    </div>
                </div>

                <script>
                    const API_URL = '${pageContext.request.contextPath}/RoomController';
                    const TYPE_API_URL = '${pageContext.request.contextPath}/RoomTypeController';
                    let allRooms = [];

                    document.addEventListener('DOMContentLoaded', () => {
                        loadRoomTypes();
                        loadRooms();

                        document.getElementById('roomForm').addEventListener('submit', function (e) {
                            e.preventDefault();
                            saveRoom();
                        });
                    });

                    function showAlert(message, isError = false) {
                        const alert = document.getElementById('alertMessage');
                        alert.textContent = message;
                        alert.style.display = 'block';
                        alert.style.backgroundColor = isError ? 'rgba(244, 67, 54, 0.1)' : 'rgba(76, 175, 80, 0.1)';
                        alert.style.color = isError ? 'var(--admin-danger)' : 'var(--admin-success)';
                        alert.style.borderLeft = '4px solid ' + (isError ? 'var(--admin-danger)' : 'var(--admin-success)');
                        setTimeout(() => { alert.style.display = 'none'; }, 5000);
                    }

                    function loadRoomTypes() {
                        fetch(TYPE_API_URL + '?action=list')
                            .then(response => response.json())
                            .then(data => {
                                const select = document.getElementById('typeId');
                                data.forEach(type => {
                                    const option = document.createElement('option');
                                    option.value = type.typeId;
                                    option.textContent = type.typeName;
                                    select.appendChild(option);
                                });
                            });
                    }

                    function loadRooms() {
                        fetch(API_URL + '?action=list')
                            .then(response => response.json())
                            .then(data => {
                                allRooms = data;
                                renderRoomsToTable(data);
                            })
                            .catch(() => showAlert('Error loading rooms.', true));
                    }

                    function filterRooms() {
                        const status = document.getElementById('statusFilter').value;
                        renderRoomsToTable(status === 'All' ? allRooms : allRooms.filter(r => r.status === status));
                    }

                    function renderRoomsToTable(data) {
                        const tbody = document.getElementById('roomsTableBody');
                        tbody.innerHTML = '';

                        if (data.length === 0) {
                            tbody.innerHTML = '<tr><td colspan="6" style="text-align:center; padding: 20px;">No rooms found.</td></tr>';
                            return;
                        }

                        data.forEach(room => {
                            const tr = document.createElement('tr');
                            const isActiveHtml = room.active
                                ? '<i class="fas fa-check-circle" style="color:var(--admin-success)"></i>'
                                : '<i class="fas fa-times-circle" style="color:var(--admin-danger)"></i>';

                            tr.innerHTML = `
                                <td><strong>\${room.roomNumber}</strong></td>
                                <td>\${room.typeName || 'Unknown'}</td>
                                <td>Floor \${room.floorNumber}</td>
                                <td><span class="status-badge status-\${room.status}">\${room.status}</span></td>
                                <td style="text-align:center;">\${isActiveHtml}</td>
                                <td>
                                    <button class="btn-action btn-edit" onclick='openEditModal(\${JSON.stringify(room).replace(/'/g, "\\'")})'>
                                        <i class="fas fa-edit"></i> Edit
                                    </button>
                                    <button class="btn-action btn-delete" onclick="deleteRoom(\${room.roomId})">
                                        <i class="fas fa-trash"></i> Delete
                                    </button>
                                </td>
                            `;
                            tbody.appendChild(tr);
                        });
                    }

                    function openAddModal() {
                        document.getElementById('modalTitle').innerText = 'Add Room';
                        document.getElementById('roomForm').reset();
                        document.getElementById('action').value = 'add';
                        document.getElementById('roomId').value = '';
                        document.getElementById('isActive').checked = true;
                        document.getElementById('roomModal').style.display = 'block';
                    }

                    function openEditModal(room) {
                        document.getElementById('modalTitle').innerText = 'Edit Room';
                        document.getElementById('action').value = 'update';
                        document.getElementById('roomId').value = room.roomId;
                        document.getElementById('roomNumber').value = room.roomNumber;
                        document.getElementById('typeId').value = room.typeId;
                        document.getElementById('floorNumber').value = room.floorNumber;
                        document.getElementById('status').value = room.status;
                        document.getElementById('isActive').checked = room.active;
                        document.getElementById('roomModal').style.display = 'block';
                    }

                    function closeModal() {
                        document.getElementById('roomModal').style.display = 'none';
                    }

                    function saveRoom() {
                        const form = document.getElementById('roomForm');
                        const dataObj = new URLSearchParams(new FormData(form));
                        if (!document.getElementById('isActive').checked) dataObj.set("isActive", "false");

                        const submitBtn = document.getElementById('saveBtn');
                        submitBtn.disabled = true;
                        submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Saving...';

                        fetch(API_URL, {
                            method: 'POST',
                            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                            body: dataObj
                        })
                            .then(r => r.json().then(data => ({ ok: r.ok, body: data })))
                            .then(res => {
                                if (res.ok) {
                                    showAlert(res.body.message);
                                    closeModal();
                                    loadRooms();
                                } else {
                                    throw new Error(res.body.error || 'Operation failed');
                                }
                            })
                            .catch(err => showAlert(err.message, true))
                            .finally(() => {
                                submitBtn.disabled = false;
                                submitBtn.innerHTML = 'Save Room';
                            });
                    }

                    function deleteRoom(id) {
                        if (confirm("Are you sure you want to delete this room?")) {
                            fetch(API_URL + '?action=delete&id=' + id)
                                .then(r => r.json().then(data => ({ ok: r.ok, body: data })))
                                .then(res => {
                                    if (res.ok) {
                                        showAlert(res.body.message);
                                        loadRooms();
                                    } else {
                                        throw new Error(res.body.error || 'Delete failed');
                                    }
                                })
                                .catch(err => showAlert(err.message, true));
                        }
                    }

                    window.onclick = e => { if (e.target == document.getElementById('roomModal')) closeModal(); }
                </script>
        </body>

        </html>