/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.CustomerDAO;
import model.Customer;
import service.CustomerService;
import util.DBConnection;
import java.sql.Connection;
import java.sql.Timestamp;
import java.util.List;
import com.google.gson.Gson;
import java.util.HashMap;
import java.util.Map;
import org.mindrot.jbcrypt.BCrypt; // Add this dependency for password hashing

@WebServlet(name = "CustomerController", urlPatterns = {"/CustomerController"})
public class CustomerController extends HttpServlet {

    private CustomerService customerService;
    private Gson gson;

    @Override
    public void init() throws ServletException {
        try {
            Connection conn = DBConnection.getDatabaseConnection();
            CustomerDAO customerDAO = new CustomerDAO(conn);
            customerService = new CustomerService(customerDAO);
            gson = new Gson();
        } catch (Exception e) {
            throw new ServletException("Database Connection Failed", e);
        }
    }

    // ===================== GET METHOD =====================
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        
        // Check if it's an API request or page request
        String acceptHeader = request.getHeader("Accept");
        boolean isApiRequest = acceptHeader != null && acceptHeader.contains("application/json");

        if (action == null) {
            action = "list";
        }

        // Handle page navigation
        if (!isApiRequest) {
            switch (action) {
                case "register":
                    request.getRequestDispatcher("register.jsp").forward(request, response);
                    return;
                case "list":
                    List<Customer> customers = customerService.getAllCustomers();
                    request.setAttribute("customers", customers);
                    request.getRequestDispatcher("customer/list.jsp").forward(request, response);
                    return;
                case "edit":
                    try {
                        int id = Integer.parseInt(request.getParameter("id"));
                        Customer customer = customerService.getCustomerById(id);
                        if (customer != null) {
                            // Don't send password to the view for security
                            customer.setPassword(null);
                            request.setAttribute("customer", customer);
                            request.getRequestDispatcher("customer/edit.jsp").forward(request, response);
                        } else {
                            response.sendRedirect("CustomerController?action=list&error=Customer not found");
                        }
                    } catch (NumberFormatException e) {
                        response.sendRedirect("CustomerController?action=list&error=Invalid ID");
                    }
                    return;
                case "view":
                    try {
                        int id = Integer.parseInt(request.getParameter("id"));
                        Customer customer = customerService.getCustomerById(id);
                        if (customer != null) {
                            // Don't send password to the view for security
                            customer.setPassword(null);
                            request.setAttribute("customer", customer);
                            request.getRequestDispatcher("customer/view.jsp").forward(request, response);
                        } else {
                            response.sendRedirect("CustomerController?action=list&error=Customer not found");
                        }
                    } catch (NumberFormatException e) {
                        response.sendRedirect("CustomerController?action=list&error=Invalid ID");
                    }
                    return;
                case "login":
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                    return;
                case "logout":
                    HttpSession session = request.getSession(false);
                    if (session != null) {
                        session.invalidate();
                    }
                    response.sendRedirect("login.jsp?message=Logged out successfully");
                    return;
                default:
                    response.sendRedirect("CustomerController?action=list");
                    return;
            }
        }

        // API requests (JSON responses)
        response.setContentType("application/json");

        switch (action) {
            case "list":
                List<Customer> customerList = customerService.getAllCustomers();
                // Remove passwords from API response for security
                for (Customer customer : customerList) {
                    customer.setPassword(null);
                }
                response.getWriter().write(gson.toJson(customerList));
                response.setStatus(HttpServletResponse.SC_OK);
                break;

            case "get":
                try {
                    int id = Integer.parseInt(request.getParameter("id"));
                    Customer customer = customerService.getCustomerById(id);
                    if (customer != null) {
                        // Remove password from API response for security
                        customer.setPassword(null);
                        response.getWriter().write(gson.toJson(customer));
                        response.setStatus(HttpServletResponse.SC_OK);
                    } else {
                        response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                        Map<String, String> error = new HashMap<>();
                        error.put("error", "Customer not found with id: " + id);
                        response.getWriter().write(gson.toJson(error));
                    }
                } catch (NumberFormatException e) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    Map<String, String> error = new HashMap<>();
                    error.put("error", "Invalid ID format");
                    response.getWriter().write(gson.toJson(error));
                }
                break;

