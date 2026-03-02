<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login – Ocean View Resort</title>
        <meta name="description" content="Sign in to your Ocean View Resort account.">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link
            href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&family=Playfair+Display:wght@600;700&display=swap"
            rel="stylesheet">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/User/css/login.css">
    </head>

    <body>

        <div class="auth-card">
            <!-- Logo -->
            <div class="logo-area">
                <span class="logo-icon">&#127754;</span>
                <h1>Ocean View Resort</h1>
                <p>Welcome back! Sign in to continue.</p>
            </div>

            <%-- Error alert --%>
                <% if (request.getAttribute("error") !=null) { %>
                    <div class="alert alert-error">
                        &#9888; <%= request.getAttribute("error") %>
                    </div>
                    <% } %>

                        <%-- Success alert (from registration or logout) --%>
                            <% if (request.getParameter("message") !=null) { %>
                                <div class="alert alert-success">
                                    &#10003; <%= request.getParameter("message") %>
                                </div>
                                <% } %>
                                    <% if (session.getAttribute("successMessage") !=null) { %>
                                        <div class="alert alert-success">
                                            &#10003; <%= session.getAttribute("successMessage") %>
                                        </div>
                                        <% session.removeAttribute("successMessage"); %>
                                            <% } %>

                                                <form action="LoginServlet" method="POST">

                                                    <div class="form-group">
                                                        <label for="email">Email Address or Username</label>
                                                        <div class="input-wrap">
                                                            <span class="input-icon">&#9993;</span>
                                                            <input type="text" id="email" name="username" required
                                                                placeholder="enter your email Address"
                                                                value="${requestScope.username}">
                                                        </div>
                                                    </div>

                                                    <div class="form-group">
                                                        <label for="password">Password</label>
                                                        <div class="input-wrap">
                                                            <span class="input-icon">&#128274;</span>
                                                            <input type="password" id="password" name="password"
                                                                required placeholder="Enter your password">
                                                            <span class="toggle-pw" id="togglePw">&#128065;</span>
                                                        </div>
                                                    </div>

                                                    <button type="submit" class="btn-submit">Sign In
                                                        &nbsp;&#8594;</button>
                                                </form>

                                                <div class="divider"><span>New here?</span></div>

                                                <div class="auth-footer">
                                                    Don't have an account?&nbsp;
                                                    <a href="${pageContext.request.contextPath}/register.jsp">Create
                                                        Account</a>
                                                </div>

                                                <a href="${pageContext.request.contextPath}/User/home.jsp"
                                                    class="back-home">&#8592; Back to Home</a>
        </div>

        <script>
            document.getElementById('togglePw').addEventListener('click', function () {
                const pw = document.getElementById('password');
                const isHidden = pw.type === 'password';
                pw.type = isHidden ? 'text' : 'password';
                this.style.color = isHidden ? 'rgba(255,255,255,0.85)' : 'rgba(255,255,255,0.45)';
            });
        </script>
    </body>

    </html>