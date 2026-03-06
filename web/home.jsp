<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Ocean View Resort | Beachside Hotel Management</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

        <style>
            /* 🌌 FULL PAGE BACKGROUND */
            body {
                margin: 0;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background: url('images/bg.jpg') no-repeat center center fixed;
                background-size: cover;
                color: white;
                padding-top: 60px;
                position: relative;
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
                backdrop-filter: blur(6px);
                -webkit-backdrop-filter: blur(6px);
                background-color: rgba(0, 0, 0, 0.3);
                z-index: -1;
            }

            /* HERO SECTION */
            .hero {
                height: 60vh;
                display: flex;
                align-items: center;
                justify-content: center;
                text-align: center;
            }

            /* COMPACT STATS CARDS */
            .stat-card {
                background: rgba(255, 255, 255, 0.95);
                border-radius: 15px;
                padding: 15px 10px;
                transition: transform 0.3s ease;
                max-width: 280px;
                margin: auto;
            }

            .stat-card:hover {
                transform: translateY(-5px);
            }

            .badge-custom {
                background-color: #fef3c7;
                color: #d97706;
                font-size: 0.65rem;
                text-transform: uppercase;
                padding: 4px 12px;
                border-radius: 50px;
                font-weight: 600;
                display: inline-block;
            }

            /* BUTTONS */
            .btn-invest {
                background-color: #d4a017;
                color: white;
                border: none;
                padding: 10px 25px;
                border-radius: 50px;
                font-weight: 600;
                display: inline-flex;
                align-items: center;
                gap: 10px;
                text-decoration: none;
            }

            .btn-invest:hover {
                background-color: #b88a14;
                color: white;
            }

            /* AVATARS */
            .avatar-stack img {
                width: 38px;
                height: 38px;
                border: 2px solid #1a1a1a;
                margin-left: -10px;
                object-fit: cover;
            }

            .avatar-stack img:first-child {
                margin-left: 0;
            }

            /* IMAGES */
            .image-container {
                max-width: 85%;
            }

            .img-left {
                margin-right: auto;
                margin-left: 0;
            }

            .img-right {
                margin-left: auto;
                margin-right: 0;
            }

            .rounded-image {
                border-radius: 25px;
                box-shadow: 0 15px 30px rgba(0, 0, 0, 0.4);
                width: 100%;
                height: auto;
                object-fit: cover;
            }

            /* 🍷 GLASS PANEL SECTION (Owners & Partners) */
            .glass-panel {
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(15px);
                -webkit-backdrop-filter: blur(15px);
                border: 1px solid rgba(255, 255, 255, 0.2);
                border-radius: 50px;
                padding: 80px 40px;
                margin-top: 50px;
            }

            .owner-card {
                background: white;
                border-radius: 25px;
                padding: 40px 25px;
                color: #2D2D2D;
                height: 100%;
                transition: all 0.3s ease;
                border: none;
            }

            .owner-card:hover {
                transform: translateY(-10px);
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
            }

            .owner-img {
                width: 130px;
                height: 130px;
                border-radius: 50%;
                object-fit: cover;
                border: 4px solid #f8f9fa;
                margin-bottom: 20px;
            }

            .owner-name {
                font-weight: 700;
                margin-bottom: 5px;
                font-size: 1.25rem;
                color: #1a1a1a;
            }

            .owner-text {
                font-size: 0.95rem;
                line-height: 1.6;
                color: #555;
                font-style: italic;
            }

            /* SECTION SPACING */
            .section-padding {
                padding: 80px 0;
            }

            /* TESTIMONIALS */
            .review-card {
                background: rgba(255, 255, 255, 0.07);
                backdrop-filter: blur(10px);
                -webkit-backdrop-filter: blur(10px);
                border: 1px solid rgba(255, 255, 255, 0.15);
                border-radius: 20px;
                padding: 30px;
                transition: transform 0.3s ease, box-shadow 0.3s ease;
            }

            .review-card:hover {
                transform: translateY(-8px);
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
            }

            .star-rating {
                color: #d4a017;
                font-size: 1rem;
            }

            .reviewer-img {
                width: 52px;
                height: 52px;
                border-radius: 50%;
                object-fit: cover;
                border: 2px solid #d4a017;
            }

            /* CTA BANNER */
            .cta-banner {
                background: linear-gradient(135deg, rgba(212, 160, 23, 0.25), rgba(112, 209, 244, 0.15));
                backdrop-filter: blur(15px);
                -webkit-backdrop-filter: blur(15px);
                border: 1px solid rgba(255, 255, 255, 0.2);
                border-radius: 30px;
                padding: 70px 40px;
                text-align: center;
                margin: 40px 0 80px;
            }

            .cta-banner h2 {
                font-size: 2.4rem;
                font-weight: 700;
            }

            /* SCROLL ANIMATION */
            .fade-in {
                opacity: 0;
                transform: translateY(40px);
                transition: opacity 0.7s ease, transform 0.7s ease;
            }

            .fade-in.visible {
                opacity: 1;
                transform: translateY(0);
            }

            @media (max-width: 768px) {
                .hero {
                    height: 40vh;
                }

                .image-container {
                    max-width: 100% !important;
                    margin: auto !important;
                }

                .glass-panel {
                    padding: 40px 20px;
                    border-radius: 30px;
                }

                .cta-banner h2 {
                    font-size: 1.7rem;
                }
            }
        </style>
    </head>

    <body>

        <%@ include file="navbar.jsp" %>

            <section class="hero container">
                <div class="hero-content">
                    <span class="text-uppercase fw-bold small tracking-widest text-warning">Premier Island
                        Retreat</span>
                    <h1 class="display-4 fw-bold mt-2">Discover Paradise at Ocean View Resort</h1>
                    <p class="mt-3 mx-auto opacity-75" style="max-width: 600px;">
                        Where heritage meets modern luxury. Experience a sanctuary of peace and breathtaking coastal
                        views.
                    </p>
                    <a href="rooms.jsp" class="btn btn-outline-light mt-3 px-4 py-2 rounded-pill small">Explore Our
                        Rooms</a>
                </div>
            </section>

            <div class="container pb-5" id="about">
                <div class="row g-3 mb-5 text-center justify-content-center">
                    <div class="col-6 col-md-3">
                        <div class="stat-card shadow-sm">
                            <span class="badge-custom" style="text-transform: lowercase;">established</span>
                            <h3 class="fw-bold text-dark mb-0 mt-1">1972</h3>
                            <p class="text-muted extra-small mb-0" style="font-size: 0.7rem;">Legacy of Excellence</p>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="stat-card shadow-sm">
                            <span class="badge-custom" style="text-transform: lowercase;">experience</span>
                            <h3 class="fw-bold text-dark mb-0 mt-1">5-Star</h3>
                            <p class="text-muted extra-small mb-0" style="font-size: 0.7rem;">Global Rating</p>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="stat-card shadow-sm">
                            <span class="badge-custom" style="text-transform: lowercase;">amenities</span>
                            <h3 class="fw-bold text-dark mb-0 mt-1">40 +</h3>
                            <p class="text-muted extra-small mb-0" style="font-size: 0.7rem;">Guest Services</p>
                        </div>
                    </div>
                </div>

                <div class="row align-items-center mt-4 section-padding">
                    <div class="col-lg-6 pe-lg-5">
                        <h2 class="fw-bold mb-3">About Ocean View Resort</h2>
                        <p class="text-light opacity-75 small mb-3">
                            Ocean View Resort is more than just a stay—it's a journey into the heart of tropical luxury
                            and
                            island hospitality in the historic city of Galle.
                        </p>
                        <p class="text-light opacity-50 extra-small mb-3" style="font-size: 0.85rem;">
                            Managed by a team of world-class hoteliers, we specialize in creating seamless experiences
                            that blend traditional Sri Lankan warmth with international standards.
                        </p>

                        <a href="contact.jsp" class="btn btn-invest mt-2">
                            <i class="bi bi-calendar-check fs-6"></i> Book Now
                        </a>

                        <div class="mt-4 d-flex align-items-center">
                            <div class="avatar-stack d-flex">
                                <img src="https://i.pravatar.cc/100?u=11" class="rounded-circle" alt="T1">
                                <img src="https://i.pravatar.cc/100?u=12" class="rounded-circle" alt="T2">
                                <img src="https://i.pravatar.cc/100?u=13" class="rounded-circle" alt="T3">
                            </div>
                            <div class="ms-3">
                                <h6 class="mb-0 fw-bold small">Dedicated Team of 3,000+</h6>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-6 mt-5 mt-lg-0 text-center text-lg-end">
                        <div class="image-container img-right">
                            <img src="images/first.jpg" alt="Ocean View Resort" class="rounded-image">
                        </div>
                    </div>
                </div>
            </div>

            <div class="container section-padding">
                <div class="row align-items-center">
                    <div class="col-lg-6 mb-5 mb-lg-0 text-center text-lg-start">
                        <div class="image-container img-left">
                            <img src="https://images.unsplash.com/photo-1590490360182-c33d57733427?w=800"
                                alt="Premium Room" class="rounded-image">
                        </div>
                    </div>

                    <div class="col-lg-6 ps-lg-5">
                        <span class="text-uppercase fw-bold small tracking-widest text-warning">Exquisite Comfort</span>
                        <h2 class="fw-bold mb-3">Our Premium Signature Suites</h2>
                        <p class="text-light opacity-75 small mb-3">
                            Our Premium Suites carry a legacy dating back to the late 1970s. Originally carved from
                            local teakwood and granite, these rooms have hosted icons seeking the ultimate coastal
                            escape.
                        </p>
                        <div class="row g-3 mb-4">
                            <div class="col-6">
                                <div class="d-flex align-items-center gap-2">
                                    <i class="bi bi-water text-warning"></i>
                                    <span class="small opacity-75">Ocean Terrace</span>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="d-flex align-items-center gap-2">
                                    <i class="bi bi-person-check text-warning"></i>
                                    <span class="small opacity-75">Private Butler</span>
                                </div>
                            </div>
                        </div>
                        <a href="rooms.jsp" class="btn btn-outline-warning rounded-pill px-4 py-2 small">Explore the
                            Suites</a>
                    </div>
                </div>
            </div>

            <div class="container section-padding">
                <div class="glass-panel text-center">
                    <span class="text-uppercase fw-bold small tracking-widest text-warning">The Visionaries</span>
                    <h2 class="fw-bold mb-5 text-white">Our Hotel Owners & Partners</h2>

                    <div class="row g-4 px-md-4">
                        <div class="col-md-4">
                            <div class="owner-card shadow">
                                <img src="https://images.unsplash.com/photo-1560250097-0b93528c311a?w=400"
                                    class="owner-img" alt="CEO">
                                <h4 class="owner-name">Arjun Ratnayake</h4>
                                <span class="badge-custom mb-3">Founder & CEO</span>
                                <p class="owner-text">
                                    "Building Ceylon Cove was about more than luxury; it was about creating a legacy for
                                    Sri Lankan hospitality."
                                </p>
                                <div class="mt-3">
                                    <a href="#" class="text-muted me-2"><i class="bi bi-linkedin fs-5"></i></a>
                                    <a href="#" class="text-muted"><i class="bi bi-twitter-x fs-5"></i></a>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-4">
                            <div class="owner-card shadow">
                                <img src="https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=400"
                                    class="owner-img" alt="Director">
                                <h4 class="owner-name">Elena Silva</h4>
                                <span class="badge-custom mb-3">Managing Director</span>
                                <p class="owner-text">
                                    "Our focus is on the guest experience. We ensure every stay is a perfect blend of
                                    comfort and island charm."
                                </p>
                                <div class="mt-3">
                                    <a href="#" class="text-muted me-2"><i class="bi bi-linkedin fs-5"></i></a>
                                    <a href="#" class="text-muted"><i class="bi bi-instagram fs-5"></i></a>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-4">
                            <div class="owner-card shadow">
                                <img src="https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400"
                                    class="owner-img" alt="Partner">
                                <h4 class="owner-name">Marcus Thorne</h4>
                                <span class="badge-custom mb-3">Strategic Partner</span>
                                <p class="owner-text">
                                    "Partnering with this team allows us to set new global standards in coastal resort
                                    management and sustainability."
                                </p>
                                <div class="mt-3">
                                    <a href="#" class="text-muted me-2"><i class="bi bi-linkedin fs-5"></i></a>
                                    <a href="#" class="text-muted"><i class="bi bi-globe fs-5"></i></a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <section class="container section-padding" id="services">
                <div class="px-4">
                    <h2 class="fw-bold mb-5 text-warning" style="border-left: 4px solid #d4a017; padding-left: 15px;">
                        Our Services & Facilities</h2>

                    <div class="row align-items-center mb-5">
                        <div class="col-md-6 pe-md-5">
                            <h3 class="fw-bold mb-3 text-white">🍽 Restaurant & Cafe</h3>
                            <p class="text-light opacity-75" style="line-height: 1.8;">
                                Experience world-class dining with our blend of local and international cuisine.
                                Our chefs prepare every meal to perfection in a stunning, luxury atmosphere.
                            </p>
                        </div>
                        <div class="col-md-6">
                            <img src="https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800"
                                class="img-fluid shadow-lg"
                                style="border-radius: 25px; border: 1px solid rgba(255,255,255,0.1);" alt="Restaurant">
                        </div>
                    </div>

                    <div class="row align-items-center mb-5 flex-md-row-reverse">
                        <div class="col-md-6 ps-md-5">
                            <h3 class="fw-bold mb-3 text-white">🏊 Swimming Pool</h3>
                            <p class="text-light opacity-75" style="line-height: 1.8;">
                                Relax in our crystal-clear infinity pool. Surrounded by lush greenery, it offers
                                the perfect escape for a refreshing swim or a peaceful afternoon under the sun.
                            </p>
                        </div>
                        <div class="col-md-6">
                            <img src="https://images.unsplash.com/photo-1576013551627-0cc20b96c2a7?w=800"
                                class="img-fluid shadow-lg"
                                style="border-radius: 25px; border: 1px solid rgba(255,255,255,0.1);" alt="Pool">
                        </div>
                    </div>

                    <div class="row align-items-center mb-5">
                        <div class="col-md-6 pe-md-5">
                            <h3 class="fw-bold mb-3 text-white">💪 Gym & 🧖 Spa</h3>
                            <p class="text-light opacity-75" style="line-height: 1.8;">
                                Stay fit in our state-of-the-art fitness center or rejuvenate your senses in our
                                luxury spa featuring traditional herbal treatments and modern therapy.
                            </p>
                        </div>
                        <div class="col-md-6">
                            <img src="https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=800"
                                class="img-fluid shadow-lg"
                                style="border-radius: 25px; border: 1px solid rgba(255,255,255,0.1);" alt="Gym and Spa">
                        </div>
                    </div>

                    <div class="row g-4 mt-4">
                        <div class="col-md-4">
                            <div class="p-4 text-center"
                                style="background: rgba(255, 255, 255, 0.05); backdrop-filter: blur(10px); border-radius: 20px; border: 1px solid rgba(255,255,255,0.1);">
                                <h4 class="text-white mb-2">🍸 Bar</h4>
                                <p class="small text-warning mb-0">Premium Sunset Cocktails</p>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="p-4 text-center"
                                style="background: rgba(255, 255, 255, 0.05); backdrop-filter: blur(10px); border-radius: 20px; border: 1px solid rgba(255,255,255,0.1);">
                                <h4 class="text-white mb-2">📶 Free WiFi</h4>
                                <p class="small text-warning mb-0">High-Speed Connectivity</p>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="p-4 text-center"
                                style="background: rgba(255, 255, 255, 0.05); backdrop-filter: blur(10px); border-radius: 20px; border: 1px solid rgba(255,255,255,0.1);">
                                <h4 class="text-white mb-2">🚗 Parking</h4>
                                <p class="small text-warning mb-0">24/7 Secure Valet</p>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- TESTIMONIALS SECTION -->
            <section class="container section-padding fade-in" id="testimonials">
                <div class="text-center mb-5">
                    <span class="text-uppercase fw-bold small text-warning">Guest Reviews</span>
                    <h2 class="fw-bold mt-2">What Our Guests Say</h2>
                </div>
                <div class="row g-4">
                    <div class="col-md-4">
                        <div class="review-card h-100">
                            <div class="star-rating mb-3">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
                            <p class="opacity-75 small" style="line-height:1.8;font-style:italic;">
                                "An absolutely magical stay. The ocean view from our suite was breathtaking, and the
                                staff went beyond every expectation. Ceylon Cove is truly paradise."
                            </p>
                            <div class="d-flex align-items-center mt-4">
                                <img src="https://i.pravatar.cc/100?u=21" class="reviewer-img me-3" alt="Sophie">
                                <div>
                                    <h6 class="mb-0 fw-bold">Sophie Laurent</h6>
                                    <small class="text-warning">France &middot; May 2025</small>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="review-card h-100">
                            <div class="star-rating mb-3">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
                            <p class="opacity-75 small" style="line-height:1.8;font-style:italic;">
                                "From the moment we arrived, we felt like royalty. The spa treatments were world-class,
                                and the dinner at the restaurant was one of the best meals of my life."
                            </p>
                            <div class="d-flex align-items-center mt-4">
                                <img src="https://i.pravatar.cc/100?u=22" class="reviewer-img me-3" alt="James">
                                <div>
                                    <h6 class="mb-0 fw-bold">James &amp; Amara Chen</h6>
                                    <small class="text-warning">Singapore &middot; Jan 2025</small>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="review-card h-100">
                            <div class="star-rating mb-3">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
                            <p class="opacity-75 small" style="line-height:1.8;font-style:italic;">
                                "The 5-star experience is well deserved. The infinity pool, the private butler service,
                                and the warm hospitality made this our favourite resort in Asia."
                            </p>
                            <div class="d-flex align-items-center mt-4">
                                <img src="https://i.pravatar.cc/100?u=23" class="reviewer-img me-3" alt="Priya">
                                <div>
                                    <h6 class="mb-0 fw-bold">Priya Nair</h6>
                                    <small class="text-warning">India &middot; Dec 2024</small>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- CTA BANNER -->
            <div class="container fade-in">
                <div class="cta-banner">
                    <span class="text-uppercase fw-bold small text-warning">Limited Availability</span>
                    <h2 class="text-white mt-2 mb-3">Ready for Your Dream Escape?</h2>
                    <p class="opacity-75 mb-4" style="max-width:560px; margin:auto;">Reserve your suite today and enjoy
                        exclusive perks — complimentary breakfast, late checkout, and a welcome gift from our team.</p>
                    <div class="d-flex justify-content-center gap-3 flex-wrap">
                        <a href="booking.jsp" class="btn btn-invest px-5 py-3">
                            <i class="bi bi-calendar-check fs-6"></i> Book Your Stay
                        </a>
                        <a href="rooms.jsp" class="btn btn-outline-light rounded-pill px-5 py-3">
                            <i class="bi bi-eye me-2"></i>View Rooms
                        </a>
                    </div>
                </div>
            </div>

            <%@ include file="footer.jsp" %>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
                <script>
                    // Scroll Fade-In Animation
                    const fadeEls = document.querySelectorAll('.fade-in');
                    const observer = new IntersectionObserver((entries) => {
                        entries.forEach(entry => {
                            if (entry.isIntersecting) {
                                entry.target.classList.add('visible');
                                observer.unobserve(entry.target);
                            }
                        });
                    }, { threshold: 0.1 });
                    fadeEls.forEach(el => observer.observe(el));
                </script>
    </body>

    </html>