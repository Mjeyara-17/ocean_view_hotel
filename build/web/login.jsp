<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Login | Ocean View Resort</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

        <style>
            :root {
                --primary-gold: #d4a017;
            }

            body {
                margin: 0;
                min-height: 100vh;
                background: url('images/bg.jpg') no-repeat center center fixed;
                background-size: cover;
                display: flex;
                flex-direction: column;
                font-family: 'Segoe UI', sans-serif;
            }

            body::before {
                content: "";
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                backdrop-filter: blur(10px) brightness(50%);
                background-color: rgba(0, 0, 0, 0.4);
                z-index: -1;
            }

            .glass-card {
                width: 420px;
                padding: 44px 40px;
                border-radius: 22px;
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(18px);
                border: 1px solid rgba(255, 255, 255, 0.2);
                box-shadow: 0 20px 50px rgba(0, 0, 0, 0.55);
                text-align: center;
                color: white;
            }

            .hotel-icon {
                width: 64px;
                height: 64px;
                border-radius: 50%;
                background: linear-gradient(135deg, #d4a017, #b88a12);
                display: flex;
                align-items: center;
                justify-content: center;
                margin: 0 auto 18px;
                font-size: 1.8rem;
                box-shadow: 0 8px 24px rgba(212, 160, 23, 0.4);
            }

            .form-control {
                background: rgba(255, 255, 255, 0.88) !important;
                border: 1px solid rgba(255, 255, 255, 0.4) !important;
                color: #111 !important;
                border-radius: 11px;
                padding: 11px 14px;
            }

            .form-control::placeholder {
                color: rgba(0, 0, 0, 0.45);
            }

            .form-control:focus {
                border-color: var(--primary-gold) !important;
                box-shadow: 0 0 0 3px rgba(212, 160, 23, 0.25) !important;
            }

            .input-icon-wrap {
                position: relative;
            }

            .input-icon-wrap .bi {
                position: absolute;
                left: 13px;
                top: 50%;
                transform: translateY(-50%);
                color: #888;
                font-size: 15px;
            }

            .input-icon-wrap .form-control {
                padding-left: 36px;
            }

            .btn-login {
                background: linear-gradient(135deg, #d4a017, #b88a12);
                color: white;
                font-weight: 700;
                border-radius: 11px;
                padding: 11px;
                transition: 0.3s;
                border: none;
                letter-spacing: 0.5px;
                font-size: 15px;
            }

            .btn-login:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 22px rgba(212, 160, 23, 0.45);
                color: white;
            }

            .hint-text {
                font-size: 12px;
                color: rgba(255, 255, 255, 0.45);
                margin-top: 8px;
            }
        </style>
    </head>

    <body>
        <%@ include file="navbar.jsp" %>

            <div class="flex-grow-1 d-flex justify-content-center align-items-center w-100"
                style="padding-top: 80px; padding-bottom: 40px;">
                <div class="glass-card">

                    <div class="hotel-icon"><i class="bi bi-building"></i></div>
                    <h3 class="mb-4 fw-bold">Hotel Login</h3>

                    <% String loginError=(String) request.getAttribute("loginError"); if (loginError !=null) { %>
                        <div class="alert alert-danger text-center py-2" style="font-size:14px;">
                            <i class="bi bi-exclamation-triangle-fill me-1"></i>
                            <%= loginError %>
                        </div>
                        <% } %>

                            <form action="UnifiedLoginServlet" method="post">
                                <div class="mb-3 text-start">
                                    <label class="form-label"
                                        style="font-size:12px; text-transform:uppercase; letter-spacing:1px; color:rgba(255,255,255,0.7);">
                                        Email / Username
                                    </label>
                                    <div class="input-icon-wrap">
                                        <i class="bi bi-person-fill"></i>
                                        <input type="text" name="identifier" class="form-control"
                                            placeholder="your@email.com or username" required>
                                    </div>
                                </div>

                                <div class="mb-4 text-start">
                                    <label class="form-label"
                                        style="font-size:12px; text-transform:uppercase; letter-spacing:1px; color:rgba(255,255,255,0.7);">
                                        Password
                                    </label>
                                    <div class="input-icon-wrap">
                                        <i class="bi bi-lock-fill"></i>
                                        <input type="password" name="password" class="form-control"
                                            placeholder="Enter password" required>
                                    </div>
                                </div>

                                <button type="submit" class="btn btn-login w-100 mb-3">
                                    <i class="bi bi-box-arrow-in-right me-2"></i>Sign In
                                </button>
                            </form>

                            <div class="mt-2">
                                <a href="register.jsp"
                                    style="color:rgba(255,255,255,0.6); text-decoration:none; font-size:13px; transition:0.3s;"
                                    onmouseover="this.style.color='#d4a017'"
                                    onmouseout="this.style.color='rgba(255,255,255,0.6)'">
                                    Don't have an account? <span style="color:var(--primary-gold);">Register</span>
                                </a>
                            </div>

                </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>