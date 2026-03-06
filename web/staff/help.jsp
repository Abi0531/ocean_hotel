<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="model.Staff" %>
        <% Staff loggedInStaff=(Staff) session.getAttribute("loggedInStaff"); if (loggedInStaff==null) {
            response.sendRedirect("../login.jsp"); return; } %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Help & Support | Ocean View Resort</title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/staff/css/staff.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
                <style>
                    .faq-item {
                        margin-bottom: 20px;
                        padding-bottom: 20px;
                        border-bottom: 1px solid var(--staff-border);
                    }

                    .faq-question {
                        font-weight: 600;
                        color: var(--staff-secondary);
                        margin-bottom: 8px;
                        display: flex;
                        align-items: center;
                        gap: 10px;
                    }

                    .faq-answer {
                        color: var(--staff-text-light);
                        line-height: 1.6;
                    }
                </style>
            </head>

            <body>
                <%@ include file="sidebar.jsp" %>
                    <div class="main-wrapper">
                        <%@ include file="nav.jsp" %>
                            <main class="content-area">
                                <div class="page-header">
                                    <h1 class="page-title">Help & Support</h1>
                                    <div class="breadcrumb">
                                        <a href="dashboard.jsp">Home</a> / Help
                                    </div>
                                </div>

                                <div class="dashboard-grid">
                                    <div class="stat-card" style="text-align: center; flex-direction: column;">
                                        <div class="stat-icon primary" style="margin-right: 0; margin-bottom: 15px;">
                                            <i class="fas fa-headset"></i>
                                        </div>
                                        <h3>IT Support</h3>
                                        <p>Internal Ext: 101</p>
                                    </div>
                                    <div class="stat-card" style="text-align: center; flex-direction: column;">
                                        <div class="stat-icon success" style="margin-right: 0; margin-bottom: 15px;">
                                            <i class="fas fa-user-shield"></i>
                                        </div>
                                        <h3>Security</h3>
                                        <p>Internal Ext: 911</p>
                                    </div>
                                    <div class="stat-card" style="text-align: center; flex-direction: column;">
                                        <div class="stat-icon warning" style="margin-right: 0; margin-bottom: 15px;">
                                            <i class="fas fa-book"></i>
                                        </div>
                                        <h3>Manuals</h3>
                                        <p>View PDF Guides</p>
                                    </div>
                                </div>

                                <div class="panel">
                                    <div class="panel-header">
                                        <span class="panel-title"><i class="fas fa-question-circle"></i> Frequently
                                            Asked Questions</span>
                                    </div>
                                    <div class="panel-body">
                                        <div class="faq-item">
                                            <div class="faq-question"><i class="fas fa-plus-circle"></i> How do I
                                                process a check-in?</div>
                                            <div class="faq-answer">Use the QR Scanner tool in the sidebar to scan the
                                                guest's booking confirmation. If that fails, go to Reservations and
                                                search for their name manually.</div>
                                        </div>
                                        <div class="faq-item">
                                            <div class="faq-question"><i class="fas fa-plus-circle"></i> How do I
                                                generate an invoice?</div>
                                            <div class="faq-answer">Navigate to the 'Generate Bill' section, select the
                                                checkout booking, verify the additional charges, and click 'Print
                                                Invoice'.</div>
                                        </div>
                                        <div class="faq-item">
                                            <div class="faq-question"><i class="fas fa-plus-circle"></i> What if a guest
                                                wants to extend their stay?</div>
                                            <div class="faq-answer">Check room availability for the extended dates in
                                                the Reservations section. If available, update the checkout date and
                                                collect the additional payment.</div>
                                        </div>
                                    </div>
                                </div>
                            </main>
                            <%@ include file="footer.jsp" %>
                    </div>
            </body>

            </html>