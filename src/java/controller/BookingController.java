package controller;

import com.google.gson.Gson;
import dao.BookingDAO;
import java.io.IOException;
import java.sql.Connection;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Booking;
import util.DBConnection;

@WebServlet(name = "BookingController", urlPatterns = { "/api/bookings" })
public class BookingController extends HttpServlet {

    private Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try (Connection conn = DBConnection.getDatabaseConnection()) {
            BookingDAO bookingDAO = new BookingDAO(conn);
            String action = request.getParameter("action");
            List<Booking> list;

            if ("listAll".equals(action)) {
                list = bookingDAO.getAllBookings();
            } else {
                list = bookingDAO.getRecentBookings();
            }

            response.getWriter().write(gson.toJson(list));
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"error\": \"" + e.getMessage() + "\"}");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        if ("add".equals(action)) {
            try (Connection conn = DBConnection.getDatabaseConnection()) {
                Booking b = new Booking();

                String roomIdStr = request.getParameter("roomId");
                String totalPriceStr = request.getParameter("totalPrice");
                String checkInStr = request.getParameter("checkIn");
                String checkOutStr = request.getParameter("checkOut");
                String guestName = request.getParameter("guestName");
                String guestEmail = request.getParameter("guestEmail");
                String guestAddress = request.getParameter("guestAddress");
                String guestPhone = request.getParameter("guestPhone");

                if (roomIdStr == null || totalPriceStr == null || checkInStr == null || checkOutStr == null
                        || guestName == null) {
                    throw new Exception("Missing required parameters");
                }

                // Generate unique reservation number (OVR-XXXXXX)
                String reservationNumber = "OVR-" + (int) (100000 + Math.random() * 900000);
                b.setReservationNumber(reservationNumber);
                b.setRoomId(Integer.parseInt(roomIdStr));
                b.setGuestName(guestName);
                b.setGuestEmail(guestEmail);
                b.setGuestAddress(guestAddress);
                b.setGuestPhone(guestPhone);
                b.setCheckIn(java.sql.Date.valueOf(checkInStr));
                b.setCheckOut(java.sql.Date.valueOf(checkOutStr));
                b.setTotalPrice(Double.parseDouble(totalPriceStr));
                b.setStatus("Confirmed");

                java.util.Map<String, Object> res = new java.util.HashMap<>();
                BookingDAO dao = new BookingDAO(conn);
                boolean success = dao.addBooking(b);

                if (success) {
                    res.put("reservationNumber", b.getReservationNumber());
                    System.out.println("Booking added successfully to DB. ID: " + b.getReservationNumber() + ", Email: "
                            + b.getGuestEmail());
                    // Send email notification in a separate thread to avoid blocking the response
                    new Thread(() -> {
                        System.out.println("Started async thread for email to " + b.getGuestEmail());
                        try (Connection emailConn = util.DBConnection.getDatabaseConnection()) {
                            // Fetch room number if it's not already set
                            if (b.getRoomNo() == null) {
                                dao.RoomDAO roomDAO = new dao.RoomDAO(emailConn);
                                model.Room room = roomDAO.getRoomById(b.getRoomId());
                                if (room != null) {
                                    b.setRoomNo(room.getRoomNo());
                                }
                            }
                            System.out.println("Room number resolved: " + b.getRoomNo()
                                    + ". Calling EmailUtil.sendBookingConfirmation...");
                            util.EmailUtil.sendBookingConfirmation(b);
                            System.out.println("EmailUtil call completed for " + b.getGuestEmail());
                        } catch (Exception e) {
                            System.err.println("Async email sending failed: " + e.getMessage());
                            e.printStackTrace();
                        }
                    }).start();
                }

                res.put("success", success);
                if (!success) {
                    res.put("error", "Database insertion failed");
                }
                response.getWriter().write(gson.toJson(res));
            } catch (Exception e) {
                e.printStackTrace(); // Log the error to server console
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                java.util.Map<String, Object> errRes = new java.util.HashMap<>();
                errRes.put("success", false);
                errRes.put("error", e.getMessage());
                response.getWriter().write(gson.toJson(errRes));
            }
        } else {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("{\"success\": false, \"error\": \"Invalid action\"}");
        }
    }
}
