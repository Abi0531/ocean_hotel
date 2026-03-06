<%-- Document : room_types Description: Admin page to manage Room Types --%>
    <%@page contentType="text/html" pageEncoding="UTF-8" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Manage Room Types | Ocean View Resort</title>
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
                    width: 70%;
                    max-width: 700px;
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
                    margin-top: 10px;
                }

                .header-actions {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                }

                .grid-2 {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 20px;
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
                                    <h1 class="page-title">Manage Room Types</h1>
                                    <div class="breadcrumb">
                                        <a href="dashboard.jsp">Home</a> / Room Types
                                    </div>
                                </div>
                                <button class="btn-add" onclick="openAddModal()">
                                    <i class="fas fa-plus"></i> Add Room Type
                                </button>
                            </div>

                            <div id="alertMessage"
                                style="display: none; padding: 15px; margin-bottom: 20px; border-radius: 4px;"></div>

                            <div class="panel">
                                <div class="panel-header">
                                    <span class="panel-title"><i class="fas fa-layer-group"></i> Room Categories</span>
                                </div>
                                <div class="panel-body" style="padding: 0;">
                                    <div class="table-responsive">
                                        <table class="data-table" id="roomTypesTable">
                                            <thead>
                                                <tr>
                                                    <th>ID</th>
                                                    <th>Type Name</th>
                                                    <th>Base Price</th>
                                                    <th>Capacity</th>
                                                    <th>Total Rooms</th>
                                                    <th>Actions</th>
                                                </tr>
                                            </thead>
                                            <tbody id="roomTypesTableBody">
                                                <tr>
                                                    <td colspan="6" style="text-align: center; padding: 20px;">Loading
                                                        room types...</td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>

                        </main>

                        <%@ include file="footer.jsp" %>

                </div>

                <!-- Add/Edit Modal -->
                <div id="roomTypeModal" class="modal">
                    <div class="modal-content">
                        <span class="close-btn" onclick="closeModal()">&times;</span>
                        <h2 id="modalTitle"
                            style="margin-top: 0; margin-bottom: 20px; color: var(--admin-secondary); border-bottom: 1px solid #ddd; padding-bottom: 10px;">
                            Add Room Type</h2>

                        <form id="roomTypeForm" enctype="multipart/form-data">
                            <input type="hidden" id="typeId" name="typeId">
                            <input type="hidden" id="action" name="action" value="add">
                            <input type="hidden" id="existingImageUrl" name="existingImageUrl">

                            <div class="form-group">
                                <label for="typeName">Type Name *</label>
                                <input type="text" id="typeName" name="typeName" class="form-control" required
                                    placeholder="e.g. Deluxe Sea View">
                            </div>

                            <div class="grid-2">
                                <div class="form-group">
                                    <label for="basePrice">Base Price (LKR) *</label>
                                    <input type="number" step="0.01" id="basePrice" name="basePrice"
                                        class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="bedType">Bed Configuration *</label>
                                    <input type="text" id="bedType" name="bedType" class="form-control"
                                        placeholder="e.g. 1 King or 2 Twins" required>
                                </div>
                            </div>

                            <div class="grid-2">
                                <div class="form-group">
                                    <label for="maxAdults">Max Adults *</label>
                                    <input type="number" id="maxAdults" name="maxAdults" class="form-control" min="1"
                                        required>
                                </div>
                                <div class="form-group">
                                    <label for="maxChildren">Max Children</label>
                                    <input type="number" id="maxChildren" name="maxChildren" class="form-control"
                                        min="0" value="0">
                                </div>
                            </div>

                            <!-- Auto-create logic only for new types -->
                            <div class="grid-2" id="autoCreateSection">
                                <div class="form-group">
                                    <label for="totalRooms">Auto-create Count *</label>
                                    <input type="number" id="totalRooms" name="totalRooms" class="form-control" min="1"
                                        value="1">
                                    <small style="color:#666;">Create this many rooms initially.</small>
                                </div>
                                <div class="form-group">
                                    <label for="floorNumber">Initial Floor *</label>
                                    <input type="number" id="floorNumber" name="floorNumber" class="form-control"
                                        min="1" value="1">
                                    <small style="color:#666;">Rooms will start with this floor digit.</small>
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="imageFile">Room Image (Upload)</label>
                                <input type="file" id="imageFile" name="imageFile" class="form-control"
                                    accept="image/*">
                                <small id="currentImageHint"
                                    style="display:none; color: #666; margin-top: 5px;"></small>
                            </div>

                            <div class="form-group">
                                <label for="description">Description</label>
                                <textarea id="description" name="description" class="form-control" rows="3"></textarea>
                            </div>

                            <button type="submit" class="btn-submit" id="saveBtn">Save Room Type</button>
                        </form>
                    </div>
                </div>

                <script>
                    const API_URL = '${pageContext.request.contextPath}/RoomTypeController';

                    document.addEventListener('DOMContentLoaded', () => {
                        loadRoomTypes();
                        document.getElementById('roomTypeForm').addEventListener('submit', function (e) {
                            e.preventDefault();
                            saveRoomType();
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
                        fetch(API_URL + '?action=list')
                            .then(response => response.json())
                            .then(data => {
                                const tbody = document.getElementById('roomTypesTableBody');
                                tbody.innerHTML = '';

                                if (data.length === 0) {
                                    tbody.innerHTML = '<tr><td colspan="6" style="text-align:center; padding: 20px;">No room types found.</td></tr>';
                                    return;
                                }

                                data.forEach(type => {
                                    const tr = document.createElement('tr');
                                    tr.innerHTML = `
                                        <td>#\${type.typeId}</td>
                                        <td><strong>\${type.typeName}</strong><br><small style="color:#666">\${type.bedType || ''}</small></td>
                                        <td>LKR \${type.basePrice.toLocaleString()}</td>
                                        <td><i class="fas fa-user"></i> \${type.maxAdults} / <i class="fas fa-child"></i> \${type.maxChildren}</td>
                                        <td>\${type.totalRooms}</td>
                                        <td>
                                            <button class="btn-action btn-edit" onclick='openEditModal(\${JSON.stringify(type).replace(/'/g, "\\'")})'>
                                                <i class="fas fa-edit"></i> Edit
                                            </button>
                                            <button class="btn-action btn-delete" onclick="deleteType(\${type.typeId})">
                                                <i class="fas fa-trash"></i> Delete
                                            </button>
                                        </td>
                                    `;
                                    tbody.appendChild(tr);
                                });
                            })
                            .catch(() => showAlert('Error loading room types.', true));
                    }

                    function openAddModal() {
                        document.getElementById('modalTitle').innerText = 'Add Room Type';
                        document.getElementById('roomTypeForm').reset();
                        document.getElementById('action').value = 'add';
                        document.getElementById('typeId').value = '';
                        document.getElementById('existingImageUrl').value = '';
                        document.getElementById('currentImageHint').style.display = 'none';
                        document.getElementById('autoCreateSection').style.display = 'grid';
                        document.getElementById('roomTypeModal').style.display = 'block';
                    }

                    function openEditModal(type) {
                        document.getElementById('modalTitle').innerText = 'Edit Room Type';
                        document.getElementById('action').value = 'update';
                        document.getElementById('autoCreateSection').style.display = 'none';

                        document.getElementById('typeId').value = type.typeId;
                        document.getElementById('typeName').value = type.typeName;
                        document.getElementById('basePrice').value = type.basePrice;
                        document.getElementById('bedType').value = type.bedType;
                        document.getElementById('maxAdults').value = type.maxAdults;
                        document.getElementById('maxChildren').value = type.maxChildren;
                        document.getElementById('description').value = type.description;
                        document.getElementById('existingImageUrl').value = type.imageUrl;

                        const hint = document.getElementById('currentImageHint');
                        if (type.imageUrl && type.imageUrl.trim() !== '') {
                            hint.style.display = 'block';
                            hint.innerText = 'Current: ' + type.imageUrl.split('/').pop();
                        } else {
                            hint.style.display = 'none';
                        }

                        document.getElementById('roomTypeModal').style.display = 'block';
                    }

                    function closeModal() {
                        document.getElementById('roomTypeModal').style.display = 'none';
                    }

                    function saveRoomType() {
                        const form = document.getElementById('roomTypeForm');
                        const formData = new FormData(form);

                        const submitBtn = document.getElementById('saveBtn');
                        submitBtn.disabled = true;
                        submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Saving...';

                        fetch(API_URL, {
                            method: 'POST',
                            body: formData
                        })
                            .then(r => r.json().then(data => ({ ok: r.ok, body: data })))
                            .then(res => {
                                if (res.ok) {
                                    showAlert(res.body.message);
                                    closeModal();
                                    loadRoomTypes();
                                } else {
                                    throw new Error(res.body.error || 'Operation failed');
                                }
                            })
                            .catch(err => showAlert(err.message, true))
                            .finally(() => {
                                submitBtn.disabled = false;
                                submitBtn.innerHTML = 'Save Room Type';
                            });
                    }

                    function deleteType(id) {
                        if (confirm("DANGER: This will delete the room type and may affect associated rooms. Continue?")) {
                            fetch(API_URL + '?action=delete&id=' + id)
                                .then(r => r.json().then(data => ({ ok: r.ok, body: data })))
                                .then(res => {
                                    if (res.ok) {
                                        showAlert(res.body.message);
                                        loadRoomTypes();
                                    } else {
                                        throw new Error(res.body.error || 'Delete failed');
                                    }
                                })
                                .catch(err => showAlert(err.message, true));
                        }
                    }

                    window.onclick = e => { if (e.target == document.getElementById('roomTypeModal')) closeModal(); }
                </script>
        </body>

        </html>