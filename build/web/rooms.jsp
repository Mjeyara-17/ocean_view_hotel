<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Rooms | Ocean View Resort</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/themes/dark.css">

        <style>
            :root {
                --primary-gold: #d4a017;
                --light-blue: #70d1f4;
            }

            body {
                margin: 0;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background: url('images/bg.jpg') no-repeat center center fixed;
                background-size: cover;
                color: white;
                min-height: 100vh;
                display: flex;
                flex-direction: column;
            }

            body::before {
                content: "";
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                backdrop-filter: blur(10px) brightness(50%);
                -webkit-backdrop-filter: blur(10px) brightness(50%);
                background-color: rgba(0, 0, 0, 0.4);
                z-index: -1;
            }

            .rooms-banner {
                height: 180px;
                display: flex;
                align-items: center;
                justify-content: center;
                text-align: center;
                margin-top: 60px;
            }

            .booking-bar {
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(15px);
                -webkit-backdrop-filter: blur(15px);
                border: 1px solid rgba(255, 255, 255, 0.2);
                border-radius: 10px;
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.5);
                margin-top: -30px;
                position: relative;
                z-index: 100;
                display: flex;
                flex-wrap: wrap;
                overflow: visible;
            }

            .booking-bar .input-group-custom {
                border-right: 1px solid rgba(255, 255, 255, 0.1);
                padding: 15px 20px;
                flex: 1;
                min-width: 150px;
            }

            .booking-bar label {
                display: block;
                font-size: 10px;
                color: var(--primary-gold);
                text-transform: uppercase;
                font-weight: bold;
                margin-bottom: 5px;
            }

            .booking-bar input,
            .booking-bar select {
                background: transparent;
                border: none;
                width: 100%;
                font-size: 14px;
                outline: none;
                color: white !important;
                cursor: pointer;
            }

            ::placeholder {
                color: rgba(255, 255, 255, 0.6) !important;
            }

            .btn-search {
                background-color: var(--light-blue);
                color: white;
                border: none;
                padding: 0 40px;
                font-weight: bold;
                text-transform: uppercase;
                transition: 0.3s;
            }

            .btn-search:hover {
                background-color: #5bc0de;
            }

            .room-card {
                border: 1px solid rgba(255, 255, 255, 0.1);
                background: rgba(255, 255, 255, 0.07);
                backdrop-filter: blur(8px);
                border-radius: 15px;
                text-align: center;
                margin-bottom: 40px;
                padding-bottom: 25px;
                transition: transform 0.3s ease;
            }

            .room-card:hover {
                transform: translateY(-10px);
            }

            .room-img-container {
                position: relative;
                overflow: hidden;
                border-radius: 15px 15px 0 0;
            }

            .room-img-container img {
                width: 100%;
                height: 240px;
                object-fit: cover;
            }

            .price-tag {
                position: absolute;
                bottom: 0;
                left: 50%;
                transform: translateX(-50%);
                background: white;
                padding: 7px 15px;
                font-size: 13px;
                font-weight: 600;
                color: #333;
                width: 190px;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.3);
            }

            .price-tag span {
                color: var(--light-blue);
            }

            .room-title {
                font-family: 'Playfair Display', serif;
                margin-top: 30px;
                font-size: 1.6rem;
                color: white;
            }

            .room-meta {
                font-size: 13px;
                color: rgba(255, 255, 255, 0.7);
                display: flex;
                justify-content: center;
                gap: 20px;
                margin-bottom: 15px;
            }

            .book-now-link {
                text-decoration: none;
                color: var(--primary-gold);
                font-weight: bold;
                font-size: 12px;
                letter-spacing: 2px;
            }

            .amenity-pill {
                display: inline-flex;
                align-items: center;
                gap: 4px;
                background: rgba(255, 255, 255, 0.1);
                border: 1px solid rgba(255, 255, 255, 0.15);
                border-radius: 50px;
                padding: 4px 12px;
                font-size: 11px;
                color: rgba(255, 255, 255, 0.8);
                margin: 3px;
            }
        </style>
    </head>

    <body>

        <%@ include file="navbar.jsp" %>

            <section class="rooms-banner">
                <div>
                    <h6 class="text-uppercase tracking-widest text-warning mb-2">Luxury Living</h6>
                    <h1 class="display-3 fw-bold">Our Rooms</h1>
                </div>
            </section>

            <div class="container">
                <div class="booking-bar">
                    <div class="input-group-custom">
                        <label>Check In</label>
                        <input type="text" id="checkin" placeholder="Select Date">
                    </div>
                    <div class="input-group-custom">
                        <label>Check Out</label>
                        <input type="text" id="checkout" placeholder="Select Date">
                    </div>
                    <div class="input-group-custom">
                        <label>Guests</label>
                        <select>
                            <option>02 Adults</option>
                            <option>01 Adult</option>
                            <option>03 Adults</option>
                            <option>04 Adults</option>
                        </select>
                    </div>
                    <div class="input-group-custom">
                        <label>Amenities</label>
                        <div class="text-white small">1 Bed | 1 Bath</div>
                    </div>
                    <button class="btn-search">SEARCH</button>
                </div>
            </div>

            <div class="container mt-5 pt-4">
                <div class="row g-4" id="rooms-container">
                    <!-- Dynamic Rooms Inserted Here -->
                </div>
            </div>

            <%@ include file="footer.jsp" %>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
                <script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>
                <script>
                    const checkin = flatpickr("#checkin", {
                        minDate: "today",
                        dateFormat: "d M Y",
                        onChange: function (selectedDates, dateStr) {
                            checkout.set("minDate", dateStr);
                        }
                    });
                    const checkout = flatpickr("#checkout", {
                        minDate: "today",
                        dateFormat: "d M Y"
                    });

                    document.addEventListener("DOMContentLoaded", () => {
                        fetchRooms();
                    });

                    // Local hotel room images — always loads, no internet needed
                    const ROOM_PHOTOS = [
                        'images/rooms/room1.png',
                        'images/rooms/room2.png',
                        'images/rooms/room3.png',
                        'images/rooms/room4.png',
                        'images/rooms/room5.png',
                        'images/rooms/room1.png',
                        'images/rooms/room2.png',
                        'images/rooms/room3.png',
                        'images/rooms/room4.png',
                        'images/rooms/room5.png',
                    ];



                    function getRoomImage(type, storedUrl, index) {
                        // Use stored URL only if it's a real external http URL
                        if (storedUrl && storedUrl.trim().startsWith('http')) {
                            return storedUrl;
                        }
                        // Type-based exact match first
                        const t = (type || '').toLowerCase();
                        if (t.includes('suite') || t.includes('penthouse')) return ROOM_PHOTOS[1];
                        if (t.includes('deluxe') || t.includes('premium')) return ROOM_PHOTOS[0];
                        if (t.includes('family')) return ROOM_PHOTOS[6];
                        if (t.includes('twin')) return ROOM_PHOTOS[2];
                        if (t.includes('ocean') || t.includes('sea') || t.includes('view')) return ROOM_PHOTOS[3];
                        // Fall back to a unique photo by index so every card looks different
                        return ROOM_PHOTOS[index % ROOM_PHOTOS.length];
                    }

                    function fetchRooms() {
                        fetch('api/rooms')
                            .then(res => res.json())
                            .then(data => {
                                const container = document.getElementById('rooms-container');
                                container.innerHTML = '';

                                data.forEach((room, index) => {
                                    const sqm = Math.floor(Math.random() * 30) + 40;
                                    const guestCount = room.type.includes("Family") || room.type.includes("Suite") ? "4" : "2";
                                    const imgSrc = getRoomImage(room.type, room.imageUrl, index);
                                    const fallback = ROOM_PHOTOS[index % ROOM_PHOTOS.length];


                                    container.innerHTML += `
                        <div class="col-lg-4 col-md-6">
                            <div class="room-card">
                                <div class="room-img-container">
                                    <img src="${imgSrc}" alt="${room.type}"
                                         onerror="this.onerror=null;this.src='${fallback}'">
                                    <div class="price-tag">From <span>$${room.price}/night</span></div>
                                </div>

                                <h3 class="room-title">${room.type} (#${room.roomNo})</h3>

                                <div class="room-meta">
                                    <span><i class="bi bi-person me-1"></i> ${guestCount} Guests</span>
                                    <span><i class="bi bi-arrows-fullscreen me-1"></i> ${sqm} Sqm</span>
                                </div>

                                <div class="mb-3 px-2">
                                    <span class="amenity-pill"><i class="bi bi-wifi"></i> WiFi</span>
                                    <span class="amenity-pill"><i class="bi bi-snow"></i> AC</span>
                                    <span class="amenity-pill"><i class="bi bi-tv"></i> TV</span>
                                </div>

                                <a href="booking.jsp?room=${room.id}" class="book-now-link">
                                    BOOK NOW <i class="bi bi-arrow-right ms-1"></i>
                                </a>
                            </div>
                        </div>
                    `;
                                });
                            })
                            .catch(err => console.error("Error fetching rooms:", err));
                    }
                </script>

    </body>

    </html>