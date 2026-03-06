CREATE DATABASE IF NOT EXISTS hotel;
USE hotel;

-- Rooms Table
CREATE TABLE IF NOT EXISTS rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    room_no VARCHAR(20) NOT NULL UNIQUE,
    type VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    status ENUM('Available', 'Occupied', 'Maintenance', 'Cleaning') DEFAULT 'Available',
    image_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Bookings Table
CREATE TABLE IF NOT EXISTS bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    reservation_number VARCHAR(20) NOT NULL UNIQUE,
    room_id INT NOT NULL,
    guest_name VARCHAR(100) NOT NULL,
    guest_email VARCHAR(100),
    guest_address TEXT,
    guest_phone VARCHAR(20),
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,
    status ENUM('Confirmed', 'CheckedIn', 'CheckedOut', 'Cancelled') DEFAULT 'Confirmed',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE
);

-- Insert some dummy data for Rooms
INSERT IGNORE INTO rooms (room_no, type, price, status, image_url) VALUES
('B25', 'Double Bed', 250.00, 'Available', 'https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=400'),
('B18', 'Luxury Queen', 350.00, 'Cleaning', 'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=400'),
('B19', 'Double Bed', 250.00, 'Occupied', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?w=400'),
('L04', 'Sea View', 450.00, 'Available', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=400');

-- Insert some dummy data for Bookings
INSERT IGNORE INTO bookings (room_id, guest_name, check_in, check_out, total_price, status) VALUES
(3, 'James Chen', CURDATE(), DATE_ADD(CURDATE(), INTERVAL 3 DAY), 750.00, 'CheckedIn');
