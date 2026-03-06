package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import dao.DashboardDAO;
import util.DBConnection;

@WebServlet(name = "DashboardController", urlPatterns = { "/DashboardController" })
public class DashboardController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try (Connection conn = DBConnection.getDatabaseConnection()) {
            DashboardDAO dashboardDAO = new DashboardDAO(conn);

            // Fetch metrics
            int availableRooms = dashboardDAO.getAvailableRoomsCount();
            int todayBookings = dashboardDAO.getTodayBookingsCount();
            int totalCustomers = dashboardDAO.getTotalCustomerCount();
            int newMessages = dashboardDAO.getNewMessagesCount();
            List<Map<String, Object>> recentActivities = dashboardDAO.getRecentActivities();

            // Set attributes
            request.setAttribute("availableRooms", availableRooms);
            request.setAttribute("todayBookings", todayBookings);
            request.setAttribute("totalCustomers", totalCustomers);
            request.setAttribute("newMessages", newMessages);
            request.setAttribute("recentActivities", recentActivities);

            // Forward to JSP
            request.getRequestDispatcher("admin/dashboard.jsp").forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            throw new ServletException("Database access error", e);
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("An error occurred", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
