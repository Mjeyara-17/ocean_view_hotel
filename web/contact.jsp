<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Contact Us | Ocean View Resort</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

        <style>
            :root {
                --primary-gold: #d4a017;
                --light-blue: #70d1f4;
            }

            /* 🌌 BACKGROUND SETUP */
            body {
                margin: 0;
                font-family: 'Segoe UI', sans-serif;
                background: url('images/bg.jpg') no-repeat center center fixed;
                background-size: cover;
                color: #fff;
                padding-top: 60px;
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

            /* 🏞 HERO BANNER */
            .hero-banner {
                height: 30vh;
                display: flex;
                align-items: center;
                justify-content: center;
                text-align: center;
            }

            .hero-banner h1 {
                font-family: 'Playfair Display', serif;
                font-size: 3rem;
                font-weight: bold;
                text-transform: uppercase;
                letter-spacing: 4px;
            }

            /* 💎 GLASS CARD */
            .glass-card {
                background: rgba(255, 255, 255, 0.08);
                backdrop-filter: blur(15px);
                -webkit-backdrop-filter: blur(15px);
                border-radius: 20px;
                padding: 40px;
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
                border: 1px solid rgba(255, 255, 255, 0.15);
            }

            .glass-card h3 {
                color: var(--primary-gold);
                font-weight: bold;
                margin-bottom: 20px;
            }

            /* FORM STYLING */
            .form-control {
                background: rgba(255, 255, 255, 0.1);
                border: 1px solid rgba(255, 255, 255, 0.2);
                color: white !important;
                border-radius: 10px;
            }

            .form-control:focus {
                background: rgba(255, 255, 255, 0.2);
                border-color: var(--primary-gold);
                box-shadow: none;
            }

            .form-floating label {
                color: rgba(255, 255, 255, 0.7);
            }

            .form-floating>.form-control:focus~label,
            .form-floating>.form-control:not(:placeholder-shown)~label {
                color: var(--primary-gold);
            }

            .btn-gold {
                background-color: var(--primary-gold);
                border: none;
                font-weight: bold;
                color: white;
                padding: 12px;
                transition: 0.3s;
            }

            .btn-gold:hover {
                background-color: #b88a12;
                transform: translateY(-2px);
            }

            /* SOCIAL ICONS */
            .social-icons a {
                color: var(--primary-gold);
                margin-right: 20px;
                font-size: 1.5rem;
                transition: 0.3s;
            }

            .social-icons a:hover {
                color: white;
                transform: scale(1.2);
            }

            /* GOOGLE MAP */
            .map-container {
                width: 100%;
                height: 350px;
                border-radius: 20px;
                overflow: hidden;
                border: 1px solid rgba(255, 255, 255, 0.1);
            }

            footer {
                background: rgba(0, 0, 0, 0.8);
                padding: 60px 0 30px;
                margin-top: 80px;
            }
        </style>
    </head>

    <body>

        <%@ include file="navbar.jsp" %>

            <div class="hero-banner">
                <div>
                    <h6 class="text-uppercase tracking-widest text-warning mb-2">Connect With Us</h6>
                    <h1>Contact Us</h1>
                </div>
            </div>

            <div class="container pb-5">
                <div class="row g-5">

                    <div class="col-lg-5">
                        <div class="glass-card h-100">
                            <h3>Get in Touch</h3>
                            <p class="opacity-75 mb-4">Have questions about our luxury suites or services? We're here to
                                help you 24/7.</p>

                            <div class="d-flex mb-4">
                                <i class="bi bi-geo-alt-fill text-warning me-3 fs-4"></i>
                                <p><strong>Location:</strong><br>
                                    No 123, Galle Road, Colombo 03, Sri Lanka</p>
                            </div>

                            <div class="d-flex mb-4">
                                <i class="bi bi-envelope-paper-fill text-warning me-3 fs-4"></i>
                                <p><strong>Email:</strong><br>
                                    reservations@ceyloncove.com</p>
                            </div>

                            <div class="d-flex mb-4">
                                <i class="bi bi-telephone-outbound-fill text-warning me-3 fs-4"></i>
                                <p><strong>Direct Line:</strong><br>
                                    +94 11 234 5678</p>
                            </div>

                            <div class="social-icons mt-4">
                                <a href="#"><i class="bi bi-facebook"></i></a>
                                <a href="#"><i class="bi bi-instagram"></i></a>
                                <a href="#"><i class="bi bi-linkedin"></i></a>
                                <a href="https://wa.me/94112345678" target="_blank"><i class="bi bi-whatsapp"></i></a>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-7">
                        <div class="glass-card">
                            <h3>Send a Message</h3>
                            <form action="ContactServlet" method="post">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <div class="form-floating">
                                            <input type="text" class="form-control" name="name" placeholder="Full Name"
                                                required>
                                            <label>Full Name</label>
                                        </div>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <div class="form-floating">
                                            <input type="email" class="form-control" name="email" placeholder="Email"
                                                required>
                                            <label>Email Address</label>
                                        </div>
                                    </div>
                                </div>
                                <div class="form-floating mb-3">
                                    <input type="text" class="form-control" name="subject" placeholder="Subject"
                                        required>
                                    <label>Subject</label>
                                </div>
                                <div class="form-floating mb-4">
                                    <textarea class="form-control" name="message" placeholder="Your Message"
                                        style="height:150px" required></textarea>
                                    <label>Your Message</label>
                                </div>
                                <button type="submit" class="btn btn-gold w-100 rounded-pill shadow">
                                    <i class="bi bi-send-fill me-2"></i> SEND MESSAGE
                                </button>
                            </form>
                        </div>
                    </div>
                </div>

                <div class="map-container mt-5">
                    <iframe
                        src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3960.7985117476563!2d79.8482!3d6.9147!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x0!2zNsKwNTQnNTIuOSJOIDc5wrA1MCc1My41IkU!5e0!3m2!1sen!2slk!4v1700000000000!5m2!1sen!2slk"
                        width="100%" height="100%" style="border:0;" allowfullscreen="" loading="lazy"></iframe>
                </div>
            </div>

            <%@ include file="footer.jsp" %>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>