            case "delete":
                try {
                    int deleteId = Integer.parseInt(request.getParameter("id"));
                    boolean deleted = customerService.deleteCustomer(deleteId);
                    
                    Map<String, String> result = new HashMap<>();
                    if (deleted) {
                        response.setStatus(HttpServletResponse.SC_OK);
                        result.put("message", "Customer deleted successfully");
                    } else {
                        response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                        result.put("error", "Failed to delete customer");
                    }
                    response.getWriter().write(gson.toJson(result));
                } catch (NumberFormatException e) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    Map<String, String> error = new HashMap<>();
                    error.put("error", "Invalid ID format");
                    response.getWriter().write(gson.toJson(error));
                }
                break;

            default:
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                Map<String, String> error = new HashMap<>();
                error.put("error", "Invalid Action: " + action);
                response.getWriter().write(gson.toJson(error));
        }
    }

    // ===================== POST METHOD =====================
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        
        // Check if it's an API request or form submission
        String acceptHeader = request.getHeader("Accept");
        boolean isApiRequest = acceptHeader != null && acceptHeader.contains("application/json");

        if (action == null) {
            if (isApiRequest) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                Map<String, String> error = new HashMap<>();
                error.put("error", "Action Required");
                response.getWriter().write(gson.toJson(error));
            } else {
                response.sendRedirect("register.jsp?error=Action Required");
            }
            return;
        }

        switch (action) {
            case "add":
            case "register":
                addCustomer(request, response, isApiRequest);
                break;

            case "update":
                updateCustomer(request, response, isApiRequest);
                break;
                
            case "login":
                loginCustomer(request, response, isApiRequest);
                break;
                
            case "changePassword":
                changePassword(request, response, isApiRequest);
                break;

            default:
                if (isApiRequest) {
                    response.setContentType("application/json");
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    Map<String, String> error = new HashMap<>();
                    error.put("error", "Invalid Action: " + action);
                    response.getWriter().write(gson.toJson(error));
                } else {
                    response.sendRedirect("register.jsp?error=Invalid Action");
                }
        }
    }

    // ===================== ADD CUSTOMER =====================
    private void addCustomer(HttpServletRequest request, HttpServletResponse response, boolean isApiRequest)
            throws IOException, ServletException {

        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        // Validate input
        if (firstName == null || firstName.trim().isEmpty() ||
            lastName == null || lastName.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            phone == null || phone.trim().isEmpty()) {

            String errorMsg = "First name, last name, email, password and phone are required";
            if (isApiRequest) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                Map<String, String> error = new HashMap<>();
                error.put("error", errorMsg);
                response.getWriter().write(gson.toJson(error));
            } else {
                request.setAttribute("error", errorMsg);
                request.setAttribute("firstName", firstName);
                request.setAttribute("lastName", lastName);
                request.setAttribute("email", email);
                request.setAttribute("phone", phone);
                request.setAttribute("address", address);
                request.getRequestDispatcher("register.jsp").forward(request, response);
            }
            return;
        }

        // Password validation
        if (password.length() < 6) {
            String errorMsg = "Password must be at least 6 characters long";
            if (isApiRequest) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                Map<String, String> error = new HashMap<>();
                error.put("error", errorMsg);
                response.getWriter().write(gson.toJson(error));
            } else {
                request.setAttribute("error", errorMsg);
                request.setAttribute("firstName", firstName);
                request.setAttribute("lastName", lastName);
                request.setAttribute("email", email);
                request.setAttribute("phone", phone);
                request.setAttribute("address", address);
                request.getRequestDispatcher("register.jsp").forward(request, response);
            }
            return;
        }

        // Confirm password validation
        if (confirmPassword != null && !password.equals(confirmPassword)) {
            String errorMsg = "Passwords do not match";
            if (isApiRequest) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                Map<String, String> error = new HashMap<>();
                error.put("error", errorMsg);
                response.getWriter().write(gson.toJson(error));
            } else {
                request.setAttribute("error", errorMsg);
                request.setAttribute("firstName", firstName);
                request.setAttribute("lastName", lastName);
                request.setAttribute("email", email);
                request.setAttribute("phone", phone);
                request.setAttribute("address", address);
                request.getRequestDispatcher("register.jsp").forward(request, response);
            }
            return;
        }

        // Email validation
        if (!email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
            String errorMsg = "Invalid email format";
            if (isApiRequest) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                Map<String, String> error = new HashMap<>();
                error.put("error", errorMsg);
                response.getWriter().write(gson.toJson(error));
            } else {
                request.setAttribute("error", errorMsg);
                request.setAttribute("firstName", firstName);
                request.setAttribute("lastName", lastName);
                request.setAttribute("email", email);
                request.setAttribute("phone", phone);
                request.setAttribute("address", address);
                request.getRequestDispatcher("register.jsp").forward(request, response);
            }
            return;
        }

        Customer customer = new Customer();
        customer.setFirstName(firstName);
        customer.setLastName(lastName);
        customer.setEmail(email);
        // Hash the password before storing
        String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
        customer.setPassword(hashedPassword);
        customer.setPhone(phone);
        customer.setAddress(address);
        customer.setCreatedAt(new Timestamp(System.currentTimeMillis()));

        boolean success = customerService.addCustomer(customer);

        if (success) {
            if (isApiRequest) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_CREATED);
                Map<String, String> result = new HashMap<>();
                result.put("message", "Customer registered successfully");
                result.put("email", email);
                response.getWriter().write(gson.toJson(result));
            } else {
                // Store success message in session for display after redirect
                HttpSession session = request.getSession();
                session.setAttribute("successMessage", "Customer registered successfully! Please login.");
                response.sendRedirect("login.jsp");
            }
        } else {
            String errorMsg = "Registration failed. Email might already exist.";
            if (isApiRequest) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                Map<String, String> error = new HashMap<>();
                error.put("error", errorMsg);
                response.getWriter().write(gson.toJson(error));
            } else {
                request.setAttribute("error", errorMsg);
                request.setAttribute("firstName", firstName);
                request.setAttribute("lastName", lastName);
                request.setAttribute("email", email);
                request.setAttribute("phone", phone);
                request.setAttribute("address", address);
                request.getRequestDispatcher("register.jsp").forward(request, response);
            }
        }
    }

    // ===================== LOGIN CUSTOMER =====================
    private void loginCustomer(HttpServletRequest request, HttpServletResponse response, boolean isApiRequest)
            throws IOException, ServletException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Validate input
        if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            String errorMsg = "Email and password are required";
            if (isApiRequest) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                Map<String, String> error = new HashMap<>();
                error.put("error", errorMsg);
                response.getWriter().write(gson.toJson(error));
            } else {
                request.setAttribute("error", errorMsg);
                request.setAttribute("email", email);
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
            return;
        }

        // Get customer by email
        Customer customer = customerService.getCustomerByEmail(email);

        if (customer != null && BCrypt.checkpw(password, customer.getPassword())) {
            // Login successful
            HttpSession session = request.getSession();
            session.setAttribute("loggedInCustomer", customer);
            session.setAttribute("customerId", customer.getCustomerId());
            session.setAttribute("customerName", customer.getFirstName() + " " + customer.getLastName());
            
            if (isApiRequest) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_OK);
                Map<String, Object> result = new HashMap<>();
                result.put("message", "Login successful");
                result.put("customerId", customer.getCustomerId());
                result.put("customerName", customer.getFirstName() + " " + customer.getLastName());
                result.put("email", customer.getEmail());
                // Don't send password in response
                customer.setPassword(null);
                result.put("customer", customer);
                response.getWriter().write(gson.toJson(result));
            } else {
                // Redirect to customer dashboard or home page
                response.sendRedirect("index.jsp?message=Login successful");
            }
        } else {
            // Login failed
            String errorMsg = "Invalid email or password";
            if (isApiRequest) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                Map<String, String> error = new HashMap<>();
                error.put("error", errorMsg);
                response.getWriter().write(gson.toJson(error));
            } else {
                request.setAttribute("error", errorMsg);
                request.setAttribute("email", email);
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        }
    }

    // ===================== CHANGE PASSWORD =====================
    private void changePassword(HttpServletRequest request, HttpServletResponse response, boolean isApiRequest)
            throws IOException, ServletException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("customerId") == null) {
            String errorMsg = "Please login first";
            if (isApiRequest) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                Map<String, String> error = new HashMap<>();
                error.put("error", errorMsg);
                response.getWriter().write(gson.toJson(error));
            } else {
                response.sendRedirect("login.jsp?error=Please login first");
            }
            return;
        }

        int customerId = (int) session.getAttribute("customerId");
        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        // Validate input
        if (currentPassword == null || currentPassword.trim().isEmpty() ||
            newPassword == null || newPassword.trim().isEmpty() ||
            confirmPassword == null || confirmPassword.trim().isEmpty()) {

            String errorMsg = "All password fields are required";
            if (isApiRequest) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                Map<String, String> error = new HashMap<>();
                error.put("error", errorMsg);
                response.getWriter().write(gson.toJson(error));
            } else {
                request.setAttribute("error", errorMsg);
                request.getRequestDispatcher("changePassword.jsp").forward(request, response);
            }
            return;
        }

        // New password validation
        if (newPassword.length() < 6) {
            String errorMsg = "New password must be at least 6 characters long";
            if (isApiRequest) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                Map<String, String> error = new HashMap<>();
                error.put("error", errorMsg);
                response.getWriter().write(gson.toJson(error));
            } else {
                request.setAttribute("error", errorMsg);
                request.getRequestDispatcher("changePassword.jsp").forward(request, response);
            }
            return;
        }

        // Confirm password validation
        if (!newPassword.equals(confirmPassword)) {
            String errorMsg = "New passwords do not match";
            if (isApiRequest) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                Map<String, String> error = new HashMap<>();
                error.put("error", errorMsg);
                response.getWriter().write(gson.toJson(error));
            } else {
                request.setAttribute("error", errorMsg);
                request.getRequestDispatcher("changePassword.jsp").forward(request, response);
            }
            return;
        }

        // Get customer and verify current password
        Customer customer = customerService.getCustomerById(customerId);
        
        if (customer != null && BCrypt.checkpw(currentPassword, customer.getPassword())) {
            // Hash new password and update
            String hashedNewPassword = BCrypt.hashpw(newPassword, BCrypt.gensalt());
            boolean success = customerService.changePassword(customerId, hashedNewPassword);
            
            if (success) {
                if (isApiRequest) {
                    response.setContentType("application/json");
                    response.setStatus(HttpServletResponse.SC_OK);
                    Map<String, String> result = new HashMap<>();
                    result.put("message", "Password changed successfully");
                    response.getWriter().write(gson.toJson(result));
                } else {
                    request.setAttribute("success", "Password changed successfully");
                    request.getRequestDispatcher("changePassword.jsp").forward(request, response);
                }
            } else {
                String errorMsg = "Failed to change password";
                if (isApiRequest) {
                    response.setContentType("application/json");
                    response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                    Map<String, String> error = new HashMap<>();
                    error.put("error", errorMsg);
                    response.getWriter().write(gson.toJson(error));
                } else {
                    request.setAttribute("error", errorMsg);
                    request.getRequestDispatcher("changePassword.jsp").forward(request, response);
                }
            }
        } else {
            String errorMsg = "Current password is incorrect";
            if (isApiRequest) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                Map<String, String> error = new HashMap<>();
                error.put("error", errorMsg);
                response.getWriter().write(gson.toJson(error));
            } else {
                request.setAttribute("error", errorMsg);
                request.getRequestDispatcher("changePassword.jsp").forward(request, response);
            }
        }
    }

    // ===================== UPDATE CUSTOMER =====================
    private void updateCustomer(HttpServletRequest request, HttpServletResponse response, boolean isApiRequest)
            throws IOException, ServletException {

        try {
            int customerId = Integer.parseInt(request.getParameter("customerId"));
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            
            // Password is optional for update - only if provided
            String password = request.getParameter("password");

            // Validate input
            if (firstName == null || firstName.trim().isEmpty() ||
                lastName == null || lastName.trim().isEmpty() ||
                email == null || email.trim().isEmpty() ||
                phone == null || phone.trim().isEmpty()) {

                if (isApiRequest) {
                    response.setContentType("application/json");
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    Map<String, String> error = new HashMap<>();
                    error.put("error", "First name, last name, email and phone are required");
                    response.getWriter().write(gson.toJson(error));
                } else {
                    request.setAttribute("error", "First name, last name, email and phone are required");
                    Customer tempCustomer = new Customer();
                    tempCustomer.setCustomerId(customerId);
                    tempCustomer.setFirstName(firstName);
                    tempCustomer.setLastName(lastName);
                    tempCustomer.setEmail(email);
                    tempCustomer.setPhone(phone);
                    tempCustomer.setAddress(address);
                    request.setAttribute("customer", tempCustomer);
                    request.getRequestDispatcher("customer/edit.jsp").forward(request, response);
                }
                return;
            }

            // Email validation
            if (!email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
                if (isApiRequest) {
                    response.setContentType("application/json");
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    Map<String, String> error = new HashMap<>();
                    error.put("error", "Invalid email format");
                    response.getWriter().write(gson.toJson(error));
                } else {
                    request.setAttribute("error", "Invalid email format");
                    Customer tempCustomer = new Customer();
                    tempCustomer.setCustomerId(customerId);
                    tempCustomer.setFirstName(firstName);
                    tempCustomer.setLastName(lastName);
                    tempCustomer.setEmail(email);
                    tempCustomer.setPhone(phone);
                    tempCustomer.setAddress(address);
                    request.setAttribute("customer", tempCustomer);
                    request.getRequestDispatcher("customer/edit.jsp").forward(request, response);
                }
                return;
            }

            // Password validation if provided
            if (password != null && !password.trim().isEmpty()) {
                if (password.length() < 6) {
                    String errorMsg = "Password must be at least 6 characters long";
                    if (isApiRequest) {
                        response.setContentType("application/json");
                        response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                        Map<String, String> error = new HashMap<>();
                        error.put("error", errorMsg);
                        response.getWriter().write(gson.toJson(error));
                    } else {
                        request.setAttribute("error", errorMsg);
                        Customer tempCustomer = new Customer();
                        tempCustomer.setCustomerId(customerId);
                        tempCustomer.setFirstName(firstName);
                        tempCustomer.setLastName(lastName);
                        tempCustomer.setEmail(email);
                        tempCustomer.setPhone(phone);
                        tempCustomer.setAddress(address);
                        request.setAttribute("customer", tempCustomer);
                        request.getRequestDispatcher("customer/edit.jsp").forward(request, response);
                    }
                    return;
                }
            }

            Customer customer = new Customer();
            customer.setCustomerId(customerId);
            customer.setFirstName(firstName);
            customer.setLastName(lastName);
            customer.setEmail(email);
            customer.setPhone(phone);
            customer.setAddress(address);
            
            // Hash and set password if provided
            if (password != null && !password.trim().isEmpty()) {
                String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
                customer.setPassword(hashedPassword);
            }

            boolean success = customerService.updateCustomer(customer);

            if (success) {
                if (isApiRequest) {
                    response.setContentType("application/json");
                    response.setStatus(HttpServletResponse.SC_OK);
                    Map<String, String> result = new HashMap<>();
                    result.put("message", "Customer updated successfully");
                    response.getWriter().write(gson.toJson(result));
                } else {
                    response.sendRedirect("CustomerController?action=list&success=Customer updated successfully");
                }
            } else {
                if (isApiRequest) {
                    response.setContentType("application/json");
                    response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                    Map<String, String> error = new HashMap<>();
                    error.put("error", "Failed to update customer");
                    response.getWriter().write(gson.toJson(error));
                } else {
                    request.setAttribute("error", "Failed to update customer");
                    request.setAttribute("customer", customer);
                    request.getRequestDispatcher("customer/edit.jsp").forward(request, response);
                }
            }
        } catch (NumberFormatException e) {
            if (isApiRequest) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                Map<String, String> error = new HashMap<>();
                error.put("error", "Invalid customer ID");
                response.getWriter().write(gson.toJson(error));
            } else {
                response.sendRedirect("CustomerController?action=list&error=Invalid customer ID");
            }
        }
    }
}