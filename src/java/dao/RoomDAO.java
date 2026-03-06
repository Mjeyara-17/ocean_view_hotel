package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Room;

public class RoomDAO {
    private Connection conn;

    public RoomDAO(Connection conn) {
        this.conn = conn;
    }

    public List<Room> getAllRooms() throws SQLException {
        List<Room> list = new ArrayList<>();
        String query = "SELECT * FROM rooms ORDER BY id DESC";
        try (PreparedStatement ps = conn.prepareStatement(query);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Room r = new Room();
                r.setId(rs.getInt("id"));
                r.setRoomNo(rs.getString("room_no"));
                r.setType(rs.getString("type"));
                r.setPrice(rs.getDouble("price"));
                r.setStatus(rs.getString("status"));
                r.setImageUrl(rs.getString("image_url"));
                r.setCreatedAt(rs.getTimestamp("created_at"));
                list.add(r);
            }
        }
        return list;
    }

    public boolean addRoom(Room room) throws SQLException {
        String query = "INSERT INTO rooms (room_no, type, price, status, image_url) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, room.getRoomNo());
            ps.setString(2, room.getType());
            ps.setDouble(3, room.getPrice());
            ps.setString(4, room.getStatus());
            ps.setString(5, room.getImageUrl());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean updateRoom(Room room) throws SQLException {
        String query = "UPDATE rooms SET room_no=?, type=?, price=?, status=?, image_url=? WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, room.getRoomNo());
            ps.setString(2, room.getType());
            ps.setDouble(3, room.getPrice());
            ps.setString(4, room.getStatus());
            ps.setString(5, room.getImageUrl());
            ps.setInt(6, room.getId());
            return ps.executeUpdate() > 0;
        }
    }

    public Room getRoomById(int id) throws SQLException {
        String query = "SELECT * FROM rooms WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Room r = new Room();
                    r.setId(rs.getInt("id"));
                    r.setRoomNo(rs.getString("room_no"));
                    r.setType(rs.getString("type"));
                    r.setPrice(rs.getDouble("price"));
                    r.setStatus(rs.getString("status"));
                    r.setImageUrl(rs.getString("image_url"));
                    r.setCreatedAt(rs.getTimestamp("created_at"));
                    return r;
                }
            }
        }
        return null;
    }

    public boolean deleteRoom(int id) throws SQLException {
        String query = "DELETE FROM rooms WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }
}
