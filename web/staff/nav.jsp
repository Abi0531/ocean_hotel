<%-- Document : nav Description: Top navigation bar for the staff portal --%>
    <%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
        <nav class="top-nav">
            <div class="nav-left">
                <button class="menu-toggle" id="menuToggle">
                    <i class="fas fa-bars"></i>
                </button>
                <span class="nav-title">Staff Operations Console</span>
            </div>

            <div class="nav-right">
                <div class="nav-user">
                    <div class="nav-user-img">
                        ${sessionScope.staff_name != null ? sessionScope.staff_name.substring(0,1).toUpperCase() : 'S'}
                    </div>
                    <div class="nav-user-info">
                        <span class="nav-user-name">${sessionScope.staff_name != null ? sessionScope.staff_name : 'Staff
                            Member'}</span>
                        <span class="nav-user-role">${sessionScope.role_name != null ? sessionScope.role_name :
                            'Staff'}</span>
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
                if (sidebar) {
                    sidebar.classList.toggle('active');

                    // Toggle main wrapper margin if on desktop
                    if (window.innerWidth > 992) {
                        const wrapper = document.querySelector('.main-wrapper');
                        if (wrapper) {
                            if (sidebar.classList.contains('active')) {
                                wrapper.style.marginLeft = '0';
                            } else {
                                wrapper.style.marginLeft = '260px';
                            }
                        }
                    }
                }
            });
        </script>