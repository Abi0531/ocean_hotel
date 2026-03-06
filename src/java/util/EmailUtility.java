package util;

import model.Reservation;
import model.Booking;
import model.Room;
import dao.RoomDAO;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeBodyPart;
import jakarta.mail.internet.MimeMessage;
import jakarta.mail.internet.MimeMultipart;
import jakarta.mail.util.ByteArrayDataSource;
import jakarta.activation.DataHandler;
import jakarta.activation.DataSource;

import java.io.ByteArrayOutputStream;
import java.sql.Connection;
import java.util.Base64;
import java.util.List;
import java.util.Properties;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.MultiFormatWriter;
import com.google.zxing.client.j2se.MatrixToImageWriter;
import com.google.zxing.common.BitMatrix;

public class EmailUtility {

    // Configure your SMTP credentials here
    private static final String SMTP_HOST = "smtp.gmail.com";
    private static final String SMTP_PORT = "587";
    // IMPORTANT: Replace with your real email and app password below
    private static final String SENDER_EMAIL = "keethaabinayasivalingam@gmail.com";
    private static final String SENDER_APP_PASSWORD = "fuppdsjsdxmqbtet";

    // IMPORTANT: Replace 'localhost:8080' with your actual server IP and port
    // (e.g., 192.168.1.50:8084) if you are testing on a different device or port.
    // RECOMMENDATION: Use localhost for local development to ensure session
    // consistency
    private static final String BASE_URL = "http://localhost:8081/Ocean";

    public static void sendBookingConfirmation(Reservation res) {
        sendEmail(res, "REQUEST");
    }

    public static void sendStatusEmail(Reservation res, String type) {
        sendEmail(res, type);
    }

    public static void sendInvoice(Reservation res) {
        new Thread(() -> {
            try {
                sendInvoiceInternal(res.getGuestEmail(), res.getBookingRef(), res.getGuestFirstName(),
                        res.getGuestLastName(), res.getGuestCountry(), res.getRoomTypeName(),
                        res.getNumNights(), res.getTotalRoomRate(), res.getAddOnsCost(),
                        res.getAddOns(), res.getTotalAmount(), res.getCheckInDate(), res.getCheckOutDate());
            } catch (Exception e) {
                System.err.println("EmailUtility: Error sending reservation invoice: " + e.getMessage());
            }
        }).start();
    }

    public static void sendInvoice(Booking booking) {
        new Thread(() -> {
            try {
                sendInvoiceInternal(booking.getGuestEmail(), booking.getBookingRef(), booking.getGuestFirstName(),
                        booking.getGuestLastName(), booking.getGuestCountry(), booking.getRoomTypeName(),
                        booking.getNumNights(), booking.getTotalRoomRate(), booking.getAddOnsCost(),
                        booking.getAddOns(), booking.getTotalAmount(), booking.getCheckInDate(),
                        booking.getCheckOutDate());
            } catch (Exception e) {
                System.err.println("EmailUtility: Error sending booking invoice: " + e.getMessage());
            }
        }).start();
    }

