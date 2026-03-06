<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Ceylon Cove | Admin Dashboard</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

        <style>
            :root {
                --sidebar-width: 250px;
                --primary-blue: #0d6efd;
                /* Extra soft glass settings to match image_c70fbf */
                --glass-white: rgba(255, 255, 255, 0.4);
                --glass-border: rgba(255, 255, 255, 0.3);
            }

            body,
            html {
                margin: 0;
                padding: 0;
                height: 100%;
                font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            }

            /* FULL PAGE BACKGROUND (Matches Landing Page) */
            .bg-fixed {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                z-index: -1;
                /* Use your same background image here */
                background: url('images/bg.jpg') no-repeat center center;
                background-size: cover;
                /* This creates the look in image_c70fbf */
                filter: blur(15px) brightness(0.85);
                transform: scale(1.05);
                /* Avoids white edges from blur */
            }

            /* SIDEBAR GLASS */
            .sidebar {
                width: var(--sidebar-width);
                height: 100vh;
                position: fixed;
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(25px);
                -webkit-backdrop-filter: blur(25px);
                border-right: 1px solid rgba(255, 255, 255, 0.1);
                padding: 30px 0;
                z-index: 1000;
            }

            .sidebar h2 {
                color: #0d6efd;
                font-weight: 800;
                padding-left: 25px;
                margin-bottom: 40px;
                letter-spacing: 1px;
            }

            .nav-link {
                color: #fff;
                padding: 12px 25px;
                margin: 4px 15px;
                border-radius: 15px;
                display: flex;
                align-items: center;
                gap: 12px;
                font-weight: 500;
                transition: 0.3s;
            }

            .nav-link:hover {
                background: rgba(255, 255, 255, 0.15);
            }

            .nav-link.active {
                background: rgba(13, 110, 253, 0.2);
                color: #fff;
                backdrop-filter: blur(10px);
                border: 1px solid rgba(255, 255, 255, 0.2);
            }

            /* MAIN CONTENT */
            .main-content {
                margin-left: var(--sidebar-width);
                padding: 30px 40px;
            }

            .overview-title {
                color: white;
                font-weight: 800;
                text-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
            }

            /* THE "MILKY" GLASS CARDS */
            .glass-card {
                background: var(--glass-white);
                backdrop-filter: blur(20px);
                -webkit-backdrop-filter: blur(20px);
                border: 1px solid var(--glass-border);
                border-radius: 25px;
                padding: 20px;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            }

            /* STATS */
            .stat-label {
                font-size: 0.8rem;
                color: #444;
                font-weight: 600;
            }

            .stat-value {
                font-size: 2.2rem;
                font-weight: 800;
                color: #111;
                margin: 2px 0;
            }

            .trend {
                font-size: 0.8rem;
                font-weight: 700;
            }

            .up {
                color: #198754;
            }

            .down {
                color: #dc3545;
            }

            /* ROOM IMAGES (Matching the 4 across the middle) */
            .room-img {
                width: 100%;
                height: 140px;
                object-fit: cover;
                border-radius: 20px;
                border: 3px solid rgba(255, 255, 255, 0.5);
                margin-bottom: 10px;
            }

            .room-text {
                color: white;
                font-weight: 700;
                font-size: 0.85rem;
                text-align: center;
            }

            /* TABLE */
            .table {
                --bs-table-bg: transparent;
                margin-bottom: 0;
            }

            .table thead th {
                border-bottom: 1px solid rgba(0, 0, 0, 0.05);
                color: #555;
                font-size: 0.8rem;
                white-space: nowrap;
            }

            .col-image {
                width: 70px;
            }

            .col-roomno {
                width: 100px;
            }

            .status-pill {
                padding: 5px 12px;
                border-radius: 12px;
                font-size: 0.75rem;
                font-weight: 700;
            }

            .pill-available {
                background: rgba(25, 135, 84, 0.15);
                color: #198754;
            }

            .pill-dirty {
                background: rgba(220, 53, 69, 0.15);
                color: #dc3545;
            }

            /* INPUTS */
            .search-bar {
                background: rgba(255, 255, 255, 0.6) !important;
                border: none !important;
                border-radius: 15px;
                padding: 10px 20px;
                width: 300px;
            }

            .btn-add {
                background: #0d6efd;
                border: none;
                border-radius: 12px;
                padding: 8px 18px;
                font-weight: 600;
                color: white;
            }

            .user-profile {
                background: rgba(255, 255, 255, 0.2);
                padding: 5px 15px;
                border-radius: 50px;
                border: 1px solid rgba(255, 255, 255, 0.3);
            }

            /* CUSTOM SCROLLBAR */
            ::-webkit-scrollbar {
                width: 8px;
                height: 8px;
            }

            ::-webkit-scrollbar-track {
                background: rgba(0, 0, 0, 0.05);
                border-radius: 10px;
            }

            ::-webkit-scrollbar-thumb {
                background: rgba(255, 255, 255, 0.2);
                border-radius: 10px;
                border: 2px solid transparent;
                background-clip: content-box;
            }

            ::-webkit-scrollbar-thumb:hover {
                background: rgba(255, 255, 255, 0.4);
                background-clip: content-box;
            }

            /* SETTINGS SPECIFIC */
            .settings-nav {
                display: flex;
                gap: 10px;
                margin-bottom: 25px;
                background: rgba(255, 255, 255, 0.1);
                padding: 5px;
                border-radius: 15px;
                width: fit-content;
            }

            .settings-tab-btn {
                background: transparent;
                border: none;
                color: white;
                padding: 8px 20px;
                border-radius: 10px;
                font-weight: 600;
                font-size: 0.9rem;
                transition: 0.3s;
            }

            .settings-tab-btn.active {
                background: rgba(255, 255, 255, 0.2);
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            }

            .form-label-glass {
                color: rgba(255, 255, 255, 0.8);
                font-size: 0.85rem;
                font-weight: 600;
                margin-bottom: 8px;
            }

            .form-control-glass {
                background: rgba(255, 255, 255, 0.1) !important;
                border: 1px solid rgba(255, 255, 255, 0.1) !important;
                border-radius: 12px !important;
                color: white !important;
                padding: 12px 15px !important;
                transition: 0.3s !important;
            }

            .form-control-glass:focus {
                background: rgba(255, 255, 255, 0.15) !important;
                border-color: rgba(255, 255, 255, 0.3) !important;
                box-shadow: none !important;
            }

            .form-control-glass::placeholder {
                color: rgba(255, 255, 255, 0.4);
            }

            /* Toggle Switch */
            .form-check-input-glass {
                width: 3em !important;
                height: 1.5em !important;
                background-color: rgba(255, 255, 255, 0.1) !important;
                border: 1px solid rgba(255, 255, 255, 0.2) !important;
                cursor: pointer;
            }

            .form-check-input-glass:checked {
                background-color: #0d6efd !important;
                border-color: #0d6efd !important;
            }

            /* RESTAURANT & PARKING SPECIFIC */
            .order-status {
                padding: 4px 10px;
                border-radius: 8px;
                font-size: 0.7rem;
                font-weight: 700;
                text-transform: uppercase;
            }

            .status-pending {
                background: rgba(255, 193, 7, 0.2);
                color: #ffc107;
            }

            .status-preparing {
                background: rgba(13, 110, 253, 0.2);
                color: #0d6efd;
            }

            .status-delivered {
                background: rgba(25, 135, 84, 0.2);
                color: #198754;
            }

            .parking-grid {
                display: grid;
                grid-template-columns: repeat(auto-fill, minmax(80px, 1fr));
                gap: 15px;
                margin-top: 20px;
            }

            .parking-slot {
                aspect-ratio: 1;
                background: rgba(255, 255, 255, 0.05);
                border: 1px solid rgba(255, 255, 255, 0.1);
                border-radius: 12px;
                display: flex;
                flex-direction: column;
                align-items: center;
                justify-content: center;
                cursor: pointer;
                transition: 0.3s;
                position: relative;
            }

            .parking-slot:hover {
                background: rgba(255, 255, 255, 0.1);
                transform: translateY(-3px);
            }

            .parking-slot.occupied {
                background: rgba(220, 53, 69, 0.1);
                border-color: rgba(220, 53, 69, 0.3);
            }

            .parking-slot.occupied i {
                color: #dc3545;
            }

            .parking-slot.available i {
                color: #198754;
            }

            .parking-slot i {
                font-size: 1.5rem;
                margin-bottom: 5px;
            }

            .slot-no {
                font-size: 0.75rem;
                font-weight: 700;
                color: white;
            }
        </style>
    </head>

    <body>

        <div class="bg-fixed"></div>

        <div class="sidebar">
            <nav class="nav flex-column" id="sidebar-nav">
                <a class="nav-link active" href="#" onclick="switchView('dashboard', this)"><i
                        class="bi bi-house-door"></i> Home</a>
                <a class="nav-link" href="#" onclick="switchView('guests', this)"><i class="bi bi-people"></i>
                    Guests</a>
                <a class="nav-link" href="#" onclick="switchView('reservations', this)"><i
                        class="bi bi-calendar-check"></i> Reservations</a>
                <a class="nav-link" href="#" onclick="switchView('rooms', this)"><i class="bi bi-door-open"></i>
                    Rooms</a>
                <a class="nav-link" href="#" onclick="switchView('restaurant', this)"><i class="bi bi-egg-fried"></i>
                    Restaurant</a>
                <a class="nav-link" href="#" onclick="switchView('parking', this)"><i class="bi bi-p-circle"></i>
                    Parking</a>
                <a class="nav-link mt-auto" href="#" onclick="switchView('settings', this)"><i class="bi bi-gear"></i>
                    Settings</a>
            </nav>
        </div>

        <div class="main-content">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="overview-title">Overview</h2>
                <div class="d-flex gap-3 align-items-center">
                    <input type="text" class="form-control search-bar" placeholder="Search...">
                    <div class="user-profile d-flex align-items-center gap-2">
                        <div class="text-end d-none d-md-block">
                            <div class="fw-bold text-white small">Jeyaram</div>
                            <div class="text-white-50" style="font-size: 10px;">Senior Staff</div>
                        </div>
                        <img src="https://i.pravatar.cc/40" class="rounded-circle border border-2 border-white">
                    </div>
                </div>
            </div>

            <div id="view-dashboard" class="admin-view active">
                <div class="row g-4">
                    <div class="col-lg-8">
                        <div class="row g-3 mb-4">
                            <div class="col-md-3">
                                <div class="glass-card text-center">
                                    <div class="stat-label">Today's Check-in</div>
                                    <div class="stat-value" id="stat-checkin">0</div>
                                    <div class="trend up"><i class="bi bi-person-check"></i> Guests</div>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="glass-card text-center">
                                    <div class="stat-label">Today's Check-out</div>
                                    <div class="stat-value" id="stat-checkout">0</div>
                                    <div class="trend down"><i class="bi bi-person-dash"></i> Guests</div>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="glass-card text-center">
                                    <div class="stat-label">Available</div>
                                    <div class="stat-value" id="stat-available">0</div>
                                    <div class="trend up"><i class="bi bi-door-open"></i> Rooms</div>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="glass-card text-center">
                                    <div class="stat-label">Reserved</div>
                                    <div class="stat-value" id="stat-reserved">0</div>
                                    <div class="trend up"><i class="bi bi-bookmark-check"></i> Rooms</div>
                                </div>
                            </div>
                        </div>

                        <div class="row g-3 mb-4">
                            <div class="col-md-3">
                                <img src="https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=400"
                                    class="room-img">
                                <div class="room-text">#B25 - Double Bed</div>
                            </div>
                            <div class="col-md-3">
                                <img src="https://images.unsplash.com/photo-1590490360182-c33d57733427?w=400"
                                    class="room-img">
                                <div class="room-text">#B18 - Luxury Queen</div>
                            </div>
                            <div class="col-md-3">
                                <img src="https://images.unsplash.com/photo-1566665797739-1674de7a421a?w=400"
                                    class="room-img">
                                <div class="room-text">#B19 - Double Bed</div>
                            </div>
                            <div class="col-md-3">
                                <img src="https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=400"
                                    class="room-img">
                                <div class="room-text">#L04 - Sea View</div>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4">
                        <div class="glass-card mb-4" id="recent-bookings-list">
                            <h6 class="fw-bold mb-3">Recent Bookings</h6>
                            <!-- Dynamic Content Inserted Here -->
                        </div>

                        <div class="glass-card">
                            <h6 class="fw-bold mb-4">Quick Check-in</h6>
                            <div class="mb-3">
                                <label class="small fw-bold text-muted mb-1">Room No.</label>
                                <select id="qc-roomId" class="form-select border-0 bg-white bg-opacity-50">
                                    <option value="">Select Room...</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="small fw-bold text-muted mb-1">Guest Name</label>
                                <input type="text" id="qc-guestName"
                                    class="form-control border-0 bg-white bg-opacity-50" placeholder="Enter name">
                            </div>
                            <div class="mb-3">
                                <label class="small fw-bold text-muted mb-1">Guest Email</label>
                                <input type="email" id="qc-guestEmail"
                                    class="form-control border-0 bg-white bg-opacity-50"
                                    placeholder="guest@example.com">
                            </div>
                            <div class="row g-2 mb-3">
                                <div class="col-6">
                                    <label class="small fw-bold text-muted mb-1">Check-in</label>
                                    <input type="date" id="qc-checkIn"
                                        class="form-control border-0 bg-white bg-opacity-50 small">
                                </div>
                                <div class="col-6">
                                    <label class="small fw-bold text-muted mb-1">Check-out</label>
                                    <input type="date" id="qc-checkOut"
                                        class="form-control border-0 bg-white bg-opacity-50 small">
                                </div>
                            </div>
                            <div class="d-flex justify-content-between align-items-center mt-4">
                                <span class="small fw-bold">Room Price</span>
                                <span class="h4 fw-bold text-primary m-0" id="qc-priceDisplay">$0.00</span>
                            </div>
                            <button class="btn btn-primary w-100 mt-4 py-2 fw-bold shadow"
                                onclick="submitQuickCheckIn()">Confirm Booking</button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Reservations View -->
            <div id="view-reservations" class="admin-view d-none">
                <div class="glass-card">
                    <h5 class="fw-bold mb-4">All Reservations</h5>
                    <div class="table-responsive">
                        <table class="table align-middle">
                            <thead>
                                <tr>
                                    <th>Booking ID</th>
                                    <th>Guest Name</th>
                                    <th>Room No</th>
                                    <th>Check In</th>
                                    <th>Check Out</th>
                                    <th>Total</th>
                                </tr>
                            </thead>
                            <tbody id="all-reservations-body">
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Guests View -->
            <div id="view-guests" class="admin-view d-none">
                <div class="glass-card">
                    <h5 class="fw-bold mb-4">Guest History</h5>
                    <div class="table-responsive">
                        <table class="table align-middle">
                            <thead>
                                <tr>
                                    <th>Guest Name</th>
                                    <th>Recent Room</th>
                                    <th>Last Visit</th>
                                </tr>
                            </thead>
                            <tbody id="guests-body">
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Rooms View -->
            <div id="view-rooms" class="admin-view d-none">
                <div class="glass-card">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h5 class="fw-bold m-0">Manage Hotel Rooms</h5>
                        <button class="btn-add" data-bs-toggle="modal" data-bs-target="#addRoomModal">
                            <i class="bi bi-plus-lg"></i> Add Room
                        </button>
                    </div>
                    <div class="table-responsive">
                        <table class="table align-middle">
                            <thead>
                                <tr>
                                    <th class="col-image">Image</th>
                                    <th class="col-roomno">Room No</th>
                                    <th>Type</th>
                                    <th>Price/Night</th>
                                    <th>Status</th>
                                    <th class="text-end">Action</th>
                                </tr>
                            </thead>
                            <tbody id="rooms-table-body">
                                <!-- Dynamic Content Inserted Here -->
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            <div id="view-restaurant" class="admin-view d-none">
                <div class="row g-4">
                    <div class="col-lg-8">
                        <div class="glass-card">
                            <h5 class="fw-bold mb-4">Active Orders</h5>
                            <div class="table-responsive">
                                <table class="table align-middle">
                                    <thead>
                                        <tr>
                                            <th>Order ID</th>
                                            <th>Room</th>
                                            <th>Items</th>
                                            <th>Status</th>
                                            <th class="text-end">Update</th>
                                        </tr>
                                    </thead>
                                    <tbody id="restaurant-orders-body">
                                        <tr>
                                            <td>#ORD-102</td>
                                            <td class="fw-bold">#B18</td>
                                            <td>Egg Fried Rice, Fresh Juice</td>
                                            <td><span class="order-status status-pending">Pending</span></td>
                                            <td class="text-end">
                                                <button class="btn btn-sm btn-light border-0"
                                                    onclick="updateOrderStatus('102', 'preparing')"><i
                                                        class="bi bi-clock"></i></button>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>#ORD-101</td>
                                            <td class="fw-bold">#B19</td>
                                            <td>Club Sandwich, Coffee</td>
                                            <td><span class="order-status status-preparing">Preparing</span></td>
                                            <td class="text-end">
                                                <button class="btn btn-sm btn-light border-0"
                                                    onclick="updateOrderStatus('101', 'delivered')"><i
                                                        class="bi bi-check-lg"></i></button>
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-4">
                        <div class="glass-card mb-4">
                            <h6 class="fw-bold mb-3">Order Statistics</h6>
                            <div class="d-flex justify-content-between mb-2">
                                <span class="small text-white-50">Total Today</span>
                                <span class="fw-bold text-white">24</span>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span class="small text-white-50">Average Time</span>
                                <span class="fw-bold text-white">18 mins</span>
                            </div>
                        </div>
                        <div class="glass-card">
                            <h6 class="fw-bold mb-3">Kitchen Status</h6>
                            <div class="alert alert-info py-2 small bg-opacity-10 border-0 text-white mb-0">
                                <i class="bi bi-info-circle me-2"></i> Kitchen is currently operating at 60% capacity.
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div id="view-parking" class="admin-view d-none">
                <div class="row g-4">
                    <div class="col-lg-7">
                        <div class="glass-card">
                            <h5 class="fw-bold mb-2">Parking Lot Layout</h5>
                            <p class="text-white-50 small mb-4">Click occupancy slot to toggle status.</p>

                            <div class="parking-grid" id="parking-grid">
                                <!-- Slots generated here -->
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-5">
                        <div class="glass-card">
                            <h5 class="fw-bold mb-4">Recent Vehicle Entry</h5>
                            <div class="table-responsive">
                                <table class="table align-middle" style="font-size: 0.85rem;">
                                    <thead>
                                        <tr>
                                            <th>Vehicle</th>
                                            <th>Slot</th>
                                            <th>In-Time</th>
                                        </tr>
                                    </thead>
                                    <tbody id="parking-log-body">
                                        <tr>
                                            <td class="fw-bold">WP-CAT-8892</td>
                                            <td>P-05</td>
                                            <td>10:45 AM</td>
                                        </tr>
                                        <tr>
                                            <td class="fw-bold">WP-PX-1223</td>
                                            <td>P-12</td>
                                            <td>11:20 AM</td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div id="view-settings" class="admin-view d-none">
                <div class="glass-card">
                    <h5 class="fw-bold mb-4">Admin Settings</h5>

                    <div class="settings-nav">
                        <button class="settings-tab-btn active"
                            onclick="switchSettingsTab('general', this)">General</button>
                        <button class="settings-tab-btn" onclick="switchSettingsTab('account', this)">Account</button>
                        <button class="settings-tab-btn"
                            onclick="switchSettingsTab('notifications', this)">Notifications</button>
                    </div>

                    <!-- General Settings -->
                    <div id="settings-general" class="settings-section">
                        <div class="row g-4">
                            <div class="col-md-6">
                                <label class="form-label-glass">Hotel Name</label>
                                <input type="text" class="form-control form-control-glass"
                                    value="Ceylon Cove Resort & Spa">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label-glass">Currency</label>
                                <select class="form-select form-control-glass">
                                    <option value="USD" selected>USD - US Dollar</option>
                                    <option value="LKR">LKR - Sri Lankan Rupee</option>
                                    <option value="EUR">EUR - Euro</option>
                                </select>
                            </div>
                            <div class="col-md-12">
                                <label class="form-label-glass">Address</label>
                                <textarea class="form-control form-control-glass"
                                    rows="2">123 Beach Road, Unawatuna, Sri Lanka</textarea>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label-glass">Contact Email</label>
                                <input type="email" class="form-control form-control-glass" value="info@ceyloncove.com">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label-glass">Contact Phone</label>
                                <input type="text" class="form-control form-control-glass" value="+94 77 123 4567">
                            </div>
                        </div>
                    </div>

                    <!-- Account Settings -->
                    <div id="settings-account" class="settings-section d-none">
                        <div class="row g-4">
                            <div class="col-md-12 mb-2">
                                <div class="d-flex align-items-center gap-4 p-3 rounded-4"
                                    style="background: rgba(255,255,255,0.05);">
                                    <img src="https://i.pravatar.cc/80"
                                        class="rounded-circle border border-3 border-white shadow">
                                    <div>
                                        <h6 class="fw-bold text-white mb-1">Jeyaram</h6>
                                        <p class="text-white-50 small mb-2">Senior Staff Member</p>
                                        <button class="btn btn-sm btn-light py-1 px-3 fw-bold shadow-sm"
                                            style="font-size: 11px;">Change Avatar</button>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-12">
                                <h6 class="text-white-50 small fw-bold mb-3 mt-2">Security</h6>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label-glass">Current Password</label>
                                <input type="password" class="form-control form-control-glass" placeholder="••••••••">
                            </div>
                            <div class="col-md-4">
                                <label class="form-label-glass">New Password</label>
                                <input type="password" class="form-control form-control-glass"
                                    placeholder="Min 8 characters">
                            </div>
                            <div class="col-md-4">
                                <label class="form-label-glass">Confirm Password</label>
                                <input type="password" class="form-control form-control-glass"
                                    placeholder="Re-type password">
                            </div>
                        </div>
                    </div>

                    <!-- Notifications Settings -->
                    <div id="settings-notifications" class="settings-section d-none">
                        <div class="list-group list-group-flush">
                            <div class="list-group-item bg-transparent border-0 px-0 mb-3">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="text-white mb-1">Booking Confirmation Email</h6>
                                        <p class="text-white-50 small mb-0">Automatically send emails to guests upon
                                            booking.</p>
                                    </div>
                                    <div class="form-check form-switch">
                                        <input class="form-check-input form-check-input-glass" type="checkbox" checked>
                                    </div>
                                </div>
                            </div>
                            <div class="list-group-item bg-transparent border-0 px-0 mb-3">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="text-white mb-1">Low Inventory Alerts</h6>
                                        <p class="text-white-50 small mb-0">Notify staff when available rooms drop below
                                            10%.</p>
                                    </div>
                                    <div class="form-check form-switch">
                                        <input class="form-check-input form-check-input-glass" type="checkbox">
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="mt-5 pt-3 border-top border-white border-opacity-10 d-flex justify-content-end">
                        <button class="btn btn-primary px-5 py-2 fw-bold shadow" onclick="saveAdminSettings()">Save All
                            Changes</button>
                    </div>
                </div>
            </div>

        </div>

        <!-- Add Room Modal -->
        <div class="modal fade" id="addRoomModal" tabindex="-1">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content glass-card border-0">
                    <div class="modal-header border-0">
                        <h5 class="modal-title fw-bold text-dark">Add New Room</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <form id="addRoomForm" onsubmit="submitRoom(event)">
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-dark">Room Number</label>
                                <input type="text" id="add-roomNo" class="form-control bg-white bg-opacity-75 border-0"
                                    required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-dark">Room Type</label>
                                <select id="add-type" class="form-select bg-white bg-opacity-75 border-0" required>
                                    <option value="" disabled selected>Select Room Type</option>
                                    <option value="Single Bed">Single Bed</option>
                                    <option value="Double Bed">Double Bed</option>
                                    <option value="Deluxe Room">Deluxe Room</option>
                                    <option value="Luxury Queen">Luxury Queen</option>
                                    <option value="Sea View Suite">Sea View Suite</option>
                                    <option value="Presidential Suite">Presidential Suite</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-dark">Price Per Night</label>
                                <input type="number" id="add-price" step="0.01"
                                    class="form-control bg-white bg-opacity-75 border-0" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-dark">Status</label>
                                <select id="add-status" class="form-select bg-white bg-opacity-75 border-0" required>
                                    <option value="Available" selected>Available</option>
                                    <option value="Cleaning">Cleaning</option>
                                    <option value="Occupied">Occupied</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-dark">Room Image</label>
                                <input type="file" id="add-roomImage" name="roomImage"
                                    class="form-control bg-white bg-opacity-75 border-0" accept="image/*" required>
                            </div>
                        </div>
                        <div class="modal-footer border-0">
                            <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                            <button type="submit" class="btn btn-primary fw-bold">Save Room</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <!-- Edit Room Modal -->
        <div class="modal fade" id="editRoomModal" tabindex="-1">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content glass-card border-0">
                    <div class="modal-header border-0">
                        <h5 class="modal-title fw-bold text-dark">Edit Room Details</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <form id="editRoomForm" onsubmit="submitEditRoom(event)">
                        <input type="hidden" id="edit-id">
                        <input type="hidden" id="edit-currentImageUrl">
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-dark">Room Number</label>
                                <input type="text" id="edit-roomNo" class="form-control bg-white bg-opacity-75 border-0"
                                    required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-dark">Room Type</label>
                                <select id="edit-type" class="form-select bg-white bg-opacity-75 border-0" required>
                                    <option value="Single Bed">Single Bed</option>
                                    <option value="Double Bed">Double Bed</option>
                                    <option value="Deluxe Room">Deluxe Room</option>
                                    <option value="Luxury Queen">Luxury Queen</option>
                                    <option value="Sea View Suite">Sea View Suite</option>
                                    <option value="Presidential Suite">Presidential Suite</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-dark">Price Per Night</label>
                                <input type="number" id="edit-price" step="0.01"
                                    class="form-control bg-white bg-opacity-75 border-0" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-dark">Status</label>
                                <select id="edit-status" class="form-select bg-white bg-opacity-75 border-0" required>
                                    <option value="Available">Available</option>
                                    <option value="Cleaning">Cleaning</option>
                                    <option value="Occupied">Occupied</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-dark">Update Image (Optional)</label>
                                <input type="file" id="edit-roomImage"
                                    class="form-control bg-white bg-opacity-75 border-0" accept="image/*">
                                <div id="edit-imagePreview" class="mt-2 text-center"></div>
                            </div>
                        </div>
                        <div class="modal-footer border-0">
                            <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                            <button type="submit" class="btn btn-primary fw-bold">Update Room</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            document.addEventListener("DOMContentLoaded", () => {
                fetchStats();
                fetchRooms();
                fetchBookings();
                generateParkingGrid();
            });

            function switchView(viewId, element) {
                // Update active link
                document.querySelectorAll('#sidebar-nav .nav-link').forEach(el => el.classList.remove('active'));
                if (element) {
                    element.classList.add('active');
                }

                // Update Header Title
                const viewTitle = viewId.charAt(0).toUpperCase() + viewId.slice(1);
                document.querySelector('.overview-title').innerText = viewTitle;

                // Hide all views
                document.querySelectorAll('.admin-view').forEach(el => el.classList.add('d-none'));

                // Show target
                const targetView = document.getElementById('view-' + viewId);
                if (targetView) {
                    targetView.classList.remove('d-none');
                }

                if (viewId === 'reservations' || viewId === 'guests') {
                    fetchAllBookings();
                }
            }

            function fetchAllBookings() {
                fetch('api/bookings?action=listAll')
                    .then(res => res.json())
                    .then(data => {
                        // Render Reservations Table
                        const tbody = document.getElementById('all-reservations-body');
                        if (tbody) tbody.innerHTML = '';

                        // Render Guests logic
                        const guestbody = document.getElementById('guests-body');
                        if (guestbody) guestbody.innerHTML = '';

                        let uniqueGuests = {};

                        data.forEach(b => {
                            let statusClass = (b.status === 'Confirmed' || b.status === 'CheckedIn') ? 'pill-available' : 'pill-dirty';
                            if (tbody) {
                                tbody.innerHTML += `
                                    <tr>
                                        <td>#\${b.id}</td>
                                        <td class="fw-bold">\${b.guestName}</td>
                                        <td>#\${b.roomNo}</td>
                                        <td>\${b.checkIn}</td>
                                        <td>\${b.checkOut}</td>
                                        <td class="text-primary fw-bold">$\${b.totalPrice}</td>
                                        <td><span class="status-pill \${statusClass}">\${b.status}</span></td>
                                    </tr>
                                `;
                            }

                            if (!uniqueGuests[b.guestName] || new Date(b.checkIn) > new Date(uniqueGuests[b.guestName].lastVisit)) {
                                uniqueGuests[b.guestName] = { roomNo: b.roomNo, lastVisit: b.checkIn };
                            }
                        });

                        if (guestbody) {
                            Object.keys(uniqueGuests).forEach(name => {
                                guestbody.innerHTML += `
                                    <tr>
                                        <td class="fw-bold">\${name}</td>
                                        <td>#\${uniqueGuests[name].roomNo}</td>
                                        <td>\${uniqueGuests[name].lastVisit}</td>
                                    </tr>
                                `;
                            });
                        }
                    })
                    .catch(err => console.error("Error fetching all bookings:", err));
            }

            function fetchStats() {
                fetch('api/dashboard/stats')
                    .then(res => res.json())
                    .then(data => {
                        document.getElementById('stat-checkin').innerText = data.checkInToday || 0;
                        document.getElementById('stat-checkout').innerText = data.checkOutToday || 0;
                        document.getElementById('stat-available').innerText = data.availableRooms || 0;
                        document.getElementById('stat-reserved').innerText = data.reservedRooms || 0;
                    })
                    .catch(err => console.error("Error fetching stats:", err));
            }

            let globalRooms = [];

            function fetchRooms() {
                fetch('api/rooms')
                    .then(res => res.json())
                    .then(data => {
                        globalRooms = data;
                        const tbody = document.getElementById('rooms-table-body');
                        const qcSelect = document.getElementById('qc-roomId');

                        tbody.innerHTML = '';
                        qcSelect.innerHTML = '<option value="">Select Room...</option>';

                        data.forEach(room => {
                            // Populate Table
                            let statusClass = room.status === 'Available' ? 'pill-available' : 'pill-dirty';
                            tbody.innerHTML += `
                            <tr>
                                <td><img src="\${room.imageUrl}" class="rounded-3" width="50" height="35" style="object-fit:cover;"></td>
                                <td class="fw-bold">#\${room.roomNo}</td>
                                <td>\${room.type}</td>
                                <td class="text-primary fw-bold">$\${room.price}</td>
                                <td><span class="status-pill \${statusClass}">\${room.status}</span></td>
                                <td class="text-end">
                                    <button class="btn btn-sm btn-light text-primary border-0 me-1" onclick="openEditModal(\${room.id})"><i class="bi bi-pencil-square"></i></button>
                                    <button class="btn btn-sm btn-light text-danger border-0" onclick="deleteRoom(\${room.id})"><i class="bi bi-trash"></i></button>
                                </td>
                            </tr>
                            `;

                            // Populate Select
                            if (room.status === 'Available') {
                                qcSelect.innerHTML += `<option value="\${room.id}">#\${room.roomNo} - \${room.type}</option>`;
                            }
                        });

                        // Add Event Listener to Select to update Price
                        qcSelect.addEventListener("change", function () {
                            const selectedId = this.value;
                            const room = globalRooms.find(r => r.id == selectedId);
                            if (room) {
                                document.getElementById("qc-priceDisplay").innerText = "$" + room.price.toFixed(2);
                            } else {
                                document.getElementById("qc-priceDisplay").innerText = "$0.00";
                            }
                        });
                    })
                    .catch(err => console.error("Error fetching rooms:", err));
            }

            function fetchBookings() {
                fetch('api/bookings')
                    .then(res => res.json())
                    .then(data => {
                        const list = document.getElementById('recent-bookings-list');
                        list.innerHTML = '<h6 class="fw-bold mb-3">Recent Bookings</h6>';

                        if (data.length === 0) {
                            list.innerHTML += `<p class="small text-muted">No recent bookings found.</p>`;
                            return;
                        }

                        data.slice(0, 5).forEach(b => {
                            let statusClass = b.status === 'Confirmed' || b.status === 'CheckedIn' ? 'pill-available' : 'pill-dirty';
                            list.innerHTML += `
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <div>
                                    <span class="fw-bold small">#\${b.roomNo}</span> 
                                    <span class="status-pill \${statusClass} ms-2">\${b.status}</span>
                                </div>
                                <div class="d-flex align-items-center gap-2">
                                    <span class="small fw-bold text-dark">\${b.guestName}</span>
                                </div>
                            </div>
                        `;
                        });
                    })
                    .catch(err => console.error("Error fetching bookings:", err));
            }

            function openEditModal(id) {
                const room = globalRooms.find(r => r.id == id);
                if (!room) return;

                document.getElementById('edit-id').value = room.id;
                document.getElementById('edit-roomNo').value = room.roomNo;
                document.getElementById('edit-type').value = room.type;
                document.getElementById('edit-price').value = room.price;
                document.getElementById('edit-status').value = room.status;
                document.getElementById('edit-currentImageUrl').value = room.imageUrl;
                document.getElementById('edit-imagePreview').innerHTML = `<img src="\${room.imageUrl}" class="rounded-3" width="100" height="70" style="object-fit:cover;">`;

                const modal = new bootstrap.Modal(document.getElementById('editRoomModal'));
                modal.show();
            }

            function submitEditRoom(event) {
                event.preventDefault();
                const formData = new FormData();
                formData.append('action', 'edit');
                formData.append('id', document.getElementById('edit-id').value);
                formData.append('roomNo', document.getElementById('edit-roomNo').value);
                formData.append('type', document.getElementById('edit-type').value);
                formData.append('price', document.getElementById('edit-price').value);
                formData.append('status', document.getElementById('edit-status').value);
                formData.append('currentImageUrl', document.getElementById('edit-currentImageUrl').value);

                const imagePart = document.getElementById('edit-roomImage');
                if (imagePart.files.length > 0) {
                    formData.append('roomImage', imagePart.files[0]);
                }

                fetch('api/rooms', {
                    method: 'POST',
                    body: formData
                })
                    .then(res => res.json())
                    .then(data => {
                        if (data.success) {
                            alert("Room updated successfully!");
                            bootstrap.Modal.getInstance(document.getElementById('editRoomModal')).hide();
                            fetchRooms();
                        } else {
                            alert("Error updating room: " + data.error);
                        }
                    })
                    .catch(err => alert("Update failed: " + err.message));
            }

            function deleteRoom(id) {
                if (confirm('Are you sure you want to delete this room?')) {
                    fetch(`api/rooms`, {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                        body: new URLSearchParams({ action: 'delete', id: id })
                    })
                        .then(res => res.json())
                        .then(data => {
                            if (data.success) fetchRooms();
                            else alert("Error deleting room: " + (data.error || 'Unknown error'));
                        });
                }
            }

            function submitRoom(event) {
                event.preventDefault();
                console.log("Submitting room...");

                const formData = new FormData();
                formData.append('action', 'add');
                formData.append('status', document.getElementById('add-status').value);

                try {
                    const roomNo = document.getElementById('add-roomNo').value;
                    const type = document.getElementById('add-type').value;
                    const price = document.getElementById('add-price').value;

                    formData.append('roomNo', roomNo);
                    formData.append('type', type);
                    formData.append('price', price);

                    const imagePart = document.getElementById('add-roomImage');
                    if (imagePart && imagePart.files.length > 0) {
                        formData.append('roomImage', imagePart.files[0]);
                        console.log("Image attached:", imagePart.files[0].name);
                    } else {
                        alert("Please select a room image.");
                        return;
                    }
                } catch (err) {
                    alert("Form collection error: " + err.message);
                    return;
                }

                fetch('api/rooms', {
                    method: 'POST',
                    body: formData
                })
                    .then(res => {
                        console.log("Response status:", res.status);
                        if (!res.ok) {
                            return res.text().then(text => { throw new Error(text || res.statusText) });
                        }
                        return res.json();
                    })
                    .then(data => {
                        console.log("Response data:", data);
                        if (data.success) {
                            alert("Room added successfully!");
                            const modalEl = document.getElementById('addRoomModal');
                            const modal = bootstrap.Modal.getInstance(modalEl);
                            if (modal) modal.hide();
                            document.getElementById('addRoomForm').reset();
                            fetchRooms();
                            fetchStats();
                        } else {
                            alert("Error adding room: " + (data.error || 'Unknown error'));
                        }
                    })
                    .catch(err => {
                        console.error('Fetch error:', err);
                        alert('Error submitting room request: ' + err.message);
                    });
            }

            function submitQuickCheckIn() {
                const roomId = document.getElementById('qc-roomId').value;
                const guestName = document.getElementById('qc-guestName').value;
                const guestEmail = document.getElementById('qc-guestEmail').value;
                const checkIn = document.getElementById('qc-checkIn').value;
                const checkOut = document.getElementById('qc-checkOut').value;
                const totalPrice = document.getElementById('qc-priceDisplay').innerText.replace('$', '');

                if (!roomId || !guestName || !guestEmail || !checkIn || !checkOut) {
                    alert("Please fill in all fields (Room, Name, Email, and Dates).");
                    return;
                }

                fetch('api/bookings', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                    body: new URLSearchParams({
                        action: 'add',
                        roomId: roomId,
                        guestName: guestName,
                        guestEmail: guestEmail,
                        checkIn: checkIn,
                        checkOut: checkOut,
                        totalPrice: totalPrice
                    })
                })
                    .then(res => res.json())
                    .then(data => {
                        if (data.success) {
                            // Reset form
                            document.getElementById('qc-roomId').value = '';
                            document.getElementById('qc-guestName').value = '';
                            document.getElementById('qc-guestEmail').value = '';
                            document.getElementById('qc-checkIn').value = '';
                            document.getElementById('qc-checkOut').value = '';
                            document.getElementById('qc-priceDisplay').innerText = '$0.00';

                            // Refresh UI
                            fetchBookings();
                            fetchRooms();
                            fetchStats();
                            alert("Guest Checked-in successfully and confirmation email sent!");
                        } else {
                            alert("Error: " + (data.error || 'Unknown error'));
                        }
                    })
                    .catch(err => {
                        console.error("Quick Check-in error:", err);
                        alert("Network error during check-in.");
                    });
            }

            // Settings Logic
            function switchSettingsTab(tabId, element) {
                // Update active button
                document.querySelectorAll('.settings-tab-btn').forEach(el => el.classList.remove('active'));
                element.classList.add('active');

                // Hide all sections
                document.querySelectorAll('.settings-section').forEach(el => el.classList.add('d-none'));

                // Show target section
                document.getElementById('settings-' + tabId).classList.remove('d-none');
            }

            function saveAdminSettings() {
                // UI feedback for now as per phase 1
                const btn = event.target;
                const originalText = btn.innerText;

                btn.disabled = true;
                btn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Saving...';

                setTimeout(() => {
                    btn.disabled = false;
                    btn.innerText = 'Saved Successfully!';
                    btn.classList.replace('btn-primary', 'btn-success');

                    setTimeout(() => {
                        btn.innerText = originalText;
                        btn.classList.replace('btn-success', 'btn-primary');
                    }, 2000);
                }, 1500);
            }

            // Restaurant & Parking Logic
            function updateOrderStatus(id, newStatus) {
                const row = event.target.closest('tr');
                const statusCell = row.querySelector('.order-status');
                const actionCell = row.querySelector('.text-end');

                if (newStatus === 'preparing') {
                    statusCell.className = 'order-status status-preparing';
                    statusCell.innerText = 'Preparing';
                    actionCell.innerHTML = `<button class="btn btn-sm btn-light border-0" onclick="updateOrderStatus('\${id}', 'delivered')"><i class="bi bi-check-lg"></i></button>`;
                } else {
                    statusCell.className = 'order-status status-delivered';
                    statusCell.innerText = 'Delivered';
                    actionCell.innerHTML = `<i class="bi bi-check2-all text-success"></i>`;
                }
            }

            function generateParkingGrid() {
                const grid = document.getElementById('parking-grid');
                if (!grid) return;

                grid.innerHTML = '';
                for (let i = 1; i <= 24; i++) {
                    const isOccupied = [5, 12, 18, 22].includes(i);
                    const slotNo = 'P-' + String(i).padStart(2, '0');

                    grid.innerHTML += `
                        <div class="parking-slot \${isOccupied ? 'occupied' : 'available'}" onclick="toggleParkingSlot(this, '\${slotNo}')">
                            <i class="bi \${isOccupied ? 'bi-car-front-fill' : 'bi-p-circle'}"></i>
                            <span class="slot-no">\${slotNo}</span>
                        </div>
                    `;
                }
            }

            function toggleParkingSlot(element, slotId) {
                const isOccupied = element.classList.contains('occupied');
                if (isOccupied) {
                    element.classList.replace('occupied', 'available');
                    element.querySelector('i').className = 'bi bi-p-circle';
                } else {
                    element.classList.replace('available', 'occupied');
                    element.querySelector('i').className = 'bi bi-car-front-fill';
                }
            }
        </script>
    </body>

    </html>