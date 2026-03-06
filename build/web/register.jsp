<%@ page contentType="text/html;charset=UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Register | Ceylon Cove</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

        <style>
            :root {
                --primary-gold: #d4a017;
                --light-blue: #70d1f4;
            }

            /* 🌌 PERMANENT BACKGROUND SETUP */
            body {
                margin: 0;
                height: 100vh;
                /* Using your local file bg.jpg */
                background: url('images/bg.jpg') no-repeat center center fixed;
                background-size: cover;
                display: flex;
                justify-content: center;
                align-items: center;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                color: white;
                overflow: hidden;
            }

            /* BLUR OVERLAY */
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

            /* GLASS CARD DESIGN */
            .glass-card {
                width: 420px;
                padding: 40px;
                border-radius: 20px;
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(15px);
                -webkit-backdrop-filter: blur(15px);
                border: 1px solid rgba(255, 255, 255, 0.2);
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.5);
                text-align: center;
            }

            .glass-card h3 {
                font-family: 'Playfair Display', serif;
                font-weight: bold;
                letter-spacing: 2px;
                color: white;
                text-transform: uppercase;
                margin-bottom: 25px;
            }

            /* INPUT STYLING */
            .glass-card .form-control {
                background: rgba(255, 255, 255, 0.1);
                border: 1px solid rgba(255, 255, 255, 0.2);
                color: white;
                padding: 12px;
                border-radius: 10px;
                transition: 0.3s;
            }

            .glass-card .form-control:focus {
                background: rgba(255, 255, 255, 0.2);
                border-color: var(--primary-gold);
                box-shadow: none;
                color: white;
            }

            .glass-card .form-control::placeholder {
                color: rgba(255, 255, 255, 0.6);
            }

            /* BUTTON STYLING */
            .btn-register {
                background-color: var(--primary-gold);
                color: white;
                font-weight: bold;
                border: none;
                padding: 12px;
                border-radius: 10px;
                text-transform: uppercase;
                letter-spacing: 1px;
                transition: 0.3s;
                margin-top: 10px;
            }

            .btn-register:hover {
                background-color: #b88a12;
                transform: translateY(-2px);
                color: white;
            }

            /* LINKS */
            .footer-link {
                color: rgba(255, 255, 255, 0.7);
                text-decoration: none;
                font-size: 14px;
                transition: 0.3s;
            }

            .footer-link:hover {
                color: var(--primary-gold);
            }

            .logo-text {
                color: var(--primary-gold);
                font-size: 14px;
                text-transform: uppercase;
                letter-spacing: 3px;
                display: block;
                margin-bottom: 5px;
            }
        </style>

    </head>

    <body>

        <div class="glass-card">

            <span class="logo-text">Ceylon Cove</span>
            <h3>Create Account</h3>

            <%-- Success Message Handling --%>
                <% String msg=request.getParameter("msg"); if("success".equals(msg)){ %>
                    <div class="alert alert-success bg-success text-white border-0 py-2 small mb-4">
                        <i class="bi bi-check-circle-fill me-2"></i> Registered Successfully!
                    </div>
                    <% } %>

                        <form action="RegisterServlet" method="post">
                            <div class="row mb-3 text-start">
                                <div class="col-6">
                                    <label class="form-label small ms-2 opacity-75">First Name</label>
                                    <input type="text" name="firstName" class="form-control" placeholder="John"
                                        required>
                                </div>
                                <div class="col-6">
                                    <label class="form-label small ms-2 opacity-75">Last Name</label>
                                    <input type="text" name="lastName" class="form-control" placeholder="Doe" required>
                                </div>
                            </div>

                            <div class="mb-3 text-start">
                                <label class="form-label small ms-2 opacity-75">Email Address</label>
                                <input type="email" name="email" class="form-control" placeholder="john@example.com"
                                    required>
                            </div>

                            <div class="mb-3 text-start">
                                <label class="form-label small ms-2 opacity-75">Phone Number</label>
                                <input type="tel" name="phone" class="form-control" placeholder="+1234567890" required>
                            </div>

                            <div class="mb-3 text-start">
                                <label class="form-label small ms-2 opacity-75">Identity Proof (Type/Number)</label>
                                <input type="text" name="identityProof" class="form-control"
                                    placeholder="Passport / ID Card" required>
                            </div>

                            <div class="mb-4 text-start">
                                <label class="form-label small ms-2 opacity-75">Password</label>
                                <input type="password" name="password" class="form-control" placeholder="••••••••"
                                    required>
                            </div>

                            <button type="submit" class="btn btn-register w-100 mb-3 shadow">
                                Register Now
                            </button>
                        </form>

                        <div class="mt-3">
                            <a href="login.jsp" class="footer-link">
                                Already have an account? <span style="color: var(--primary-gold);">Login</span>
                            </a>
                        </div>

        </div>

    </body>

    </html>