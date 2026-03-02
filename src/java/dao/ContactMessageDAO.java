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
}
