package util;

import jakarta.mail.*;
import jakarta.mail.internet.*;
import java.util.Properties;
import model.Booking;

public class EmailUtil {

    private static final String SMTP_HOST = "smtp.gmail.com";
    private static final String SMTP_PORT = "587";
    private static final String SENDER_EMAIL = "jeyaram1708@gmail.com";
    private static final String APP_PASSWORD = "bjxvbvkvynrolnej";

    public static void sendBookingConfirmation(Booking booking) {

        if (booking.getGuestEmail() == null || booking.getGuestEmail().isEmpty()) {
            System.out.println("Guest email not available. Email skipped.");
            return;
        }

        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", SMTP_HOST);
        props.put("mail.smtp.port", SMTP_PORT);

        Session session = Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(SENDER_EMAIL, APP_PASSWORD);
            }
        });

        try {

            Message message = new MimeMessage(session);

            // sender
            message.setFrom(new InternetAddress(SENDER_EMAIL, "Ocean View Resort"));

            // receiver
            message.setRecipients(Message.RecipientType.TO,
                    InternetAddress.parse(booking.getGuestEmail()));

            message.setSubject("Ocean View Resort - Booking Confirmation");

            String content =

            "<div style='font-family:Arial;background:#f4f4f4;padding:30px'>" +

            "<div style='max-width:650px;margin:auto;background:white;border-radius:10px;padding:25px'>" +

            "<h2 style='text-align:center;color:#d4a017'>Ocean View Resort</h2>" +

            "<h3 style='text-align:center;color:#28a745'>✔ Booking Confirmed</h3>" +

            "<p>Dear <b>"+booking.getGuestName()+"</b>,</p>" +

            "<p>Your reservation has been successfully confirmed.</p>" +

            "<div style='text-align:center;margin:20px'>" +
            "<span style='border:1px dashed #d4a017;padding:10px 25px;font-size:22px;font-weight:bold;color:#d4a017'>" +
            booking.getReservationNumber() +
            "</span>" +
            "</div>" +

            "<h3>Booking Summary</h3>" +

            "<table style='width:100%;border-collapse:collapse'>" +

            "<tr><td style='padding:8px;border-bottom:1px solid #ddd'><b>Room Number</b></td>" +
            "<td style='padding:8px;border-bottom:1px solid #ddd'>"+booking.getRoomNo()+"</td></tr>" +

            "<tr><td style='padding:8px;border-bottom:1px solid #ddd'><b>Check-In</b></td>" +
            "<td style='padding:8px;border-bottom:1px solid #ddd'>"+booking.getCheckIn()+"</td></tr>" +

            "<tr><td style='padding:8px;border-bottom:1px solid #ddd'><b>Check-Out</b></td>" +
            "<td style='padding:8px;border-bottom:1px solid #ddd'>"+booking.getCheckOut()+"</td></tr>" +

            "<tr><td style='padding:8px;border-bottom:1px solid #ddd'><b>Total Price</b></td>" +
            "<td style='padding:8px;border-bottom:1px solid #ddd;color:green'><b>$"+booking.getTotalPrice()+"</b></td></tr>" +

            "</table>" +

            "<br>" +

            "<h3>Guest Details</h3>" +

            "<table style='width:100%'>" +

            "<tr><td><b>Name</b></td><td>"+booking.getGuestName()+"</td></tr>" +
            "<tr><td><b>Email</b></td><td>"+booking.getGuestEmail()+"</td></tr>" +
            "<tr><td><b>Phone</b></td><td>"+booking.getGuestPhone()+"</td></tr>" +

            "</table>" +

            "<br>" +

            "<h3>Reservation QR Code</h3>" +

            "<p>Show this QR code at reception.</p>" +

            "<div style='text-align:center'>" +
            "<img src='https://api.qrserver.com/v1/create-qr-code/?size=150x150&data="
            + booking.getReservationNumber() + "'>" +
            "</div>" +

            "<br>" +

            "<p><b>Hotel Location:</b></p>" +
            "<a href='https://maps.google.com/?q=Galle,SriLanka'>View on Google Maps</a>" +

            "<br><br>" +

            "<div style='text-align:center'>" +
            "<a href='http://localhost:8080/OceanView/cancelBooking?ref="
            + booking.getReservationNumber() +
            "' style='background:#dc3545;color:white;padding:10px 20px;text-decoration:none;border-radius:5px'>Cancel Booking</a>" +
            "</div>" +

            "<hr>" +

            "<p style='text-align:center;font-size:12px;color:gray'>" +
            "Ocean View Resort • Galle • Sri Lanka <br>" +
            "Phone: +94 77 1234567 | Email: reservations@oceanview.com" +
            "</p>" +

            "</div></div>";

            message.setContent(content, "text/html");

            Transport.send(message);

            System.out.println("Email sent to: " + booking.getGuestEmail());

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}