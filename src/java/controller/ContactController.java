package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Date;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import service.ContactMessageService;
import model.ContactMessage;
import model.Customer;

@WebServlet(name = "ContactController", urlPatterns = { "/User/ContactController" })
public class ContactController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        try {
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String subject = request.getParameter("subject");
            String checkInStr = request.getParameter("checkIn");
            String message = request.getParameter("message");

            Date checkInDate = null;
            if (checkInStr != null && !checkInStr.trim().isEmpty()) {
                checkInDate = Date.valueOf(checkInStr);
            }

            Integer customerId = null;
            HttpSession session = request.getSession(false);
            if (session != null && session.getAttribute("loggedInCustomer") != null) {
                Customer customer = (Customer) session.getAttribute("loggedInCustomer");
                customerId = customer.getCustomerId();
            }

            ContactMessage contactMsg = new ContactMessage(firstName, lastName, email, phone, subject, checkInDate,
                    message, customerId);
            ContactMessageService service = new ContactMessageService();

            boolean success = service.saveMessage(contactMsg);

            if (success) {
                out.print("{\"success\": true, \"message\": \"Message saved successfully.\"}");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                out.print("{\"success\": false, \"message\": \"Database error.\"}");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\"success\": false, \"message\": \"Error processing request: " + e.getMessage() + "\"}");
        } finally {
            out.flush();
        }
    }

    @Override
    public String getServletInfo() {
        return "Handles contact form submissions";
    }
}
