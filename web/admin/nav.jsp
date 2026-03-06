<%-- Document : nav Description: Top navigation bar for the admin portal --%>
    <%@page contentType="text/html" pageEncoding="UTF-8" %>
        <nav class="top-nav">
            <div class="nav-left">
                <button class="menu-toggle" id="menuToggle">
                    <i class="fas fa-bars"></i>
                </button>
                <span class="nav-title">Administration Console</span>
            </div>

            <div class="nav-right">
                <div class="nav-user">
                    <!-- Using the logged-in staff/admin name from session if available -->
                    <div class="nav-user-img">
                        ${sessionScope.staff_name != null ?
                        sessionScope.staff_name.substring(0,1).toUpperCase() : 'A'}
                    </div>
                    <div class="nav-user-info">
                        <span class="nav-user-name">${sessionScope.staff_name != null ?
                            sessionScope.staff_name : 'Administrator'}</span>
                        <span class="nav-user-role">${sessionScope.role_name != null ? sessionScope.role_name :
                            'System Admin'}</span>
                    </div>
                </div>
                <a href="${pageContext.request.contextPath}/LogoutServlet" class="btn-logout">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </nav>

        <script>
            document.getElementById('menuToggle').addEventListener('click', function () {
                const sidebar = document.querySelector('.sidebar');
                sidebar.classList.toggle('active');

                // Optional: Toggle main wrapper margin if on desktop
                if (window.innerWidth > 992) {
                    const wrapper = document.querySelector('.main-wrapper');
                    if (sidebar.style.transform === 'translateX(-100%)') {
                        sidebar.style.transform = 'translateX(0)';
                        wrapper.style.marginLeft = '260px';
                    } else {
                        sidebar.style.transform = 'translateX(-100%)';
                        wrapper.style.marginLeft = '0';
                    }
                }
            });
        </script>