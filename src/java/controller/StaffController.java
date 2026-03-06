/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import dao.StaffDAO;
import model.Staff;
import service.StaffService;
import util.DBConnection;
import java.sql.Timestamp;
import java.util.List;
import java.sql.Connection;
import com.google.gson.Gson;
import java.util.HashMap;
import java.util.Map;
import org.mindrot.jbcrypt.BCrypt;

/**
 *
 * @author keeth
 */
@WebServlet(name = "StaffController", urlPatterns = { "/StaffController" })
public class StaffController extends HttpServlet {

    private StaffService staffService;
    private Gson gson;

    @Override
    public void init() throws ServletException {
        try {
            Connection conn = DBConnection.getDatabaseConnection();
            StaffDAO staffDAO = new StaffDAO(conn);
            staffService = new StaffService(staffDAO);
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
        response.setContentType("application/json");

        if (action == null) {
            action = "list";
        }

        switch (action) {

            case "list":
                List<Staff> staffList = staffService.getAllStaff();
                response.getWriter().write(gson.toJson(staffList));
                response.setStatus(HttpServletResponse.SC_OK);
                break;

            case "get":
                try {
                    int id = Integer.parseInt(request.getParameter("id"));
                    Staff staff = staffService.getStaffById(id);
                    if (staff != null) {
                        response.getWriter().write(gson.toJson(staff));
                        response.setStatus(HttpServletResponse.SC_OK);
                    } else {
                        response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                        Map<String, String> error = new HashMap<>();
                        error.put("error", "Staff not found with id: " + id);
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
                    boolean deleted = staffService.deleteStaff(deleteId);

                    Map<String, String> result = new HashMap<>();
                    if (deleted) {
                        response.setStatus(HttpServletResponse.SC_OK);
                        result.put("message", "Staff deleted successfully");
                    } else {
                        response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                        result.put("error", "Failed to delete staff");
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
        response.setContentType("application/json");

        if (action == null) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            Map<String, String> error = new HashMap<>();
            error.put("error", "Action Required");
            response.getWriter().write(gson.toJson(error));
            return;
        }

        switch (action) {

            case "add":
                addStaff(request, response);
                break;

            case "update":
                updateStaff(request, response);
                break;

            default:
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                Map<String, String> error = new HashMap<>();
                error.put("error", "Invalid Action: " + action);
                response.getWriter().write(gson.toJson(error));
        }
    }

    // ===================== ADD STAFF =====================
    private void addStaff(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        Map<String, String> result = new HashMap<>();

        try {
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String fullName = request.getParameter("fullName");
            int roleId = Integer.parseInt(request.getParameter("roleId"));

            // Validate input
            if (username == null || username.trim().isEmpty() ||
                    password == null || password.trim().isEmpty() ||
                    fullName == null || fullName.trim().isEmpty()) {

                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                result.put("error", "All fields are required");
                response.getWriter().write(gson.toJson(result));
                return;
            }

            Staff staff = new Staff();
            staff.setEmail(username); // form passes username but we treat it as email

            // Hash the password before saving
            String hashedPassword = org.mindrot.jbcrypt.BCrypt.hashpw(password, org.mindrot.jbcrypt.BCrypt.gensalt());
            staff.setPassword(hashedPassword);

            staff.setName(fullName); // form passes fullName but we treat it as name
            staff.setRoleId(roleId);
            staff.setCreatedAt(new Timestamp(System.currentTimeMillis()));

            boolean success = staffService.addStaff(staff);

            if (success) {
                response.setStatus(HttpServletResponse.SC_CREATED);
                result.put("message", "Staff added successfully");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                result.put("error", "Failed to add staff");
            }
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            result.put("error", "Invalid roleId format");
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            result.put("error", "Server error: " + e.getMessage());
        }

        response.getWriter().write(gson.toJson(result));
    }

    // ===================== UPDATE STAFF =====================
    private void updateStaff(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        Map<String, String> result = new HashMap<>();

        try {
            int staffId = Integer.parseInt(request.getParameter("staffId"));
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String fullName = request.getParameter("fullName");
            int roleId = Integer.parseInt(request.getParameter("roleId"));

            // Validate input
            if (username == null || username.trim().isEmpty() ||
                    password == null || password.trim().isEmpty() ||
                    fullName == null || fullName.trim().isEmpty()) {

                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                result.put("error", "All fields are required");
                response.getWriter().write(gson.toJson(result));
                return;
            }

            Staff staff = new Staff();
            staff.setStaffId(staffId);
            staff.setEmail(username); // form passes username but we treat it as email

            // Hash the password before updating
            String hashedPassword = org.mindrot.jbcrypt.BCrypt.hashpw(password, org.mindrot.jbcrypt.BCrypt.gensalt());
            staff.setPassword(hashedPassword);

            staff.setName(fullName); // form passes fullName but we treat it as name
            staff.setRoleId(roleId);

            boolean success = staffService.updateStaff(staff);

            if (success) {
                response.setStatus(HttpServletResponse.SC_OK);
                result.put("message", "Staff updated successfully");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                result.put("error", "Failed to update staff");
            }
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            result.put("error", "Invalid number format for staffId or roleId");
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            result.put("error", "Server error: " + e.getMessage());
        }

        response.getWriter().write(gson.toJson(result));
    }
}
