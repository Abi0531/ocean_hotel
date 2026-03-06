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

import dao.StaffDAO;
import model.Staff;
import service.StaffService;
import dao.CustomerDAO;
import model.Customer;
import service.CustomerService;
import util.DBConnection;
import java.sql.Connection;
import org.mindrot.jbcrypt.BCrypt;

/**
 *
 * @author keeth
 */
@WebServlet(name = "LoginServlet", urlPatterns = { "/LoginServlet" })
public class LoginServlet extends HttpServlet {

    private StaffService staffService;
    private CustomerService customerService;

    @Override
    public void init() throws ServletException {
        try {
            Connection conn = DBConnection.getDatabaseConnection();
            StaffDAO staffDAO = new StaffDAO(conn);
            staffService = new StaffService(staffDAO);

            CustomerDAO customerDAO = new CustomerDAO(conn);
            customerService = new CustomerService(customerDAO);
        } catch (Exception e) {
            throw new ServletException("Database Connection Failed", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Show login page
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Validate input
        if (username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()) {
            request.setAttribute("error", "Username and password are required");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // Authenticate user
        Staff staff = staffService.authenticate(username, password);

        if (staff != null) {
            // Create session
            HttpSession session = request.getSession();
            session.setAttribute("loggedInStaff", staff);
            session.setAttribute("staff_id", staff.getStaffId());
            session.setAttribute("staff_name", staff.getName());
            session.setAttribute("role_id", staff.getRoleId());
            session.setAttribute("role_name", staff.getRoleId() == 1 ? "Admin" : "Staff");

            // Role-based redirection
            if (staff.getRoleId() == 1) { // Admin role (assuming roleId 1 = Admin)
                response.sendRedirect(request.getContextPath() + "/DashboardController");
            } else { // Staff role (roleId 2 or others)
                response.sendRedirect("staff/dashboard.jsp");
            }
        } else {
            // Try customer login using the username as email
            Customer customer = customerService.getCustomerByEmail(username);

            if (customer != null && BCrypt.checkpw(password, customer.getPassword())) {
                // Login successful
                HttpSession session = request.getSession();
                session.setAttribute("loggedInCustomer", customer);
                session.setAttribute("customerId", customer.getCustomerId());
                session.setAttribute("customerName", customer.getFirstName() + " " + customer.getLastName());

                response.sendRedirect("User/home.jsp?message=Login successful");
            } else {
                // Login failed for both staff and customer
                request.setAttribute("error", "Invalid username or password");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        }
    }
}