<%-- Document : booking.jsp Created on : 27 Feb 2026 Author : jeyra --%>
    <%-- LOGIN GATE: redirect to login if no guest session --%>
        <% Object guestSession=session.getAttribute("guestName"); Object staffSession=session.getAttribute("username");
            if (guestSession==null && staffSession==null) { session.setAttribute("bookingRedirect", "booking.jsp" );
            response.sendRedirect("login.jsp"); return; } %>

            <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
                <!DOCTYPE html>
                <html>

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1">
                    <title>Book a Room | Ocean View Resort</title>

                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
                        rel="stylesheet">
                    <link rel="stylesheet"
                        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
                    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/themes/dark.css">

                    <style>
                        :root {
                            --primary-gold: #d4a017;
                            --light-blue: #70d1f4;
                        }

                        /* ========================
       BACKGROUND & BODY
    ======================== */
                        body {
                            margin: 0;
                            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                            background: url('images/bg.jpg') no-repeat center center fixed;
                            background-size: cover;
                            color: white;
                            padding-top: 70px;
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
                            background-color: rgba(0, 0, 0, 0.45);
                            z-index: -1;
                        }

                        /* ========================
       HERO BANNER
    ======================== */
                        .booking-banner {
                            height: 220px;
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            text-align: center;
                        }

                        .booking-banner h1 {
                            font-size: 3rem;
                            font-weight: 800;
                            letter-spacing: 4px;
                            text-transform: uppercase;
                        }

                        /* ========================
       STEP TRACKER
    ======================== */
                        .step-tracker {
                            display: flex;
                            justify-content: center;
                            align-items: center;
                            gap: 0;
                            margin-bottom: 40px;
                        }

                        .step-item {
                            display: flex;
                            flex-direction: column;
                            align-items: center;
                            gap: 8px;
                            position: relative;
                        }

                        .step-circle {
                            width: 44px;
                            height: 44px;
                            border-radius: 50%;
                            background: rgba(255, 255, 255, 0.1);
                            border: 2px solid rgba(255, 255, 255, 0.25);
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            font-weight: bold;
                            font-size: 1rem;
                            transition: all 0.4s ease;
                            z-index: 1;
                        }

                        .step-circle.active {
                            background: var(--primary-gold);
                            border-color: var(--primary-gold);
                            box-shadow: 0 0 20px rgba(212, 160, 23, 0.5);
                            color: white;
                        }

                        .step-circle.done {
                            background: #198754;
                            border-color: #198754;
                            color: white;
                        }

                        .step-label {
                            font-size: 11px;
                            color: rgba(255, 255, 255, 0.6);
                            text-transform: uppercase;
                            letter-spacing: 1px;
                            white-space: nowrap;
                        }

                        .step-label.active {
                            color: var(--primary-gold);
                            font-weight: 600;
                        }

                        .step-line {
                            width: 80px;
                            height: 2px;
                            background: rgba(255, 255, 255, 0.15);
                            margin: 0 5px;
                            margin-bottom: 22px;
                            transition: all 0.4s ease;
                        }

                        .step-line.done {
                            background: #198754;
                        }

                        /* ========================
       GLASS CARD
    ======================== */
                        .glass-card {
                            background: rgba(255, 255, 255, 0.07);
                            backdrop-filter: blur(18px);
                            -webkit-backdrop-filter: blur(18px);
                            border-radius: 24px;
                            padding: 40px;
                            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.5);
                            border: 1px solid rgba(255, 255, 255, 0.15);
                        }

                        .section-title {
                            font-size: 1.1rem;
                            color: var(--primary-gold);
                            font-weight: 700;
                            text-transform: uppercase;
                            letter-spacing: 2px;
                            margin-bottom: 25px;
                            display: flex;
                            align-items: center;
                            gap: 10px;
                        }

                        .section-title::after {
                            content: "";
                            flex: 1;
                            height: 1px;
                            background: rgba(255, 255, 255, 0.1);
                        }

                        /* ========================
       FORM CONTROLS
    ======================== */
                        .form-control,
                        .form-select {
                            background: rgba(255, 255, 255, 0.08) !important;
                            border: 1px solid rgba(255, 255, 255, 0.18) !important;
                            color: white !important;
                            border-radius: 12px !important;
                            padding: 14px 16px;
                            transition: all 0.3s ease;
                        }

                        .form-control:focus,
                        .form-select:focus {
                            background: rgba(255, 255, 255, 0.14) !important;
                            border-color: var(--primary-gold) !important;
                            box-shadow: 0 0 0 3px rgba(212, 160, 23, 0.2) !important;
                            color: white !important;
                        }

                        .form-select option {
                            background: #1a1a2e;
                            color: white;
                        }

                        .form-label {
                            font-size: 12px;
                            text-transform: uppercase;
                            letter-spacing: 1px;
                            color: rgba(255, 255, 255, 0.65);
                            margin-bottom: 6px;
                        }

                        ::placeholder {
                            color: rgba(255, 255, 255, 0.4) !important;
                        }

                        /* ========================
       ROOM SELECTOR CARDS
    ======================== */
                        .room-option {
                            background: rgba(255, 255, 255, 0.06);
                            border: 2px solid rgba(255, 255, 255, 0.1);
                            border-radius: 16px;
                            padding: 16px;
                            cursor: pointer;
                            transition: all 0.3s ease;
                            text-align: center;
                        }

                        .room-option:hover {
                            border-color: rgba(212, 160, 23, 0.5);
                            background: rgba(212, 160, 23, 0.08);
                            transform: translateY(-4px);
                        }

                        .room-option.selected {
                            border-color: var(--primary-gold);
                            background: rgba(212, 160, 23, 0.15);
                            box-shadow: 0 0 20px rgba(212, 160, 23, 0.25);
                        }

                        .room-option img {
                            width: 100%;
                            height: 120px;
                            object-fit: cover;
                            border-radius: 10px;
                            margin-bottom: 10px;
                        }

                        .room-name {
                            font-size: 0.9rem;
                            font-weight: 600;
                            color: white;
                        }

                        .room-price {
                            font-size: 0.78rem;
                            color: var(--light-blue);
                            font-weight: 500;
                        }

                        /* ========================
       BUTTONS
    ======================== */
                        .btn-gold {
                            background: linear-gradient(135deg, #d4a017, #b88a12);
                            border: none;
                            color: white;
                            font-weight: 700;
                            padding: 13px 35px;
                            border-radius: 50px;
                            letter-spacing: 1px;
                            text-transform: uppercase;
                            font-size: 0.85rem;
                            transition: all 0.3s ease;
                            box-shadow: 0 5px 20px rgba(212, 160, 23, 0.35);
                        }

                        .btn-gold:hover {
                            transform: translateY(-2px);
                            box-shadow: 0 8px 25px rgba(212, 160, 23, 0.5);
                            color: white;
                        }

                        .btn-outline-light-custom {
                            background: transparent;
                            border: 1px solid rgba(255, 255, 255, 0.3);
                            color: rgba(255, 255, 255, 0.8);
                            font-weight: 600;
                            padding: 13px 35px;
                            border-radius: 50px;
                            letter-spacing: 1px;
                            text-transform: uppercase;
                            font-size: 0.85rem;
                            transition: all 0.3s ease;
                            cursor: pointer;
                        }

                        .btn-outline-light-custom:hover {
                            background: rgba(255, 255, 255, 0.1);
                            color: white;
                        }

                        /* ========================
       SUMMARY SIDEBAR
    ======================== */
                        .summary-card {
                            background: rgba(255, 255, 255, 0.06);
                            backdrop-filter: blur(15px);
                            -webkit-backdrop-filter: blur(15px);
                            border-radius: 20px;
                            padding: 28px;
                            border: 1px solid rgba(255, 255, 255, 0.12);
                            position: sticky;
                            top: 80px;
                        }

                        .summary-card h5 {
                            font-weight: 700;
                            color: var(--primary-gold);
                            margin-bottom: 20px;
                            font-size: 0.9rem;
                            text-transform: uppercase;
                            letter-spacing: 2px;
                        }

                        .summary-row {
                            display: flex;
                            justify-content: space-between;
                            font-size: 0.87rem;
                            padding: 8px 0;
                            border-bottom: 1px solid rgba(255, 255, 255, 0.07);
                            color: rgba(255, 255, 255, 0.85);
                        }

                        .summary-row:last-child {
                            border-bottom: none;
                        }

                        .summary-row .value {
                            font-weight: 600;
                            color: white;
                        }

                        .total-row {
                            background: rgba(212, 160, 23, 0.1);
                            border-radius: 10px;
                            padding: 12px 14px;
                            margin-top: 14px;
                            display: flex;
                            justify-content: space-between;
                            font-weight: 700;
                            font-size: 1rem;
                            border: 1px solid rgba(212, 160, 23, 0.3);
                        }

                        .total-row .total-val {
                            color: var(--primary-gold);
                            font-size: 1.2rem;
                        }

                        /* ========================
       SUCCESS SCREEN
    ======================== */
                        .success-panel {
                            text-align: center;
                            padding: 60px 30px;
                        }

                        .success-icon {
                            width: 90px;
                            height: 90px;
                            border-radius: 50%;
                            background: linear-gradient(135deg, #198754, #20c997);
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            margin: 0 auto 25px;
                            font-size: 2.5rem;
                            box-shadow: 0 10px 30px rgba(25, 135, 84, 0.4);
                            animation: popIn 0.5s ease;
                        }

                        @keyframes popIn {
                            from {
                                transform: scale(0.5);
                                opacity: 0;
                            }

                            to {
                                transform: scale(1);
                                opacity: 1;
                            }
                        }

                        .booking-ref {
                            font-size: 1.5rem;
                            font-weight: 800;
                            letter-spacing: 4px;
                            color: var(--primary-gold);
                            background: rgba(212, 160, 23, 0.1);
                            border: 1px dashed rgba(212, 160, 23, 0.4);
                            padding: 12px 28px;
                            border-radius: 12px;
                            display: inline-block;
                            margin: 15px 0;
                        }

                        /* ========================
       AMENITY BADGES
    ======================== */
                        .amenity-badge {
                            display: inline-flex;
                            align-items: center;
                            gap: 5px;
                            padding: 5px 12px;
                            background: rgba(112, 209, 244, 0.1);
                            border: 1px solid rgba(112, 209, 244, 0.25);
                            color: var(--light-blue);
                            border-radius: 50px;
                            font-size: 0.75rem;
                            font-weight: 500;
                        }

                        @media (max-width: 768px) {
                            .booking-banner h1 {
                                font-size: 2rem;
                            }

                            .step-line {
                                width: 40px;
                            }

                            .glass-card {
                                padding: 22px;
                            }
                        }
                    </style>
                </head>

                <body>

                    <%@ include file="navbar.jsp" %>

                        <!-- HERO BANNER -->
                        <section class="booking-banner">
                            <div>
                                <h6 class="text-uppercase tracking-widest text-warning mb-2">Ocean View Resort</h6>
                                <h1>Reserve Your Stay</h1>
                            </div>
                        </section>

                        <div class="container pb-5">

                            <!-- STEP TRACKER -->
                            <div class="step-tracker" id="stepTracker">
                                <div class="step-item">
                                    <div class="step-circle active" id="circle1">1</div>
                                    <div class="step-label active" id="label1">Selection</div>
                                </div>
                                <div class="step-line" id="line1"></div>
                                <div class="step-item">
                                    <div class="step-circle" id="circle2">2</div>
                                    <div class="step-label" id="label2">Your Details</div>
                                </div>
                                <div class="step-line" id="line2"></div>
                                <div class="step-item">
                                    <div class="step-circle" id="circle3">3</div>
                                    <div class="step-label" id="label3">Confirm Booking</div>
                                </div>
                            </div>

                            <div class="row g-4">

                                <!-- ======== MAIN FORM AREA ======== -->
                                <div class="col-lg-8">

                                    <!-- ---- STEP 1: Stay Details ---- -->
                                    <div id="step1" class="glass-card">

                                        <div class="section-title"><i class="bi bi-ui-checks"></i> Step 1 — Selection
                                        </div>

                                        <!-- Date Row -->
                                        <div class="row g-3 mb-4">
                                            <div class="col-md-6">
                                                <label class="form-label">Check-In Date</label>
                                                <input type="text" class="form-control" id="checkin"
                                                    placeholder="Select date">
                                            </div>
                                            <div class="col-md-6">
                                                <label class="form-label">Check-Out Date</label>
                                                <input type="text" class="form-control" id="checkout"
                                                    placeholder="Select date">
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label">Adults</label>
                                                <select class="form-select" id="adults">
                                                    <option value="1">1 Adult</option>
                                                    <option value="2" selected>2 Adults</option>
                                                    <option value="3">3 Adults</option>
                                                    <option value="4">4 Adults</option>
                                                </select>
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label">Children</label>
                                                <select class="form-select" id="children">
                                                    <option value="0" selected>No Children</option>
                                                    <option value="1">1 Child</option>
                                                    <option value="2">2 Children</option>
                                                    <option value="3">3 Children</option>
                                                </select>
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label">Rooms</label>
                                                <select class="form-select" id="roomCount">
                                                    <option value="1" selected>1 Room</option>
                                                    <option value="2">2 Rooms</option>
                                                    <option value="3">3 Rooms</option>
                                                </select>
                                            </div>
                                        </div>

                                        <div class="section-title"><i class="bi bi-door-open"></i> Choose Room Type
                                        </div>

                                        <!-- Room Selector -->
                                        <div class="row g-3 mb-4" id="roomSelector">
                                            <!-- Dynamic rooms will be injected here via JS -->
                                            <div class="col-12 text-center py-4">
                                                <div class="spinner-border text-warning" role="status"></div>
                                                <p class="mt-2 text-white-50 small">Loading available rooms...</p>
                                            </div>
                                        </div>

                                        <!-- Amenities -->
                                        <div class="section-title"><i class="bi bi-stars"></i> Add-ons</div>
                                        <div class="d-flex flex-wrap gap-2 mb-4">
                                            <label class="amenity-badge" style="cursor:pointer;">
                                                <input type="checkbox" class="d-none addon-cb" value="35"
                                                    onchange="recalcTotal()">
                                                <i class="bi bi-cup-hot-fill"></i> Breakfast +$35
                                            </label>
                                            <label class="amenity-badge" style="cursor:pointer;">
                                                <input type="checkbox" class="d-none addon-cb" value="80"
                                                    onchange="recalcTotal()">
                                                <i class="bi bi-water"></i> Spa Package +$80
                                            </label>
                                            <label class="amenity-badge" style="cursor:pointer;">
                                                <input type="checkbox" class="d-none addon-cb" value="50"
                                                    onchange="recalcTotal()">
                                                <i class="bi bi-car-front-fill"></i> Airport Transfer +$50
                                            </label>
                                            <label class="amenity-badge" style="cursor:pointer;">
                                                <input type="checkbox" class="d-none addon-cb" value="30"
                                                    onchange="recalcTotal()">
                                                <i class="bi bi-flower2"></i> Room Decoration +$30
                                            </label>
                                            <label class="amenity-badge" style="cursor:pointer;">
                                                <input type="checkbox" class="d-none addon-cb" value="20"
                                                    onchange="recalcTotal()">
                                                <i class="bi bi-wifi"></i> Premium WiFi +$20
                                            </label>
                                        </div>

                                        <div class="d-flex justify-content-end">
                                            <button class="btn-gold" onclick="goToStep(2)">
                                                Next: Your Details &nbsp;<i class="bi bi-arrow-right"></i>
                                            </button>
                                        </div>
                                    </div>

                                    <!-- ---- STEP 2: Guest Info ---- -->
                                    <div id="step2" class="glass-card" style="display:none;">

                                        <div class="section-title"><i class="bi bi-person-vcard"></i> Step 2 — Your
                                            Details
                                        </div>

                                        <form id="bookingForm">
                                            <div class="row g-3 mb-4">
                                                <div class="col-md-6">
                                                    <label class="form-label">First Name</label>
                                                    <input type="text" class="form-control" id="firstName"
                                                        placeholder="e.g. Arjun" required>
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label">Last Name</label>
                                                    <input type="text" class="form-control" id="lastName"
                                                        placeholder="e.g. Ratnayake" required>
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label">Email Address</label>
                                                    <input type="email" class="form-control" id="guestEmail"
                                                        placeholder="your@email.com" required>
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label">Phone Number</label>
                                                    <input type="tel" class="form-control" id="guestPhone"
                                                        placeholder="+94 77 000 0000" required>
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label">Nationality</label>
                                                    <select class="form-select" id="nationality">
                                                        <option value="">— Select Country —</option>
                                                        <option value="LK">Sri Lanka</option>
                                                        <option value="IN">India</option>
                                                        <option value="GB">United Kingdom</option>
                                                        <option value="US">United States</option>
                                                        <option value="AU">Australia</option>
                                                        <option value="DE">Germany</option>
                                                        <option value="FR">France</option>
                                                        <option value="JP">Japan</option>
                                                        <option value="CN">China</option>
                                                        <option value="OTHER">Other</option>
                                                    </select>
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label">ID / Passport Number</label>
                                                    <input type="text" class="form-control" id="idNumber"
                                                        placeholder="Passport or NIC">
                                                </div>
                                                <div class="col-12">
                                                    <label class="form-label">Address</label>
                                                    <input type="text" class="form-control" id="guestAddress"
                                                        placeholder="e.g. 123 Beach Road, Galle" required>
                                                </div>
                                                <div class="col-12">
                                                    <label class="form-label">Special Requests (optional)</label>
                                                    <textarea class="form-control" id="specialReq" rows="3"
                                                        placeholder="Early check-in, dietary needs, room preferences…"></textarea>
                                                </div>
                                            </div>

                                            <div class="section-title"><i class="bi bi-credit-card-2-front"></i> Payment
                                                Method
                                            </div>

                                            <div class="row g-3 mb-4">
                                                <div class="col-12">
                                                    <div class="d-flex flex-wrap gap-3">
                                                        <label class="d-flex align-items-center gap-2"
                                                            style="cursor:pointer; font-size:0.9rem;">
                                                            <input type="radio" name="payMethod" value="card" checked>
                                                            Credit /
                                                            Debit Card
                                                        </label>
                                                        <label class="d-flex align-items-center gap-2"
                                                            style="cursor:pointer; font-size:0.9rem;">
                                                            <input type="radio" name="payMethod" value="payAtHotel"> Pay
                                                            at
                                                            Hotel
                                                        </label>
                                                        <label class="d-flex align-items-center gap-2"
                                                            style="cursor:pointer; font-size:0.9rem;">
                                                            <input type="radio" name="payMethod" value="bank"> Bank
                                                            Transfer
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="col-md-12" id="cardFields">
                                                    <label class="form-label">Card Number</label>
                                                    <input type="text" class="form-control mb-3" id="cardNumber"
                                                        placeholder="1234  5678  9012  3456" maxlength="19">
                                                    <div class="row g-3">
                                                        <div class="col-6">
                                                            <label class="form-label">Expiry Date</label>
                                                            <input type="text" class="form-control" id="expiry"
                                                                placeholder="MM / YY" maxlength="7">
                                                        </div>
                                                        <div class="col-6">
                                                            <label class="form-label">CVV</label>
                                                            <input type="text" class="form-control" id="cvv"
                                                                placeholder="123" maxlength="3">
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </form>

                                        <div class="d-flex justify-content-between">
                                            <button class="btn-outline-light-custom" onclick="goToStep(1)">
                                                <i class="bi bi-arrow-left"></i> &nbsp;Back
                                            </button>
                                            <button class="btn-gold" onclick="goToStep(3)">
                                                Confirm Booking &nbsp;<i class="bi bi-arrow-right"></i>
                                            </button>
                                        </div>
                                    </div>

                                    <!-- ---- STEP 3: Confirm ---- -->
                                    <div id="step3" class="glass-card" style="display:none;">

                                        <div class="section-title"><i class="bi bi-check2-circle"></i> Step 3 — Confirm
                                            Booking
                                        </div>

                                        <div class="row g-3 mb-4">
                                            <div class="col-md-6">
                                                <div class="p-3 rounded"
                                                    style="background:rgba(255,255,255,0.05); border:1px solid rgba(255,255,255,0.1);">
                                                    <p class="mb-1 text-warning fw-bold small text-uppercase">Stay
                                                        Details</p>
                                                    <p class="mb-1 small"><i
                                                            class="bi bi-door-open me-2 text-warning"></i><span
                                                            id="conf-room">—</span></p>
                                                    <p class="mb-1 small"><i
                                                            class="bi bi-calendar-check me-2 text-warning"></i><span
                                                            id="conf-dates">—</span></p>
                                                    <p class="mb-0 small"><i
                                                            class="bi bi-people me-2 text-warning"></i><span
                                                            id="conf-guests">—</span></p>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <div class="p-3 rounded"
                                                    style="background:rgba(255,255,255,0.05); border:1px solid rgba(255,255,255,0.1);">
                                                    <p class="mb-1 text-warning fw-bold small text-uppercase">Guest
                                                        Details</p>
                                                    <p class="mb-1 small"><i
                                                            class="bi bi-person me-2 text-warning"></i><span
                                                            id="conf-name">—</span></p>
                                                    <p class="mb-1 small"><i
                                                            class="bi bi-envelope me-2 text-warning"></i><span
                                                            id="conf-email">—</span></p>
                                                    <p class="mb-0 small"><i
                                                            class="bi bi-telephone me-2 text-warning"></i><span
                                                            id="conf-phone">—</span></p>
                                                </div>
                                            </div>
                                            <div class="col-12" id="conf-addons-wrap" style="display:none;">
                                                <div class="p-3 rounded"
                                                    style="background:rgba(255,255,255,0.05); border:1px solid rgba(255,255,255,0.1);">
                                                    <p class="mb-1 text-warning fw-bold small text-uppercase">Add-ons
                                                    </p>
                                                    <p class="mb-0 small" id="conf-addons">—</p>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="d-flex align-items-center gap-2 mb-4">
                                            <input type="checkbox" id="termsCheck">
                                            <label for="termsCheck" class="small" style="color:rgba(255,255,255,0.7);">
                                                I agree to Ocean View Resort's <a href="#" class="text-warning">Terms &
                                                    Conditions</a>
                                                and <a href="#" class="text-warning">Cancellation Policy</a>.
                                            </label>
                                        </div>

                                        <div class="d-flex justify-content-between">
                                            <button class="btn-outline-light-custom" onclick="goToStep(2)">
                                                <i class="bi bi-arrow-left"></i> &nbsp;Back
                                            </button>
                                            <button class="btn-gold" onclick="confirmBooking()">
                                                <i class="bi bi-check-circle me-2"></i>Confirm Booking
                                            </button>
                                        </div>
                                    </div>

                                    <!-- ---- SUCCESS SCREEN ---- -->
                                    <div id="stepSuccess" class="glass-card" style="display:none;">
                                        <div class="success-panel">
                                            <div class="success-icon"><i class="bi bi-check-lg text-white"></i></div>
                                            <h2 class="fw-bold mb-2">Booking Confirmed!</h2>
                                            <p class="opacity-75">Thank you for choosing Ocean View Resort. Your
                                                reservation
                                                details
                                                have been sent to your email.</p>
                                            <div class="booking-ref" id="bookingRefDisplay">CCR-000000</div>
                                            <p class="small opacity-50 mb-4">Keep this reference number for your
                                                records.</p>
                                            <div class="d-flex flex-wrap gap-3 justify-content-center">
                                                <a href="home.jsp" class="btn-gold" style="text-decoration:none;">
                                                    <i class="bi bi-house-fill me-2"></i>Go to Home
                                                </a>
                                                <a href="rooms.jsp" class="btn-outline-light-custom"
                                                    style="text-decoration:none;">
                                                    Browse Rooms
                                                </a>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- ======== SIDE SUMMARY ======== -->
                                <div class="col-lg-4">
                                    <div class="summary-card">
                                        <h5><i class="bi bi-receipt me-2"></i>Booking Summary</h5>

                                        <div class="summary-row">
                                            <span>Room Type</span>
                                            <span class="value" id="sum-room">Deluxe Room</span>
                                        </div>
                                        <div class="summary-row">
                                            <span>Check-In</span>
                                            <span class="value" id="sum-checkin">—</span>
                                        </div>
                                        <div class="summary-row">
                                            <span>Check-Out</span>
                                            <span class="value" id="sum-checkout">—</span>
                                        </div>
                                        <div class="summary-row">
                                            <span>Nights</span>
                                            <span class="value" id="sum-nights">—</span>
                                        </div>
                                        <div class="summary-row">
                                            <span>Guests</span>
                                            <span class="value" id="sum-guests">2 Adults</span>
                                        </div>
                                        <div class="summary-row">
                                            <span>Room Rate</span>
                                            <span class="value" id="sum-rate">$170/night</span>
                                        </div>
                                        <div class="summary-row" id="sum-tax-row">
                                            <span>Taxes (10%)</span>
                                            <span class="value" id="sum-tax">—</span>
                                        </div>
                                        <div class="summary-row" id="sum-addon-row" style="display:none;">
                                            <span>Add-ons</span>
                                            <span class="value" id="sum-addons">$0</span>
                                        </div>

                                        <div class="total-row">
                                            <span>TOTAL</span>
                                            <span class="total-val" id="sum-total">—</span>
                                        </div>

                                        <div class="mt-4 text-center">
                                            <p class="small opacity-50 mb-1"><i
                                                    class="bi bi-shield-lock-fill text-warning me-1"></i> 256-bit
                                                Encrypted
                                                Payment</p>
                                            <p class="small opacity-50 mb-0"><i
                                                    class="bi bi-arrow-counterclockwise text-warning me-1"></i> Free
                                                cancellation up to 48hrs</p>
                                        </div>
                                    </div>
                                </div>

                            </div><!-- End .row -->
                        </div><!-- End .container -->

                        <%@ include file="footer.jsp" %>

                            <script
                                src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
                            <script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>

                            <script>
                                // ---- State ----
                                let selectedRoomId = null;
                                let selectedRoom = 'Loading...';
                                let selectedPrice = 0;
                                let nights = 0;
                                let finalTotalPrice = 0;
                                let allRooms = [];

                                // ---- Room Image Helper ----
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
                                    if (storedUrl && storedUrl.trim().startsWith('http')) return storedUrl;
                                    const t = (type || '').toLowerCase();
                                    if (t.includes('suite') || t.includes('penthouse')) return ROOM_PHOTOS[1];
                                    if (t.includes('deluxe') || t.includes('premium')) return ROOM_PHOTOS[0];
                                    if (t.includes('family')) return ROOM_PHOTOS[6];
                                    if (t.includes('twin')) return ROOM_PHOTOS[2];
                                    if (t.includes('ocean') || t.includes('sea') || t.includes('view')) return ROOM_PHOTOS[3];
                                    return ROOM_PHOTOS[index % ROOM_PHOTOS.length];
                                }




                                // ---- Flatpickr ----
                                const checkinPicker = flatpickr("#checkin", {
                                    minDate: "today",
                                    dateFormat: "d M Y",
                                    onChange: function (selected) {
                                        checkoutPicker.set("minDate", selected[0]);
                                        recalcTotal();
                                    }
                                });

                                const checkoutPicker = flatpickr("#checkout", {
                                    minDate: "today",
                                    dateFormat: "d M Y",
                                    onChange: function () {
                                        recalcTotal();
                                    }
                                });

                                // ---- Fetch Rooms API ----
                                document.addEventListener("DOMContentLoaded", () => {
                                    fetch('api/rooms')
                                        .then(res => res.json())
                                        .then(data => {
                                            allRooms = data;
                                            const container = document.getElementById('roomSelector');
                                            container.innerHTML = '';

                                            // Group rooms by type
                                            const roomTypes = {};
                                            data.forEach(room => {
                                                if (room.status === 'Available') {
                                                    if (!roomTypes[room.type]) {
                                                        roomTypes[room.type] = {
                                                            id: room.id,
                                                            type: room.type,
                                                            price: room.price,
                                                            imageUrl: room.imageUrl,
                                                            count: 0
                                                        };
                                                    }
                                                    roomTypes[room.type].count++;
                                                }
                                            });

                                            // See if user navigated from the 'BOOK NOW' button on rooms.jsp
                                            const urlParams = new URLSearchParams(window.location.search);
                                            const urlRoomId = parseInt(urlParams.get('room'));
                                            let firstType = null;

                                            Object.values(roomTypes).forEach((room, index) => {
                                                if (index === 0) firstType = room;
                                                const isSelected = (urlRoomId === room.id) || (!urlRoomId && index === 0);

                                                if (isSelected) {
                                                    selectedRoomId = room.id;
                                                    selectedRoom = room.type;
                                                    selectedPrice = room.price;
                                                    document.getElementById('sum-room').textContent = selectedRoom;
                                                    document.getElementById('sum-rate').textContent = '$' + selectedPrice + '/night';
                                                }

                                                const imgSrc = getRoomImage(room.type, room.imageUrl, index);

                                                container.innerHTML += `
                                            <div class="col-6 col-md-4">
                                                <div class="room-option ${isSelected ? 'selected' : ''}" 
                                                     onclick="selectRoom(this, ${room.id}, '${room.type}', ${room.price})"
                                                     id="room-div-${room.id}">
                                                    <img src="${imgSrc}"
                                                         alt="${room.type}"
                                                         onerror="this.onerror=null;this.src=ROOM_PHOTOS[${index} % ROOM_PHOTOS.length]">
                                                    <div class="room-name">${room.type}</div>
                                                    <div class="room-price">$${room.price} / night</div>
                                                    <div class="small opacity-50 text-center text-white mt-1">${room.count} available</div>
                                                </div>
                                            </div>
                                        `;
                                            });

                                            if (!Object.keys(roomTypes).length) {
                                                container.innerHTML = '<div class="col-12 text-center py-4 text-white-50">No rooms available for selection.</div>';
                                            }
                                            recalcTotal();
                                        })
                                        .catch(err => console.error("Error loading rooms:", err));
                                });

                                // ---- Room Selection ----
                                function selectRoom(el, id, name, price) {
                                    document.querySelectorAll('.room-option').forEach(r => r.classList.remove('selected'));
                                    el.classList.add('selected');
                                    selectedRoomId = id;
                                    selectedRoom = name;
                                    selectedPrice = price;
                                    document.getElementById('sum-room').textContent = name;
                                    document.getElementById('sum-rate').textContent = '$' + price + '/night';
                                    recalcTotal();
                                }

                                // ---- Recalculate Total ----
                                function recalcTotal() {
                                    const ci = checkinPicker.selectedDates[0];
                                    const co = checkoutPicker.selectedDates[0];

                                    // Nights
                                    if (ci && co && co > ci) {
                                        nights = Math.round((co - ci) / (1000 * 60 * 60 * 24));
                                    } else {
                                        nights = 0;
                                    }

                                    const rooms = parseInt(document.getElementById('roomCount').value) || 1;
                                    const adults = document.getElementById('adults').value;
                                    const children = document.getElementById('children').value;

                                    // Sidebar dates
                                    document.getElementById('sum-checkin').textContent = ci ? flatpickr.formatDate(ci, "d M Y") : "—";
                                    document.getElementById('sum-checkout').textContent = co ? flatpickr.formatDate(co, "d M Y") : "—";
                                    document.getElementById('sum-nights').textContent = nights > 0 ? nights + (nights === 1 ? ' night' : ' nights') : "—";
                                    document.getElementById('sum-guests').textContent = adults + ' Adult(s)' + (children > 0 ? ', ' + children + ' Child(ren)' : '');

                                    // Add-ons
                                    let addonTotal = 0;
                                    document.querySelectorAll('.addon-cb').forEach(cb => {
                                        if (cb.checked) addonTotal += parseInt(cb.value);
                                    });

                                    // Tax
                                    const base = selectedPrice * nights * rooms;
                                    const tax = Math.round(base * 0.10);
                                    const total = base + tax + addonTotal;

                                    document.getElementById('sum-tax').textContent = nights > 0 ? '$' + tax : '—';

                                    if (addonTotal > 0) {
                                        document.getElementById('sum-addon-row').style.display = 'flex';
                                        document.getElementById('sum-addons').textContent = '$' + addonTotal;
                                    } else {
                                        document.getElementById('sum-addon-row').style.display = 'none';
                                    }

                                    document.getElementById('sum-total').textContent = nights > 0 ? '$' + total : '—';
                                    finalTotalPrice = total;
                                }

                                // ---- Step Navigation ----
                                function goToStep(step) {
                                    if (step === 2) {
                                        // Validate step 1
                                        if (!checkinPicker.selectedDates.length || !checkoutPicker.selectedDates.length) {
                                            alert('Please select both check-in and check-out dates.');
                                            return;
                                        }
                                        if (nights <= 0) {
                                            alert('Check-out date must be after check-in date.');
                                            return;
                                        }
                                    }

                                    if (step === 3) {
                                        const first = document.getElementById('firstName').value.trim();
                                        const last = document.getElementById('lastName').value.trim();
                                        const email = document.getElementById('guestEmail').value.trim();
                                        const phone = document.getElementById('guestPhone').value.trim();

                                        if (!first || !last || !email || !phone) {
                                            alert('Please fill in all required guest details.');
                                            return;
                                        }

                                        // Populate confirmation view
                                        document.getElementById('conf-room').textContent = selectedRoom;
                                        document.getElementById('conf-dates').textContent =
                                            checkinPicker.selectedDates[0] ? flatpickr.formatDate(checkinPicker.selectedDates[0], "d M Y") : '—'
                                                + '  →  '
                                                + (checkoutPicker.selectedDates[0] ? flatpickr.formatDate(checkoutPicker.selectedDates[0], "d M Y") : '—');
                                        document.getElementById('conf-guests').textContent =
                                            document.getElementById('adults').value + ' Adult(s), ' +
                                            document.getElementById('children').value + ' Child(ren)';
                                        document.getElementById('conf-name').textContent = first + ' ' + last;
                                        document.getElementById('conf-email').textContent = email;
                                        document.getElementById('conf-phone').textContent = phone;

                                        // Add-ons in confirmation
                                        const addOnLabels = [];
                                        document.querySelectorAll('.addon-cb').forEach(cb => {
                                            if (cb.checked) addOnLabels.push(cb.closest('label').textContent.trim());
                                        });
                                        if (addOnLabels.length) {
                                            document.getElementById('conf-addons').textContent = addOnLabels.join(', ');
                                            document.getElementById('conf-addons-wrap').style.display = 'block';
                                        }
                                    }

                                    // Switch panels
                                    ['step1', 'step2', 'step3'].forEach(s => document.getElementById(s).style.display = 'none');
                                    document.getElementById('step' + step).style.display = 'block';

                                    // Update step tracker
                                    for (let i = 1; i <= 3; i++) {
                                        const circle = document.getElementById('circle' + i);
                                        const label = document.getElementById('label' + i);
                                        circle.classList.remove('active', 'done');
                                        label.classList.remove('active');
                                        if (i < step) { circle.classList.add('done'); circle.innerHTML = '<i class="bi bi-check-lg"></i>'; }
                                        else if (i === step) { circle.classList.add('active'); circle.textContent = i; label.classList.add('active'); }
                                        else { circle.textContent = i; }
                                    }
                                    for (let i = 1; i <= 2; i++) {
                                        const line = document.getElementById('line' + i);
                                        line.classList.toggle('done', i < step);
                                    }

                                    window.scrollTo({ top: 0, behavior: 'smooth' });
                                }
                                // ---- Payment radio toggle ----
                                document.querySelectorAll('input[name="payMethod"]').forEach(radio => {
                                    radio.addEventListener('change', function () {
                                        document.getElementById('cardFields').style.display =
                                            this.value === 'card' ? 'block' : 'none';
                                    });
                                });

                                // ---- Card number formatter ----
                                document.getElementById('cardNumber').addEventListener('input', function () {
                                    let v = this.value.replace(/\D/g, '').substring(0, 16);
                                    this.value = v.replace(/(.{4})/g, '$1  ').trim();
                                });

                                // ---- Expiry formatter ----
                                document.getElementById('expiry').addEventListener('input', function () {
                                    let v = this.value.replace(/\D/g, '').substring(0, 4);
                                    if (v.length >= 3) v = v.substring(0, 2) + ' / ' + v.substring(2);
                                    this.value = v;
                                });

                                // ---- Confirm Booking ----
                                function confirmBooking() {
                                    if (!document.getElementById('termsCheck').checked) {
                                        alert('Please accept the Terms & Conditions to proceed.');
                                        return;
                                    }

                                    if (!selectedRoomId) {
                                        alert('Room selection error. Please try again.');
                                        return;
                                    }

                                    const checkin = checkinPicker.selectedDates[0];
                                    const checkout = checkoutPicker.selectedDates[0];
                                    const first = document.getElementById('firstName').value.trim();
                                    const last = document.getElementById('lastName').value.trim();
                                    const email = document.getElementById('guestEmail').value.trim();
                                    const phone = document.getElementById('guestPhone').value.trim();

                                    const params = new URLSearchParams();
                                    params.append('action', 'add');
                                    params.append('roomId', selectedRoomId);
                                    params.append('guestName', first + ' ' + last);
                                    params.append('guestEmail', email);
                                    params.append('guestAddress', document.getElementById('guestAddress').value.trim());
                                    params.append('guestPhone', phone);
                                    params.append('checkIn', flatpickr.formatDate(checkin, "Y-m-d"));
                                    params.append('checkOut', flatpickr.formatDate(checkout, "Y-m-d"));
                                    params.append('totalPrice', finalTotalPrice);

                                    // Disable button to prevent double clicks
                                    const btn = event.currentTarget;
                                    const originalBtnHtml = btn.innerHTML;
                                    btn.innerHTML = '<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span> Processing...';
                                    btn.disabled = true;

                                    fetch('api/bookings', {
                                        method: 'POST',
                                        headers: {
                                            'Content-Type': 'application/x-www-form-urlencoded',
                                        },
                                        body: params.toString()
                                    })
                                        .then(res => res.json())
                                        .then(data => {
                                            if (data.success) {
                                                // Use reference from server
                                                document.getElementById('bookingRefDisplay').textContent = data.reservationNumber;

                                                // Show success
                                                ['step1', 'step2', 'step3'].forEach(s => document.getElementById(s).style.display = 'none');
                                                document.getElementById('stepSuccess').style.display = 'block';

                                                // Mark all steps done
                                                for (let i = 1; i <= 3; i++) {
                                                    const circle = document.getElementById('circle' + i);
                                                    const label = document.getElementById('label' + i);
                                                    circle.classList.remove('active');
                                                    circle.classList.add('done');
                                                    circle.innerHTML = '<i class="bi bi-check-lg"></i>';
                                                    label.classList.remove('active');
                                                }
                                                document.getElementById('line1').classList.add('done');
                                                document.getElementById('line2').classList.add('done');

                                                window.scrollTo({ top: 0, behavior: 'smooth' });
                                            } else {
                                                alert('Server failed to confirm booking: ' + (data.error || 'Unknown error'));
                                                btn.innerHTML = originalBtnHtml;
                                                btn.disabled = false;
                                            }
                                        })
                                        .catch(err => {
                                            console.error('Error confirming booking', err);
                                            alert('Network error confirming booking.');
                                            btn.innerHTML = originalBtnHtml;
                                            btn.disabled = false;
                                        });
                                }

                                // Initialize
                                recalcTotal();
                            </script>

                </body>

                </html>