package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Booking;

public class BookingDAO {
    private Connection conn;

    public BookingDAO(Connection conn) {
        this.conn = conn;
    }

    public List<Booking> getRecentBookings() throws SQLException {
        List<Booking> list = new ArrayList<>();
        // JOIN with rooms table to get room_no
        String query = "SELECT b.*, r.room_no FROM bookings b " +
                "JOIN rooms r ON b.room_id = r.id " +
                "ORDER BY b.created_at DESC LIMIT 10";
        try (PreparedStatement ps = conn.prepareStatement(query);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Booking b = new Booking();
                b.setId(rs.getInt("id"));
                b.setReservationNumber(rs.getString("reservation_number"));
                b.setRoomId(rs.getInt("room_id"));
                b.setRoomNo(rs.getString("room_no")); // from JOIN
                b.setGuestName(rs.getString("guest_name"));
                b.setGuestEmail(rs.getString("guest_email"));
                b.setGuestAddress(rs.getString("guest_address"));
                b.setGuestPhone(rs.getString("guest_phone"));
                b.setCheckIn(rs.getDate("check_in"));
                b.setCheckOut(rs.getDate("check_out"));
                b.setTotalPrice(rs.getDouble("total_price"));
                b.setStatus(rs.getString("status"));
                b.setCreatedAt(rs.getTimestamp("created_at"));
                list.add(b);
            }
        }
        return list;
    }

    public List<Booking> getAllBookings() throws SQLException {
        List<Booking> list = new ArrayList<>();
        // JOIN with rooms table to get room_no
        String query = "SELECT b.*, r.room_no FROM bookings b " +
                "JOIN rooms r ON b.room_id = r.id " +
                "ORDER BY b.created_at DESC";
        try (PreparedStatement ps = conn.prepareStatement(query);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Booking b = new Booking();
                b.setId(rs.getInt("id"));
                b.setReservationNumber(rs.getString("reservation_number"));
                b.setRoomId(rs.getInt("room_id"));
                b.setRoomNo(rs.getString("room_no"));
                b.setGuestName(rs.getString("guest_name"));
                b.setGuestEmail(rs.getString("guest_email"));
                b.setGuestAddress(rs.getString("guest_address"));
                b.setGuestPhone(rs.getString("guest_phone"));
                b.setCheckIn(rs.getDate("check_in"));
                b.setCheckOut(rs.getDate("check_out"));
                b.setTotalPrice(rs.getDouble("total_price"));
                b.setStatus(rs.getString("status"));
                b.setCreatedAt(rs.getTimestamp("created_at"));
                list.add(b);
            }
        }
        return list;
    }

    public boolean addBooking(Booking booking) throws SQLException {
        String query = "INSERT INTO bookings (reservation_number, room_id, guest_name, guest_email, guest_address, guest_phone, check_in, check_out, total_price, status) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, booking.getReservationNumber());
            ps.setInt(2, booking.getRoomId());
            ps.setString(3, booking.getGuestName());
            ps.setString(4, booking.getGuestEmail());
            ps.setString(5, booking.getGuestAddress());
            ps.setString(6, booking.getGuestPhone());
            ps.setDate(7, booking.getCheckIn());
            ps.setDate(8, booking.getCheckOut());
            ps.setDouble(9, booking.getTotalPrice());
            ps.setString(10, booking.getStatus());
            return ps.executeUpdate() > 0;
        }
    }
}
