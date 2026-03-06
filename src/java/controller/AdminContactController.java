package controller;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import service.ContactMessageService;
import model.ContactMessage;

@WebServlet(name = "AdminContactController", urlPatterns = { "/AdminContactController" })
public class AdminContactController extends HttpServlet {

    private ContactMessageService messageService;
    private Gson gson;

    @Override
    public void init() throws ServletException {
        super.init();
        messageService = new ContactMessageService();
        gson = new GsonBuilder().setDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSSZ").create();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "list":
                    List<ContactMessage> messages = messageService.getAllMessages();
                    out.print(gson.toJson(messages));
                    break;
                case "delete":
                    String idStr = request.getParameter("id");
                    if (idStr != null && !idStr.isEmpty()) {
                        int id = Integer.parseInt(idStr);
                        boolean success = messageService.deleteMessage(id);
                        if (success) {
                            out.print("{\"success\": true, \"message\": \"Message deleted successfully.\"}");
                        } else {
                            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                            out.print("{\"success\": false, \"error\": \"Failed to delete message.\"}");
                        }
                    } else {
                        response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                        out.print("{\"success\": false, \"error\": \"Message ID is required.\"}");
                    }
                    break;
                default:
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    out.print("{\"error\": \"Invalid action.\"}");
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\"error\": \"Server error processing request.\"}");
        } finally {
            out.flush();
        }
    }

    @Override
    public String getServletInfo() {
        return "Admin Contact Message Controller";
    }
}
