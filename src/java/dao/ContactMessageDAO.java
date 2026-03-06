package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import model.ContactMessage;
import util.DBConnection;

public class ContactMessageDAO {

    public boolean saveMessage(ContactMessage msg) {
        String query = "INSERT INTO contact_message (first_name, last_name, email, phone, subject, check_in_date, message_body, customer_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getDatabaseConnection();
                PreparedStatement pst = con.prepareStatement(query)) {

            pst.setString(1, msg.getFirstName());
            pst.setString(2, msg.getLastName());
            pst.setString(3, msg.getEmail());
            pst.setString(4, msg.getPhone());
            pst.setString(5, msg.getSubject());
            pst.setDate(6, msg.getCheckInDate());
            pst.setString(7, msg.getMessageBody());

            if (msg.getCustomerId() != null) {
                pst.setInt(8, msg.getCustomerId());
            } else {
                pst.setNull(8, java.sql.Types.INTEGER);
            }

            int rowsAffected = pst.executeUpdate();
            return rowsAffected > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public java.util.List<ContactMessage> getAllMessages() {
        java.util.List<ContactMessage> messages = new java.util.ArrayList<>();
        String query = "SELECT * FROM contact_message ORDER BY created_at DESC";
        try (Connection con = DBConnection.getDatabaseConnection();
                PreparedStatement pst = con.prepareStatement(query);
                java.sql.ResultSet rs = pst.executeQuery()) {

            while (rs.next()) {
                ContactMessage msg = new ContactMessage();
                msg.setId(rs.getInt("id"));
                msg.setFirstName(rs.getString("first_name"));
                msg.setLastName(rs.getString("last_name"));
                msg.setEmail(rs.getString("email"));
                msg.setPhone(rs.getString("phone"));
                msg.setSubject(rs.getString("subject"));
                msg.setCheckInDate(rs.getDate("check_in_date"));
                msg.setMessageBody(rs.getString("message_body"));
                msg.setCustomerId(rs.getInt("customer_id"));
                msg.setCreatedAt(rs.getTimestamp("created_at"));
                messages.add(msg);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return messages;
    }

    public boolean deleteMessage(int id) {
        String query = "DELETE FROM contact_message WHERE id = ?";
        try (Connection con = DBConnection.getDatabaseConnection();
                PreparedStatement pst = con.prepareStatement(query)) {
            pst.setInt(1, id);
            int rowsAffected = pst.executeUpdate();
            return rowsAffected > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
