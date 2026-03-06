package model;

public class DashboardStats {
    private int checkInToday;
    private int checkOutToday;
    private int availableRooms;
    private int reservedRooms;

    public DashboardStats() {}

    public int getCheckInToday() { return checkInToday; }
    public void setCheckInToday(int checkInToday) { this.checkInToday = checkInToday; }

    public int getCheckOutToday() { return checkOutToday; }
    public void setCheckOutToday(int checkOutToday) { this.checkOutToday = checkOutToday; }

    public int getAvailableRooms() { return availableRooms; }
    public void setAvailableRooms(int availableRooms) { this.availableRooms = availableRooms; }

    public int getReservedRooms() { return reservedRooms; }
    public void setReservedRooms(int reservedRooms) { this.reservedRooms = reservedRooms; }
}
