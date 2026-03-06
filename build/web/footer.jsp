<%-- footer.jsp --%>

    <style>
        .main-footer {
            background: rgba(10, 10, 20, 0.95);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            color: rgba(255, 255, 255, 0.7);
            padding: 60px 0 20px;
            margin-top: auto;
            width: 100%;
        }

        .footer-brand {
            font-size: 1.8rem;
            font-weight: 800;
            color: white;
            letter-spacing: 2px;
            text-transform: uppercase;
            margin-bottom: 20px;
            display: inline-block;
        }

        .footer-brand span {
            color: #d4a017;
        }

        .footer-text {
            font-size: 0.9rem;
            line-height: 1.8;
            margin-bottom: 25px;
            max-width: 300px;
        }

        .footer-socials {
            display: flex;
            gap: 15px;
        }

        .social-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.1rem;
            transition: all 0.3s ease;
            text-decoration: none;
        }

        .social-icon:hover {
            background: #d4a017;
            border-color: #d4a017;
            color: white;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(212, 160, 23, 0.4);
        }

        .footer-title {
            color: white;
            font-weight: 700;
            font-size: 1.1rem;
            margin-bottom: 25px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .footer-links {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .footer-links li {
            margin-bottom: 12px;
        }

        .footer-links a {
            color: rgba(255, 255, 255, 0.7);
            text-decoration: none;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
        }

        .footer-links a i {
            font-size: 0.7rem;
            color: #d4a017;
            margin-right: 8px;
            opacity: 0;
            transform: translateX(-10px);
            transition: all 0.3s ease;
        }

        .footer-links a:hover {
            color: #d4a017;
            transform: translateX(5px);
        }

        .footer-links a:hover i {
            opacity: 1;
            transform: translateX(0);
        }

        .footer-contact li {
            display: flex;
            align-items: flex-start;
            gap: 15px;
            margin-bottom: 15px;
            font-size: 0.95rem;
        }

        .footer-contact i {
            color: #d4a017;
            font-size: 1.2rem;
            margin-top: 2px;
        }

        .footer-bottom {
            margin-top: 50px;
            padding-top: 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.05);
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 0.85rem;
            flex-wrap: wrap;
            gap: 15px;
        }

        .footer-bottom-links {
            display: flex;
            gap: 20px;
        }

        .footer-bottom-links a {
            color: rgba(255, 255, 255, 0.6);
            text-decoration: none;
            transition: color 0.3s;
        }

        .footer-bottom-links a:hover {
            color: white;
        }

        @media (max-width: 768px) {
            .footer-bottom {
                flex-direction: column;
                text-align: center;
            }
        }
    </style>

    <footer class="main-footer">
        <div class="container">
            <div class="row g-5">

                <div class="col-lg-4 col-md-6">
                    <a href="home.jsp" class="text-decoration-none">
                        <div class="footer-brand">OceanView<span>Resort</span></div>
                    </a>
                    <p class="footer-text">
                        Experience unparalleled luxury and breathtaking ocean views at Sri Lanka's finest coastal
                        retreat.
                        Your perfect getaway begins here.
                    </p>
                    <div class="footer-socials">
                        <a href="#" class="social-icon"><i class="bi bi-facebook"></i></a>
                        <a href="#" class="social-icon"><i class="bi bi-instagram"></i></a>
                        <a href="#" class="social-icon"><i class="bi bi-twitter-x"></i></a>
                        <a href="#" class="social-icon"><i class="bi bi-youtube"></i></a>
                    </div>
                </div>

                <div class="col-lg-2 col-md-6">
                    <h4 class="footer-title">Quick Links</h4>
                    <ul class="footer-links">
                        <li><a href="home.jsp"><i class="bi bi-chevron-right"></i> Home</a></li>
                        <li><a href="rooms.jsp"><i class="bi bi-chevron-right"></i> Our Rooms</a></li>
                        <li><a href="booking.jsp"><i class="bi bi-chevron-right"></i> Book a Stay</a></li>
                        <li><a href="#"><i class="bi bi-chevron-right"></i> Amenities</a></li>
                        <li><a href="#"><i class="bi bi-chevron-right"></i> Gallery</a></li>
                    </ul>
                </div>

                <div class="col-lg-3 col-md-6">
                    <h4 class="footer-title">Support</h4>
                    <ul class="footer-links">
                        <li><a href="#"><i class="bi bi-chevron-right"></i> FAQ</a></li>
                        <li><a href="#"><i class="bi bi-chevron-right"></i> Contact Us</a></li>
                        <li><a href="admin.jsp"><i class="bi bi-chevron-right"></i> Admin Login</a></li>
                        <li><a href="login.jsp"><i class="bi bi-chevron-right"></i> Guest Portal</a></li>
                    </ul>
                </div>

                <div class="col-lg-3 col-md-6">
                    <h4 class="footer-title">Contact Us</h4>
                    <ul class="footer-contact list-unstyled">
                        <li>
                            <i class="bi bi-geo-alt-fill"></i>
                            <span>123 Ocean Drive, Galle<br>Sri Lanka 80000</span>
                        </li>
                        <li>
                            <i class="bi bi-telephone-fill"></i>
                            <span>+94 77 123 4567<br>+94 91 234 5678</span>
                        </li>
                        <li>
                            <i class="bi bi-envelope-fill"></i>
                            <span>reservations@oceanviewresort.com<br>info@oceanviewresort.com</span>
                        </li>
                    </ul>
                </div>

            </div>

            <div class="footer-bottom">
                <div>&copy; 2026 Ocean View Resort &amp; Spa. All Rights Reserved.</div>
                <div class="footer-bottom-links">
                    <a href="#">Privacy Policy</a>
                    <a href="#">Terms of Service</a>
                    <a href="#">Cookie Policy</a>
                </div>
            </div>
        </div>
    </footer>