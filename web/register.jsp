<%-- 
    Document   : register
    Created on : 22 Feb 2026, 11:10:18 am
    Author     : keeth
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
  <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Registration - Ocean</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .registration-container {
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            width: 100%;
            max-width: 600px;
        }
        
        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 10px;
            font-size: 28px;
        }
        
        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
            font-size: 16px;
        }
        
        .form-row {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .form-group {
            flex: 1;
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 5px;
            color: #555;
            font-weight: 500;
        }
        
        input, textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            transition: border-color 0.3s;
        }
        
        input:focus, textarea:focus {
            outline: none;
            border-color: #667eea;
        }
        
        textarea {
            resize: vertical;
            min-height: 100px;
        }
        
        .error-message {
            background: #fee;
            color: #c33;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 20px;
            text-align: center;
            border: 1px solid #fcc;
        }
        
        .success-message {
            background: #e8f5e9;
            color: #2e7d32;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 20px;
            text-align: center;
            border: 1px solid #a5d6a7;
        }
        
        .btn-group {
            display: flex;
            gap: 15px;
            margin-top: 20px;
        }
        
        .btn {
            flex: 1;
            padding: 12px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            text-align: center;
        }
        
        .btn-primary {
            background: #667eea;
            color: white;
        }
        
        .btn-primary:hover {
            background: #5a67d8;
        }
        
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        
        .btn-secondary:hover {
            background: #5a6268;
        }
        
        .required-field::after {
            content: " *";
            color: #e74c3c;
        }
        
        .note {
            text-align: center;
            margin-top: 20px;
            color: #666;
            font-size: 14px;
        }
        
        .note a {
            color: #667eea;
            text-decoration: none;
        }
        
        .note a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="registration-container">
        <h2>Customer Registration</h2>
        <div class="subtitle">Join with Ocean today!</div>
        
        <%-- Display error message if any --%>
        <% if (request.getAttribute("error") != null) { %>
            <div class="error-message">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>
        
        <%-- Display success message if any --%>
        <% if (session.getAttribute("successMessage") != null) { %>
            <div class="success-message">
                <%= session.getAttribute("successMessage") %>
            </div>
            <% session.removeAttribute("successMessage"); %>
        <% } %>
        
        <form action="CustomerController" method="POST" onsubmit="return validateForm()">
            <input type="hidden" name="action" value="register">
            
            <div class="form-row">
                <div class="form-group">
                    <label for="firstName" class="required-field">First Name</label>
                    <input type="text" id="firstName" name="firstName" 
                           value="<%= request.getAttribute("firstName") != null ? request.getAttribute("firstName") : "" %>"
                           placeholder="Enter first name" required>
                </div>
                
                <div class="form-group">
                    <label for="lastName" class="required-field">Last Name</label>
                    <input type="text" id="lastName" name="lastName" 
                           value="<%= request.getAttribute("lastName") != null ? request.getAttribute("lastName") : "" %>"
                           placeholder="Enter last name" required>
                </div>
            </div>
            
            <div class="form-group">
                <label for="email" class="required-field">Email Address</label>
                <input type="email" id="email" name="email" 
                       value="<%= request.getAttribute("email") != null ? request.getAttribute("email") : "" %>"
                       placeholder="Enter email address" required>
            </div>
            
            <div class="form-row">
                <div class="form-group">
                    <label for="password" class="required-field">Password</label>
                    <input type="password" id="password" name="password" 
                           placeholder="Enter password" required>
                </div>
                
                <div class="form-group">
                    <label for="confirmPassword" class="required-field">Confirm Password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" 
                           placeholder="Confirm password" required>
                </div>
            </div>
            
            <div class="form-group">
                <label for="phone" class="required-field">Phone Number</label>
                <input type="tel" id="phone" name="phone" 
                       value="<%= request.getAttribute("phone") != null ? request.getAttribute("phone") : "" %>"
                       placeholder="Enter phone number" required>
            </div>
            
            <div class="form-group">
                <label for="address">Address</label>
                <textarea id="address" name="address" placeholder="Enter full address"><%= request.getAttribute("address") != null ? request.getAttribute("address") : "" %></textarea>
            </div>
            
            <div class="btn-group">
                <button type="submit" class="btn btn-primary">Register</button>
                <a href="CustomerController?action=list" class="btn btn-secondary">View Customers</a>
            </div>
        </form>
        
        <div class="note">
            <p>Already have an account? <a href="login.jsp">Login here</a></p>
            <p style="margin-top: 10px; font-size: 12px; color: #999;">Fields marked with * are required</p>
        </div>
    </div>
    
    <script>
        function validateForm() {
            var firstName = document.getElementById('firstName').value.trim();
            var lastName = document.getElementById('lastName').value.trim();
            var email = document.getElementById('email').value.trim();
            var password = document.getElementById('password').value;
            var confirmPassword = document.getElementById('confirmPassword').value;
            var phone = document.getElementById('phone').value.trim();
            
            if (firstName === '' || lastName === '' || email === '' || password === '' || confirmPassword === '' || phone === '') {
                alert('Please fill in all required fields');
                return false;
            }
            
            if (password.length < 6) {
                alert('Password must be at least 6 characters long');
                return false;
            }
            
            if (password !== confirmPassword) {
                alert('Passwords do not match');
                return false;
            }
            
            // Email validation
            var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(email)) {
                alert('Please enter a valid email address');
                return false;
            }
            
            // Phone validation (basic)
            var phoneRegex = /^[0-9+\-\s()]{10,}$/;
            if (!phoneRegex.test(phone)) {
                alert('Please enter a valid phone number (minimum 10 digits)');
                return false;
            }
            
            return true;
        }
    </script>
</body>
</html>