    private static void sendInvoiceInternal(String email, String ref, String fName, String lName,
            String country, String roomType, int nights, java.math.BigDecimal roomRate,
            java.math.BigDecimal addOnsCost, String addOns, java.math.BigDecimal total,
            java.sql.Date checkIn, java.sql.Date checkOut) throws Exception {

        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", SMTP_HOST);
        props.put("mail.smtp.port", SMTP_PORT);

        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(SENDER_EMAIL, SENDER_APP_PASSWORD);
            }
        });

        Message message = new MimeMessage(session);
        message.setFrom(new InternetAddress(SENDER_EMAIL, "Ocean View Resort"));
        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(email));
        message.setSubject("Your Invoice from Ocean View Resort - Ref: " + ref);

        String htmlContent = "<!DOCTYPE html><html><head>"
                + "<meta name='viewport' content='width=device-width, initial-scale=1.0'>"
                + "<style>@media only screen and (max-width: 600px) { .mobile-full { width: 100% !important; display: block !important; padding: 10px 0 !important; } .mobile-text-left { text-align: left !important; } }</style>"
                + "</head><body style='margin:0;padding:0;background-color:#f4f7f6;'>"
                + "<div style='font-family:Segoe UI,Tahoma,sans-serif;max-width:700px;margin:20px auto;border:1px solid #eee;border-radius:12px;padding:0;overflow:hidden;background-color:#ffffff;color:#333;box-shadow:0 4px 20px rgba(0,0,0,0.05);'>"
                + "<div style='background-color:#1a73e8;padding:30px 20px;text-align:center;color:#ffffff;'>"
                + "<h1 style='margin:0;font-size:28px;letter-spacing:1px;'>OCEAN VIEW RESORT</h1>"
                + "<p style='margin:10px 0 0;opacity:0.9;font-size:14px;'>Official Billing Invoice</p>"
                + "</div>"
                + "<div style='padding:30px 20px;'>"
                + "<table style='width:100%;margin-bottom:30px;' cellpadding='0' cellspacing='0' border='0'>"
                + "<tr>"
                + "<td style='vertical-align:top;' class='mobile-full'>"
                + "<h3 style='color:#1a73e8;margin:0 0 10px;font-size:16px;'>Customer Details</h3>"
                + "<p style='margin:2px 0;font-size:14px;'><b>" + fName + " " + lName + "</b></p>"
                + "<p style='margin:2px 0;font-size:14px;'>" + email + "</p>"
                + "<p style='margin:2px 0;font-size:14px;'>" + (country != null ? country : "N/A") + "</p>"
                + "</td>"
                + "<td style='vertical-align:top;text-align:right;' class='mobile-full mobile-text-left'>"
                + "<h3 style='color:#1a73e8;margin:0 0 10px;font-size:16px;'>Invoice Summary</h3>"
                + "<p style='margin:2px 0;font-size:14px;'><b>Ref:</b> " + ref + "</p>"
                + "<p style='margin:2px 0;font-size:14px;'><b>Date:</b> "
                + new java.util.Date().toString().substring(0, 10) + "</p>"
                + "<p style='margin:2px 0;font-size:14px;'><b>Stay:</b> " + checkIn + " to " + checkOut + "</p>"
                + "</td>"
                + "</tr>"
                + "</table>"
                + "<table style='width:100%;border-collapse:collapse;margin-bottom:30px;' cellpadding='0' cellspacing='0' border='0'>"
                + "<thead>"
                + "<tr>"
                + "<th style='text-align:left;padding:12px;background-color:#f8f9fa;border-bottom:2px solid #dee2e6;font-weight:600;font-size:14px;'>Description</th>"
                + "<th style='text-align:right;padding:12px;background-color:#f8f9fa;border-bottom:2px solid #dee2e6;font-weight:600;font-size:14px;'>Amount</th>"
                + "</tr>"
                + "</thead>"
                + "<tbody>"
                + "<tr>"
                + "<td style='padding:12px;border-bottom:1px solid #eee;font-size:14px;'>"
                + (roomType != null ? roomType : "Room")
                + " Stay (" + nights + " nights)</td>"
                + "<td style='padding:12px;border-bottom:1px solid #eee;text-align:right;font-weight:500;font-size:14px;'>LKR "
                + String.format("%,.2f", roomRate != null ? roomRate : total) + "</td>"
                + "</tr>";

        if (addOnsCost != null && addOnsCost.doubleValue() > 0) {
            htmlContent += "<tr>"
                    + "<td style='padding:12px;border-bottom:1px solid #eee;font-size:14px;'>Additional Services ("
                    + (addOns != null ? addOns : "Add-ons") + ")</td>"
                    + "<td style='padding:12px;border-bottom:1px solid #eee;text-align:right;font-weight:500;font-size:14px;'>LKR "
                    + String.format("%,.2f", addOnsCost) + "</td>"
                    + "</tr>";
        }

        htmlContent += "</tbody>"
                + "</table>"
                + "<div style='background-color:#f8f9fa;padding:20px;border-radius:8px;'>"
                + "<table style='width:100%;' cellpadding='0' cellspacing='0' border='0'>"
                + "<tr style='font-size:18px;color:#1a73e8;font-weight:700;'>"
                + "<td>Total Amount</td>"
                + "<td style='text-align:right;'>LKR " + String.format("%,.2f", total) + "</td>"
                + "</tr>"
                + "</table>"
                + "</div>"
                + "<div style='text-align:center;margin-top:40px;color:#999;font-size:12px;padding:0 20px 30px;'>"
                + "<p>This is an automated invoice from Ocean View Resort.</p>"
                + "<p style='margin-top:10px;color:#333;font-weight:600;'>Thank you for choosing us for your stay!</p>"
                + "</div>"
                + "</div>"
                + "</div>"
                + "</body></html>";

        message.setContent(htmlContent, "text/html; charset=utf-8");
        Transport.send(message);
        System.out.println("EmailUtility: Polished Invoice sent to " + email);
    }

    private static void sendEmail(Reservation res, String type) {
        // Run in a new thread to not block the response
        new Thread(() -> {
            try {
                System.out.println(
                        "EmailUtility: Starting to send email of type: " + type + " to " + res.getGuestEmail());

                Properties props = new Properties();
                props.put("mail.smtp.auth", "true");
                props.put("mail.smtp.starttls.enable", "true");
                props.put("mail.smtp.host", SMTP_HOST);
                props.put("mail.smtp.port", SMTP_PORT);

                Session session = Session.getInstance(props, new Authenticator() {
                    @Override
                    protected PasswordAuthentication getPasswordAuthentication() {
                        return new PasswordAuthentication(SENDER_EMAIL, SENDER_APP_PASSWORD);
                    }
                });

                Message message = new MimeMessage(session);
                message.setFrom(new InternetAddress(SENDER_EMAIL, "Ocean Hotel Reservations"));
                message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(res.getGuestEmail()));

                String subject = "";
                String htmlContent = "";

                if ("REQUEST".equals(type)) {
                    subject = "Reservation Request Received - Ocean Hotel - Ref: " + res.getBookingRef();
                    String confirmUrl = BASE_URL + "/ActionHandlerServlet?action=confirm&token=" + res.getEmailToken();
                    String cancelUrl = BASE_URL + "/ActionHandlerServlet?action=cancel&token=" + res.getEmailToken();

                    htmlContent = "<div style='font-family:Arial,sans-serif;max-width:650px;margin:auto;border:1px solid #eee;border-radius:10px;padding:25px'>"
                            + "<h2 style='color:#1a73e8;text-align:center'>Ocean Hotel Reservation</h2>"
                            + "<p>Dear <b>" + res.getGuestFirstName() + " " + res.getGuestLastName() + "</b>,</p>"
                            + "<p>Thank you for choosing <b>Ocean Hotel</b>. Please confirm your reservation request.</p>"
                            + "<table style='width:100%;border-collapse:collapse;margin-top:15px'>"
                            + "<tr><td style='padding:8px;border-bottom:1px solid #eee'><b>Booking Ref</b></td><td style='padding:8px;border-bottom:1px solid #eee'>"
                            + res.getBookingRef() + "</td></tr>"
                            + "<tr><td style='padding:8px;border-bottom:1px solid #eee'><b>Check In</b></td><td style='padding:8px;border-bottom:1px solid #eee'>"
                            + res.getCheckInDate() + "</td></tr>"
                            + "<tr><td style='padding:8px;border-bottom:1px solid #eee'><b>Check Out</b></td><td style='padding:8px;border-bottom:1px solid #eee'>"
                            + res.getCheckOutDate() + "</td></tr>"
                            + "<tr><td style='padding:8px;border-bottom:1px solid #eee'><b>Guests</b></td><td style='padding:8px;border-bottom:1px solid #eee'>"
                            + res.getNumGuests() + "</td></tr>"
                            + "<tr><td style='padding:8px;border-bottom:1px solid #eee'><b>Nights</b></td><td style='padding:8px;border-bottom:1px solid #eee'>"
                            + res.getNumNights() + "</td></tr>"
                            + "<tr><td style='padding:8px;border-bottom:1px solid #eee'><b>Total</b></td><td style='padding:8px;border-bottom:1px solid #eee'>$"
                            + res.getTotalAmount() + "</td></tr>"
                            + "</table>"
                            + "<div style='text-align:center;margin-top:30px'>"
                            + "<a href='" + confirmUrl
                            + "' style='background:#28a745;color:white;padding:12px 25px;text-decoration:none;border-radius:6px;margin-right:10px;display:inline-block'>Confirm</a>"
                            + "<a href='" + cancelUrl
                            + "' style='background:#dc3545;color:white;padding:12px 25px;text-decoration:none;border-radius:6px;display:inline-block'>Cancel</a>"
                            + "</div>"
                            + "<p style='font-size:12px;color:#777;margin-top:30px'>Ocean Hotel | Automated email</p>"
                            + "</div>";
                }

                message.setSubject(subject);
                message.setContent(htmlContent, "text/html; charset=utf-8");
                Transport.send(message);
                System.out.println("EmailUtility: Email sent successfully for " + res.getBookingRef());
            } catch (Exception e) {
                System.err.println("EmailUtility: Error sending email: " + e.getMessage());
                e.printStackTrace();
            }
        }).start();
    }

    public static void sendBookingFinalConfirmation(Booking booking) {
        new Thread(() -> {
            try (Connection conn = DBConnection.getDatabaseConnection()) {
                RoomDAO roomDAO = new RoomDAO(conn);
                List<Room> rooms = roomDAO.getRoomsByBookingId(booking.getBookingId());

                StringBuilder roomDetails = new StringBuilder();
                for (Room r : rooms) {
                    roomDetails.append("Room: ").append(r.getRoomNumber())
                            .append(" (Floor: ").append(r.getFloorNumber()).append(") - ")
                            .append(r.getTypeName()).append("\n");
                }

                String staffConfirmUrl = BASE_URL + "/ActionHandlerServlet?action=staffConfirm&id="
                        + booking.getBookingId();

                String qrData = staffConfirmUrl;

                Properties props = new Properties();
                props.put("mail.smtp.auth", "true");
                props.put("mail.smtp.starttls.enable", "true");
                props.put("mail.smtp.host", SMTP_HOST);
                props.put("mail.smtp.port", SMTP_PORT);

                Session session = Session.getInstance(props, new Authenticator() {
                    @Override
                    protected PasswordAuthentication getPasswordAuthentication() {
                        return new PasswordAuthentication(SENDER_EMAIL, SENDER_APP_PASSWORD);
                    }
                });

                Message message = new MimeMessage(session);
                message.setFrom(new InternetAddress(SENDER_EMAIL, "Ocean Hotel Reservations"));
                message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(booking.getGuestEmail()));
                message.setSubject("Booking Confirmed - Ocean Hotel - Ref: " + booking.getBookingRef());

                String htmlContent = "<div style='font-family:Segoe UI,Tahoma,sans-serif;max-width:650px;margin:auto;border:1px solid #ddd;border-radius:12px;padding:30px;background-size:cover;'>"
                        + "<div style='text-align:center;margin-bottom:20px;'>"
                        + "<h1 style='color:#1a73e8;margin:0;'>Ocean Hotel</h1>"
                        + "<p style='color:#666;margin:5px 0 0;'>Your booking is now confirmed!</p>"
                        + "</div>"
                        + "<div style='background:#f9f9f9;padding:20px;border-radius:8px;margin-bottom:25px;'>"
                        + "<h3 style='margin-top:0;color:#333;border-bottom:2px solid #1a73e8;padding-bottom:10px;'>Booking Details</h3>"
                        + "<p><b>Guest:</b> " + booking.getGuestFirstName() + " " + booking.getGuestLastName() + "</p>"
                        + "<p><b>Reference:</b> " + booking.getBookingRef() + "</p>"
                        + "<p><b>Dates:</b> " + booking.getCheckInDate() + " to " + booking.getCheckOutDate() + "</p>"
                        + "<p><b>Assigned Rooms:</b><br>" + roomDetails.toString().replace("\n", "<br>") + "</p>"
                        + "</div>"
                        + "<div style='text-align:center;margin:30px 0;'>"
                        + "<p style='color:#666;'>Scan the QR code at the reception desk for fast check-in:</p>"
                        + "<a href='" + staffConfirmUrl + "'>"
                        + "<img src='cid:qrcodeImage' style='border:5px solid #fff;box-shadow:0 0 10px rgba(0,0,0,0.1);' width='200' height='200'/>"
                        + "</a>"
                        + "<p style='font-size:12px;color:#999;margin-top:10px;'>(Or click the QR code to confirm check-in)</p>"
                        + "</div>"
                        + "<div style='text-align:center;padding:20px;background:#fff8f0;border-radius:8px;border-left:4px solid #f39c12;'>"
                        + "<p style='margin:0;font-size:14px;color:#856404;'><b>Staff Only:</b> Please click the button below only after verifying guest ID at check-in.</p>"
                        + "<a href='" + staffConfirmUrl
                        + "' style='display:inline-block;margin-top:15px;background:#f39c12;color:white;padding:12px 25px;text-decoration:none;border-radius:6px;font-weight:bold;'>Confirm Check-in</a>"
                        + "</div>"
                        + "<p style='font-size:12px;color:#999;text-align:center;margin-top:30px;'>Ocean Hotel | 123 Beachfront Blvd | Automated System</p>"
                        + "</div>";

                // Create Multipart
                MimeMultipart multipart = new MimeMultipart("related");

                // HTML Body Part
                MimeBodyPart htmlPart = new MimeBodyPart();
                htmlPart.setContent(htmlContent, "text/html; charset=utf-8");
                multipart.addBodyPart(htmlPart);

                // Image Body Part
                byte[] qrBytes = generateQRCodeBytes(qrData);
                MimeBodyPart imagePart = new MimeBodyPart();
                DataSource ds = new ByteArrayDataSource(qrBytes, "image/png");
                imagePart.setDataHandler(new DataHandler(ds));
                imagePart.setHeader("Content-ID", "<qrcodeImage>");
                imagePart.setDisposition(MimeBodyPart.INLINE);
                multipart.addBodyPart(imagePart);

                message.setContent(multipart);
                Transport.send(message);
                System.out.println("EmailUtility: Final confirmation sent for " + booking.getBookingRef());

            } catch (Exception e) {
                System.err.println("EmailUtility: Final confirmation error: " + e.getMessage());
                e.printStackTrace();
            }
        }).start();
    }

    private static byte[] generateQRCodeBytes(String data) throws Exception {
        BitMatrix bitMatrix = new MultiFormatWriter().encode(data, BarcodeFormat.QR_CODE, 300, 300);
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        MatrixToImageWriter.writeToStream(bitMatrix, "PNG", baos);
        return baos.toByteArray();
    }
}
