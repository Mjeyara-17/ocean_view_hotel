<%-- navbar.jsp --%>
    <% String loggedUser=(String) session.getAttribute("username"); String guestName=(String)
        session.getAttribute("guestName"); String userRole=(String) session.getAttribute("role"); String
        profilePic=(String) session.getAttribute("profilePic"); String displayUser=(loggedUser !=null) ? loggedUser :
        guestName; char initial=(displayUser !=null && !displayUser.isEmpty()) ? displayUser.charAt(0) : 'U' ; if
        (userRole==null) userRole="Guest" ; boolean isGuest=(guestName !=null && loggedUser==null); %>

        <style>
            /* GLASS BLUR NAVBAR */
            nav {
                position: fixed;
                top: 0;
                width: 100%;
                z-index: 999;
                display: flex;
                justify-content: space-between;
                align-items: flex-end;
                padding: 10px 50px;
                background: rgba(255, 255, 255, 0.15);
                backdrop-filter: blur(10px);
                -webkit-backdrop-filter: blur(10px);
                box-shadow: 0 4px 30px rgba(0, 0, 0, 0.1);
            }

            nav .logo {
                color: white;
                font-size: 20px;
                font-weight: bold;
                text-transform: uppercase;
                letter-spacing: 1px;
            }

            nav .nav-links {
                display: flex;
                gap: 30px;
                align-items: center;
                margin-bottom: 5px;
            }

            nav .nav-links a {
                color: white;
                text-decoration: none;
                font-size: 16px;
                position: relative;
                transition: 0.3s;
            }

            nav .nav-links a:hover,
            nav .nav-links a.active {
                color: #f39c12;
            }

            nav .nav-links a.active::after {
                content: '';
                position: absolute;
                width: 100%;
                height: 2px;
                background: #f39c12;
                bottom: -5px;
                left: 0;
            }

            .user-menu {
                position: relative;
                display: inline-block;
            }

            .user-trigger {
                display: flex;
                align-items: center;
                cursor: pointer;
                user-select: none;
            }

            .user-avatar {
                width: 40px;
                height: 40px;
                border-radius: 50%;
                background: linear-gradient(135deg, #d4a017, #f39c12);
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 17px;
                font-weight: 700;
                color: white;
                text-transform: uppercase;
                box-shadow: 0 2px 10px rgba(212, 160, 23, 0.5);
                overflow: hidden;
                border: 2px solid rgba(255, 255, 255, 0.6);
                transition: box-shadow 0.2s;
            }

            .user-menu:hover .user-avatar {
                box-shadow: 0 4px 16px rgba(212, 160, 23, 0.7);
            }

            .user-avatar img {
                width: 100%;
                height: 100%;
                object-fit: cover;
                border-radius: 50%;
            }

            .dropdown-panel {
                display: none;
                position: absolute;
                right: 0;
                top: calc(100% + 10px);
                background: #ffffff;
                border-radius: 14px;
                min-width: 185px;
                box-shadow: 0 8px 30px rgba(0, 0, 0, 0.18);
                overflow: hidden;
                animation: dropIn 0.2s ease;
                z-index: 1000;
            }

            @keyframes dropIn {
                from {
                    opacity: 0;
                    transform: translateY(-6px);
                }

                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .user-menu:hover .dropdown-panel {
                display: block;
            }

            .dp-avatar-top {
                display: flex;
                justify-content: center;
                padding: 18px 0 14px;
                background: #fff;
            }

            .dp-avatar-circle {
                width: 62px;
                height: 62px;
                border-radius: 50%;
                background: linear-gradient(135deg, #d4a017, #f39c12);
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 26px;
                font-weight: 700;
                color: white;
                text-transform: uppercase;
                overflow: hidden;
                box-shadow: 0 3px 12px rgba(212, 160, 23, 0.4);
                border: 3px solid #f0f0f0;
            }

            .dp-avatar-circle img {
                width: 100%;
                height: 100%;
                object-fit: cover;
                border-radius: 50%;
            }

            .dp-divider {
                height: 1px;
                background: #ebebeb;
                margin: 0;
            }

            .dp-item {
                display: flex;
                align-items: center;
                gap: 12px;
                padding: 13px 20px;
                color: #333333 !important;
                text-decoration: none !important;
                font-size: 14px !important;
                font-weight: 500;
                transition: background 0.15s;
                cursor: pointer;
                background: #fff;
            }

            .dp-item:hover {
                background: #f5f5f5;
                color: #111 !important;
            }

            .dp-item .dp-icon {
                font-size: 16px;
                width: 20px;
                text-align: center;
                color: #555;
                flex-shrink: 0;
            }

            .dp-item.logout {
                color: #e74c3c !important;
            }

            .dp-item.logout .dp-icon {
                color: #e74c3c;
            }

            .dp-item.logout:hover {
                background: #fff5f5;
            }
        </style>

        <nav>
            <div class="logo">Ocean View Resort</div>
            <div class="nav-links">
                <a href="home.jsp" class="active">Home</a>
                <a href="rooms.jsp">Rooms</a>
                <a href="contact.jsp">Contact</a>
                <a href="booking.jsp" id="bookingNavBtn"
                    style="background:#d4a017; color:white; padding:7px 18px; border-radius:50px; font-weight:600; letter-spacing:0.5px;"
                    onclick="checkLoginBeforeBooking(event)">
                    Booking
                </a>

                <% if (displayUser !=null) { %>
                    <div class="user-menu">
                        <div class="user-trigger">
                            <div class="user-avatar">
                                <% if (profilePic !=null && !profilePic.isEmpty()) { %>
                                    <img src="<%= profilePic %>" alt="Profile">
                                    <% } else { %>
                                        <%= initial %>
                                            <% } %>
                            </div>
                        </div>

                        <div class="dropdown-panel">
                            <div class="dp-avatar-top">
                                <div class="dp-avatar-circle">
                                    <% if (profilePic !=null && !profilePic.isEmpty()) { %>
                                        <img src="<%= profilePic %>" alt="Profile">
                                        <% } else { %>
                                            <%= initial %>
                                                <% } %>
                                </div>
                                <p style="margin:6px 0 0; font-size:13px; color:#555; font-weight:600;">
                                    <%= displayUser %>
                                </p>
                                <p style="margin:0; font-size:11px; color:#aaa;">
                                    <%= userRole %>
                                </p>
                            </div>

                            <div class="dp-divider"></div>

                            <% if (!isGuest) { %>
                                <a href="profile.jsp" class="dp-item">
                                    <span class="dp-icon"><i class="bi bi-person-circle"></i></span> Account
                                </a>
                                <div class="dp-divider"></div>
                                <a href="settings.jsp" class="dp-item">
                                    <span class="dp-icon"><i class="bi bi-gear"></i></span> Settings
                                </a>
                                <div class="dp-divider"></div>
                                <% } %>

                                    <a href="booking.jsp" class="dp-item">
                                        <span class="dp-icon"><i class="bi bi-calendar-check"></i></span> My Bookings
                                    </a>

                                    <div class="dp-divider"></div>

                                    <a href="LogoutServlet" class="dp-item logout">
                                        <span class="dp-icon"><i class="bi bi-box-arrow-right"></i></span> Log Out
                                    </a>
                        </div>
                    </div>
                    <% } else { %>
                        <a href="login.jsp">Login</a>
                        <% } %>
            </div>
        </nav>

        <script>
            function checkLoginBeforeBooking(e) {
                var isLoggedIn = <%= (displayUser != null) %>;
                if (!isLoggedIn) {
                    e.preventDefault();
                    window.location.href = 'login.jsp';
                }
            }
        </script>