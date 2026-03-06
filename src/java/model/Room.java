package model;

import java.sql.Timestamp;

public class Room {
    private int id;
    private String roomNo;
    private String type;
    private double price;
    private String status;
    private String imageUrl;
    private Timestamp createdAt;

    // Constructors
    public Room() {}

    public Room(int id, String roomNo, String type, double price, String status, String imageUrl, Timestamp createdAt) {
        this.id = id;
        this.roomNo = roomNo;
        this.type = type;
        this.price = price;
        this.status = status;
        this.imageUrl = imageUrl;
        this.createdAt = createdAt;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getRoomNo() { return roomNo; }
    public void setRoomNo(String roomNo) { this.roomNo = roomNo; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
}
