<%@ page language="java" contentType="text/html" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>QR Scanner | Ocean View Resort</title>

        <!-- Admin CSS -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/css/admin.css">

        <!-- Font Awesome -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

        <!-- html5-qrcode library (CDNJS is very reliable for mobile) -->
        <script src="https://cdnjs.cloudflare.com/ajax/libs/html5-qrcode/2.3.8/html5-qrcode.min.js"></script>

        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            .scanner-container {
                max-width: 600px;
                margin: 40px auto;
                text-align: center;
            }

            #reader {
                width: 100%;
                min-height: 300px;
                border: 2px solid #1a73e8;
                border-radius: 12px;
                overflow: hidden;
                background: #000;
            }

            /* Custom styles for html5-qrcode scanner */
            #reader__scan_region {
                min-height: 250px;
            }

            #reader__dashboard_section {
                padding: 10px;
            }

            #reader__dashboard_section_csr button {
                background: #1a73e8;
                color: white;
                border: none;
                padding: 10px 20px;
                border-radius: 5px;
                cursor: pointer;
                margin: 5px;
                font-size: 14px;
            }

            #reader__dashboard_section_csr button:hover {
                background: #1557b0;
            }

            #reader__dashboard_section_swa {
                display: flex;
                justify-content: center;
                align-items: center;
                gap: 10px;
            }

            .scanner-header {
                margin-bottom: 25px;
            }

            .scanner-header i {
                font-size: 3rem;
                color: #1a73e8;
                margin-bottom: 15px;
            }

            .scanner-header h2 {
                color: #333;
                margin-bottom: 10px;
            }

            .scanner-header p {
                color: #666;
            }

            .status-box {
                margin-top: 20px;
                padding: 15px;
                border-radius: 8px;
                display: none;
                animation: slideIn 0.3s ease;
            }

            @keyframes slideIn {
                from {
                    opacity: 0;
                    transform: translateY(-10px);
                }

                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .status-success {
                background-color: #e8f5e9;
                color: #2e7d32;
                border: 1px solid #2e7d32;
                display: block;
            }

            .status-error {
                background-color: #ffebee;
                color: #c62828;
                border: 1px solid #c62828;
                display: block;
            }

            .status-info {
                background-color: #e3f2fd;
                color: #1565c0;
                border: 1px solid #1565c0;
                display: block;
            }

            .instructions {
                margin-top: 20px;
                color: #666;
                font-size: 0.9rem;
            }

            .instructions i {
                color: #1a73e8;
                margin-right: 5px;
            }

            .manual-input {
                margin-top: 20px;
                padding: 15px;
                border-top: 1px solid #ddd;
            }

            .manual-input button {
                background: #4caf50;
                color: white;
                border: none;
                padding: 10px 20px;
                border-radius: 5px;
                cursor: pointer;
                font-size: 14px;
            }

            .manual-input button:hover {
                background: #388e3c;
            }

            .back-button {
                margin-top: 20px;
                text-align: center;
            }

            .back-button a {
                display: inline-block;
                padding: 8px 16px;
                background: #f5f5f5;
                color: #333;
                text-decoration: none;
                border-radius: 5px;
                transition: background 0.3s;
            }

            .back-button a:hover {
                background: #e0e0e0;
            }

            .back-button i {
                margin-right: 5px;
            }

            /* Result Modal Styles */
            .result-modal {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: rgba(0, 0, 0, 0.8);
                display: none;
                justify-content: center;
                align-items: center;
                z-index: 10000;
                backdrop-filter: blur(5px);
            }

            .result-content {
                background: white;
                padding: 40px;
                border-radius: 20px;
                text-align: center;
                max-width: 400px;
                width: 90%;
                box-shadow: 0 20px 50px rgba(0, 0, 0, 0.3);
                transform: scale(0.8);
                transition: transform 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            }

            .result-modal.active {
                display: flex;
            }

            .result-modal.active .result-content {
                transform: scale(1);
            }

            .result-icon {
                font-size: 60px;
                margin-bottom: 20px;
            }

            .icon-success {
                color: #28a745;
            }

            .icon-error {
                color: #dc3545;
            }

            .result-title {
                font-size: 1.5rem;
                font-weight: 700;
                margin-bottom: 15px;
                color: #333;
            }

            .result-text {
                color: #666;
                margin-bottom: 25px;
                line-height: 1.5;
            }

            .modal-btn {
                background: #1a73e8;
                color: white;
                border: none;
                padding: 12px 30px;
                border-radius: 8px;
                font-weight: 600;
                cursor: pointer;
                transition: background 0.2s;
            }

            .modal-btn:hover {
                background: #1557b0;
            }
        </style>
    </head>

    <body>
        <!-- SIDEBAR INCLUDE -->
        <%@ include file="sidebar.jsp" %>

            <div class="main-wrapper">
                <!-- TOP NAV INCLUDE -->
                <%@ include file="nav.jsp" %>

                    <main class="content-area">
                        <div class="page-header">
                            <h1 class="page-title">QR Check-in Scanner</h1>
                            <div class="breadcrumb">
                                <a href="dashboard.jsp">Home</a> / QR Scanner
                            </div>
                        </div>

                        <div class="panel">
                            <div class="panel-body">
                                <div class="scanner-container">
                                    <div class="scanner-header">
                                        <i class="fas fa-qrcode"></i>
                                        <h2>Scan Guest QR Code</h2>
                                        <p>Point the camera at the guest's digital or printed QR code</p>
                                    </div>

                                    <!-- QR Scanner will be rendered here -->
                                    <div id="reader"></div>

                                    <!-- Status message display -->
                                    <div id="status" class="status-box">
                                        <span id="statusMessage"></span>
                                    </div>

                                    <div class="instructions">
                                        <i class="fas fa-info-circle"></i>
                                        This scanner will automatically process the check-in once a valid code is
                                        detected.
                                    </div>

                                    <!-- Manual input option -->
                                    <div class="manual-input">
                                        <p>Having trouble scanning?</p>
                                        <button onclick="manualCheckin()">
                                            <i class="fas fa-keyboard"></i> Enter Code Manually
                                        </button>
                                    </div>

                                    <!-- Back button -->
                                    <div class="back-button">
                                        <a href="dashboard.jsp">
                                            <i class="fas fa-arrow-left"></i> Back to Dashboard
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </main>

                    <%@ include file="footer.jsp" %>
            </div>

            <!-- Result Modal HTML -->
            <div id="resultModal" class="result-modal">
                <div class="result-content">
                    <div id="resultIcon" class="result-icon"></div>
                    <div id="resultTitle" class="result-title"></div>
                    <div id="resultText" class="result-text"></div>
                    <button class="modal-btn" onclick="resetScanner()">Scan Next Guest</button>
                    <p style="margin-top: 15px; font-size: 0.8rem; color: #999;">Auto-resetting in <span
                            id="timer">5</span>s...</p>
                </div>
            </div>

            <script>
                let html5QrcodeScanner = null;
                let isScanning = false;

                // Initialize scanner when everything is fully loaded
                window.onload = function () {
                    // Small delay to ensure library initialization
                    setTimeout(initializeScanner, 500);
                };

                function initializeScanner() {
                    // 1. Check if library is loaded
                    if (typeof Html5QrcodeScanner === 'undefined') {
                        showStatus('<b>Library Error:</b> The scanner library failed to load on your phone.<br>' +
                            '<button onclick="location.reload()" style="margin-top:10px; padding:5px 10px; background:#1a73e8; color:white; border:none; border-radius:3px;">Retry Load</button>', 'error');
                        console.error('Html5QrcodeScanner is not defined.');
                        return;
                    }

                    // 2. Check if secure context and mediaDevices availability
                    const isSecure = location.protocol === 'https:' || location.hostname === 'localhost' || location.hostname === '127.0.0.1';

                    if (!navigator.mediaDevices || !navigator.mediaDevices.getUserMedia) {
                        if (!isSecure) {
                            showStatus('<b>Security Block:</b> Your browser has disabled the camera because this site is not secure.<br><br>' +
                                '<b>How to fix:</b><br>' +
                                '1. On Laptop: Use <u style="color:blue">localhost</u> instead of an IP address.<br>' +
                                '2. On Mobile: You MUST use an HTTPS (secure) connection for the camera to work.', 'error');
                        } else {
                            showStatus('Your browser does not support camera access. Please ensure you are using a modern version of Chrome, Firefox, or Safari.', 'error');
                        }
                        return;
                    }

                    // 3. Robust Secure Context Check (Double check for modern browsers)
                    if (!isSecure) {
                        showStatus('<b>Security Error:</b> Camera access is only allowed over HTTPS or localhost.<br>Please access the site via <u>localhost</u> or a secure connection.', 'error');
                        return;
                    }

                    try {
                        const config = {
                            fps: 15,
                            qrbox: { width: 250, height: 250 },
                            aspectRatio: 1.0,
                            rememberLastUsedCamera: true,
                            // mobile optimization: prefer back camera
                            videoConstraints: {
                                facingMode: "environment"
                            }
                        };

                        html5QrcodeScanner = new Html5QrcodeScanner("reader", config);

                        html5QrcodeScanner.render(onScanSuccess, (error) => {
                            // Only show error status if we haven't successfully started yet
                            // And ignore the constant 'NotFound' errors while scanning
                            if (!isScanning && error && !error.includes('NotFound')) {
                                console.warn('Initialization error feedback:', error);
                            }
                        });

                        isScanning = true;
                        showStatus('<i class="fas fa-video"></i> Scanner active. Point at a QR code.', 'info');
                    } catch (error) {
                        console.error('Scanner initialization error:', error);
                        showStatus('<b>Initialization Error:</b> ' + error.message + '<br>Please refresh the page and allow camera access.', 'error');
                    }
                }

                function onScanSuccess(decodedText, decodedResult) {
                    console.log('Scan success:', decodedText);

                    // Stop scanning
                    if (html5QrcodeScanner && isScanning) {
                        html5QrcodeScanner.clear();
                        isScanning = false;
                    }

                    // Show processing status
                    showStatus('Processing QR Code...', 'info');

                    // Validate QR code format
                    if (decodedText && decodedText.includes('action=staffConfirm')) {
                        processValidQRCode(decodedText);
                    } else {
                        showStatus('Invalid QR Code! Please scan a valid check-in QR code.', 'error');

                        // Restart scanner after 3 seconds
                        setTimeout(() => {
                            restartScanner();
                        }, 3000);
                    }
                }

                function onScanError(errorMessage) {
                    // Ignore most scanning errors to prevent console spam
                    if (errorMessage && !errorMessage.includes('NotFound')) {
                        console.warn('Scan error:', errorMessage);
                    }
                }


                function processValidQRCode(qrContent) {
                    try {
                        const url = new URL(qrContent);
                        const id = url.searchParams.get('id');

                        if (id) {
                            showStatus('<i class="fas fa-spinner fa-spin"></i> Processing check-in...', 'info');

                            // FIX: Use relative URL to ensure we hit the current origin (where staff is logged in)
                            // This ensures the JSESSIONID cookie is sent and prevents "Authentication Required"
                            const ajaxUrl = '../ActionHandlerServlet?action=staffConfirm&id=' + id + '&ajax=true';

                            fetch(ajaxUrl)
                                .then(response => response.json())
                                .then(data => {
                                    if (data.success) {
                                        showResultModal(true, 'Check-in Successful', data.message);
                                    } else {
                                        showResultModal(false, 'Check-in Failed', data.message);
                                    }
                                })
                                .catch(error => {
                                    console.error('AJAX Error:', error);
                                    showResultModal(false, 'System Error', 'Could not connect to the server. Please try again.');
                                });
                        } else {
                            throw new Error('Invalid QR Data');
                        }
                    } catch (e) {
                        console.error('Parsing error:', e);
                        showResultModal(false, 'Invalid QR Code', 'This code is not recognized by the Ocean Hotel system.');
                    }
                }

                function showResultModal(success, title, text) {
                    const modal = document.getElementById('resultModal');
                    const icon = document.getElementById('resultIcon');
                    const titleEl = document.getElementById('resultTitle');
                    const textEl = document.getElementById('resultText');
                    const timerEl = document.getElementById('timer');

                    icon.className = 'result-icon ' + (success ? 'icon-success' : 'icon-error');
                    icon.innerHTML = success ? '<i class="fas fa-check-circle"></i>' : '<i class="fas fa-exclamation-circle"></i>';
                    titleEl.innerText = title;
                    textEl.innerText = text;

                    modal.classList.add('active');

                    // Auto-reset timer
                    let timeLeft = 5;
                    timerEl.innerText = timeLeft;

                    const countdown = setInterval(() => {
                        timeLeft--;
                        timerEl.innerText = timeLeft;
                        if (timeLeft <= 0) {
                            clearInterval(countdown);
                            resetScanner();
                        }
                    }, 1000);

                    // Store countdown on modal to clear it if manual reset
                    modal.dataset.countdown = countdown;
                }

                function showStatus(message, type) {
                    const statusBox = document.getElementById('status');
                    const messageSpan = document.getElementById('statusMessage');

                    // Set status type
                    statusBox.className = 'status-box';
                    statusBox.classList.add('status-' + type);

                    // Set icon based on type
                    let icon = '';
                    switch (type) {
                        case 'success':
                            icon = '<i class="fas fa-check-circle"></i> ';
                            break;
                        case 'error':
                            icon = '<i class="fas fa-times-circle"></i> ';
                            break;
                        case 'info':
                            icon = '<i class="fas fa-info-circle"></i> ';
                            break;
                    }

                    messageSpan.innerHTML = icon + message;
                    statusBox.style.display = 'block';
                }

                function resetScanner() {
                    const modal = document.getElementById('resultModal');

                    // Clear any active countdown
                    if (modal.dataset.countdown) {
                        clearInterval(parseInt(modal.dataset.countdown));
                    }

                    modal.classList.remove('active');

                    // Restart scanner if it was stopped
                    if (html5QrcodeScanner) {
                        html5QrcodeScanner.render(onScanSuccess, (error) => { });
                    }

                    showStatus('<i class="fas fa-video"></i> Scanner ready. Point at a QR code.', 'info');
                }

                function manualCheckin() {
                    const bookingId = prompt('Please enter the Booking ID (Numeric):');
                    if (bookingId && bookingId.trim() !== '') {
                        const mockQRData = '${pageContext.request.contextPath}/ActionHandlerServlet?action=staffConfirm&id=' + bookingId.trim();
                        processValidQRCode(mockQRData);
                    }
                }

                // Clean up scanner when page unloads
                window.addEventListener('beforeunload', function () {
                    if (html5QrcodeScanner && isScanning) {
                        try {
                            html5QrcodeScanner.clear();
                        } catch (e) {
                            console.log('Cleanup error:', e);
                        }
                    }
                });
            </script>
    </body>

    </html>