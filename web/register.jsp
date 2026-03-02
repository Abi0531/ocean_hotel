<%-- register.jsp - Ocean View Resort Customer Registration --%>
    <%@page contentType="text/html" pageEncoding="UTF-8" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Create Account – Ocean View Resort</title>
            <meta name="description" content="Register for an Ocean View Resort account.">
            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link
                href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&family=Playfair+Display:wght@600;700&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/User/css/register.css">
        </head>

        <body>

            <div class="auth-card">
                <!-- Logo -->
                <div class="logo-area">
                    <span class="logo-icon">&#127754;</span>
                    <h1>Ocean View Resort</h1>
                    <p>Create your free guest account</p>
                </div>

                <%-- Error alert --%>
                    <% if (request.getAttribute("error") !=null) { %>
                        <div class="alert alert-error">&#9888; <%= request.getAttribute("error") %>
                        </div>
                        <% } %>

                            <%-- Success alert --%>
                                <% if (session.getAttribute("successMessage") !=null) { %>
                                    <div class="alert alert-success">&#10003; <%= session.getAttribute("successMessage")
                                            %>
                                    </div>
                                    <% session.removeAttribute("successMessage"); %>
                                        <% } %>

                                            <form action="${pageContext.request.contextPath}/CustomerController"
                                                method="POST" onsubmit="return validateForm()" novalidate>
                                                <input type="hidden" name="action" value="register">

                                                <!-- PERSONAL INFO -->
                                                <div class="section-label">&#128100; Personal Information</div>
                                                <div class="form-grid">
                                                    <div class="form-group">
                                                        <label for="firstName" class="required-star">First Name</label>
                                                        <div class="input-wrap">
                                                            <span class="input-icon">&#128100;</span>
                                                            <input type="text" id="firstName" name="firstName" required
                                                                placeholder="John" value="${requestScope.firstName}">
                                                        </div>
                                                    </div>
                                                    <div class="form-group">
                                                        <label for="lastName" class="required-star">Last Name</label>
                                                        <div class="input-wrap">
                                                            <span class="input-icon">&#128100;</span>
                                                            <input type="text" id="lastName" name="lastName" required
                                                                placeholder="Smith" value="${requestScope.lastName}">
                                                        </div>
                                                    </div>
                                                    <div class="form-group col-full">
                                                        <label for="email" class="required-star">Email Address</label>
                                                        <div class="input-wrap">
                                                            <span class="input-icon">&#9993;</span>
                                                            <input type="email" id="email" name="email" required
                                                                placeholder="john@example.com"
                                                                value="${requestScope.email}">
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- SECURITY -->
                                                <div class="section-label">&#128274; Security</div>
                                                <div class="form-grid">
                                                    <div class="form-group">
                                                        <label for="password" class="required-star">Password</label>
                                                        <div class="input-wrap">
                                                            <span class="input-icon">&#128274;</span>
                                                            <input type="password" id="password" name="password"
                                                                required placeholder="Min. 6 characters"
                                                                oninput="updateStrength(this.value)">
                                                            <span class="toggle-pw"
                                                                onclick="togglePw('password', this)">&#128065;</span>
                                                        </div>
                                                        <div class="pw-strength">
                                                            <div class="pw-bar" id="pwBar"></div>
                                                        </div>
                                                    </div>
                                                    <div class="form-group">
                                                        <label for="confirmPassword" class="required-star">Confirm
                                                            Password</label>
                                                        <div class="input-wrap">
                                                            <span class="input-icon">&#128274;</span>
                                                            <input type="password" id="confirmPassword"
                                                                name="confirmPassword" required
                                                                placeholder="Repeat password">
                                                            <span class="toggle-pw"
                                                                onclick="togglePw('confirmPassword', this)">&#128065;</span>
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- CONTACT -->
                                                <div class="section-label">&#128222; Contact Details</div>
                                                <div class="form-grid">
                                                    <div class="form-group">
                                                        <label for="phone" class="required-star">Phone Number</label>
                                                        <div class="input-wrap">
                                                            <span class="input-icon">&#128222;</span>
                                                            <input type="tel" id="phone" name="phone" required
                                                                placeholder="+1 234 567 8900"
                                                                value="${requestScope.phone}">
                                                        </div>
                                                    </div>
                                                    <div class="form-group col-full">
                                                        <label for="address">Address (optional)</label>
                                                        <div class="input-wrap textarea-wrap">
                                                            <span class="input-icon">&#127968;</span>
                                                            <textarea id="address" name="address"
                                                                placeholder="Enter your address...">${requestScope.address}</textarea>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="btn-group">
                                                    <button type="submit" class="btn-submit">&#9989; Create
                                                        Account</button>
                                                    <a href="${pageContext.request.contextPath}/login.jsp"
                                                        class="btn-back">&#8592; Sign In</a>
                                                </div>
                                            </form>

                                            <div class="auth-footer">
                                                Already have an account? <a
                                                    href="${pageContext.request.contextPath}/login.jsp">Sign in here</a>
                                            </div>
                                            <div class="req-note">Fields marked with * are required</div>
            </div>

            <script>
                function togglePw(fieldId, icon) {
                    const el = document.getElementById(fieldId);
                    const hide = el.type === 'password';
                    el.type = hide ? 'text' : 'password';
                    icon.style.color = hide ? 'rgba(255,255,255,0.85)' : 'rgba(255,255,255,0.4)';
                }

                function updateStrength(val) {
                    const bar = document.getElementById('pwBar');
                    let score = 0;
                    if (val.length >= 6) score++;
                    if (val.length >= 10) score++;
                    if (/[A-Z]/.test(val)) score++;
                    if (/[0-9]/.test(val)) score++;
                    if (/[^A-Za-z0-9]/.test(val)) score++;
                    const pct = [0, 20, 40, 60, 80, 100][score];
                    const color = ['', '#ff4444', '#ff9900', '#ffd700', '#00c875', '#00e090'][score];
                    bar.style.width = pct + '%';
                    bar.style.background = color;
                }

                function validateForm() {
                    const fn = document.getElementById('firstName').value.trim();
                    const ln = document.getElementById('lastName').value.trim();
                    const em = document.getElementById('email').value.trim();
                    const pw = document.getElementById('password').value;
                    const cpw = document.getElementById('confirmPassword').value;
                    const ph = document.getElementById('phone').value.trim();

                    if (!fn || !ln || !em || !pw || !cpw || !ph) {
                        showError('Please fill in all required fields.'); return false;
                    }
                    if (pw.length < 6) {
                        showError('Password must be at least 6 characters.'); return false;
                    }
                    if (pw !== cpw) {
                        showError('Passwords do not match.'); return false;
                    }
                    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(em)) {
                        showError('Please enter a valid email address.'); return false;
                    }
                    if (!/^[0-9+\-\s()]{10,}$/.test(ph)) {
                        showError('Please enter a valid phone number (min. 10 digits).'); return false;
                    }
                    return true;
                }

                function showError(msg) {
                    // Remove existing alert
                    document.querySelectorAll('.alert-error').forEach(e => e.remove());
                    const div = document.createElement('div');
                    div.className = 'alert alert-error';
                    div.innerHTML = '&#9888; ' + msg;
                    document.querySelector('form').prepend(div);
                    div.scrollIntoView({ behavior: 'smooth', block: 'center' });
                }
            </script>

        </body>

        </html>