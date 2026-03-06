package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import model.DashboardStats;

public class DashboardDAO {
    private Connection conn;

    public DashboardDAO(Connection conn) {
        this.conn = conn;
    }

    public DashboardStats getOverviewStats() throws SQLException {
        DashboardStats stats = new DashboardStats();
        
        // Today's Check-ins
        String q1 = "SELECT COUNT(*) FROM bookings WHERE DATE(check_in) = CURDATE()";
        try (PreparedStatement ps = conn.prepareStatement(q1); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) stats.setCheckInToday(rs.getInt(1));
        }

        // Today's Check-outs
        String q2 = "SELECT COUNT(*) FROM bookings WHERE DATE(check_out) = CURDATE()";
        try (PreparedStatement ps = conn.prepareStatement(q2); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) stats.setCheckOutToday(rs.getInt(1));
        }

        // Available Rooms
        String q3 = "SELECT COUNT(*) FROM rooms WHERE status = 'Available'";
        try (PreparedStatement ps = conn.prepareStatement(q3); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) stats.setAvailableRooms(rs.getInt(1));
        }

        // Occupied/Reserved Rooms
        String q4 = "SELECT COUNT(*) FROM rooms WHERE status IN ('Occupied', 'Cleaning')";
        try (PreparedStatement ps = conn.prepareStatement(q4); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) stats.setReservedRooms(rs.getInt(1));
        }

        return stats;
    }
}
