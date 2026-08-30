<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Foodify - My Profile</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* ── THEME VARIABLES ── */
        :root {
            --primary:          #FC8019;
            --primary-gradient: linear-gradient(135deg, #FC8019 0%, #FF6B35 100%);
            --secondary:        #FF6B35;
            --bg-color:         #F8F8F8;
            --card-bg:          #FFFFFF;
            --text-main:        #2D2D2D;
            --text-muted:       #7E7E7E;
            --green:            #16A34A;
            --border-radius:    16px;
            --shadow-soft:      0 10px 30px rgba(0, 0, 0, 0.04);
            --shadow-hover:     0 20px 40px rgba(252, 128, 25, 0.12);
            --transition:       all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
        }

        /* ── RESET ── */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: var(--bg-color);
            color: var(--text-main);
            line-height: 1.6;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* ── NAVBAR ── */
        nav {
            height: 80px;
            background: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 80px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, .03);
            position: sticky;
            top: 0;
            z-index: 1000;
            border-bottom: 1px solid rgba(0, 0, 0, 0.02);
        }

        .logo {
            font-size: 30px;
            font-weight: 800;
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            display: flex;
            align-items: center;
            gap: 8px;
            letter-spacing: -0.5px;
            text-decoration: none;
        }

        .logo::before {
            content: '\f2e7';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
            font-size: 26px;
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 4px;
        }

        .nav-links a {
            text-decoration: none;
            color: var(--text-main);
            font-size: 15px;
            font-weight: 500;
            padding: 8px 16px;
            border-radius: 30px;
            transition: var(--transition);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .nav-links a:hover,
        .nav-links a.active {
            color: var(--primary);
            background: rgba(252, 128, 25, 0.05);
        }

        .nav-avatar {
            width: 24px;
            height: 24px;
            border-radius: 50%;
            background: var(--primary-gradient);
            color: white;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            font-weight: 700;
        }

        /* ── PAGE WRAPPER ── */
        .page-wrapper {
            max-width: 1000px;
            width: 90%;
            margin: 40px auto;
            flex-grow: 1;
        }

        /* ── PROFILE CONTAINER ── */
        .profile-container {
            display: grid;
            grid-template-columns: 1fr 2fr;
            gap: 30px;
            align-items: start;
        }

        /* ── LEFT COLUMN: AVATAR CARD ── */
        .profile-sidebar {
            background: var(--card-bg);
            border-radius: var(--border-radius);
            padding: 40px 30px;
            box-shadow: var(--shadow-soft);
            text-align: center;
            border: 1px solid rgba(0, 0, 0, 0.02);
            transition: var(--transition);
        }

        .profile-sidebar:hover {
            box-shadow: var(--shadow-hover);
            transform: translateY(-4px);
        }

        .profile-avatar-large {
            width: 110px;
            height: 110px;
            border-radius: 50%;
            background: var(--primary-gradient);
            color: white;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 42px;
            font-weight: 700;
            margin-bottom: 20px;
            box-shadow: 0 10px 24px rgba(252, 128, 25, 0.2);
            border: 4px solid white;
            outline: 2px solid var(--primary);
        }

        .profile-name {
            font-size: 20px;
            font-weight: 700;
            color: var(--text-main);
            margin-bottom: 4px;
        }

        .profile-role-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: rgba(252, 128, 25, 0.08);
            color: var(--primary);
            font-size: 12px;
            font-weight: 700;
            padding: 6px 14px;
            border-radius: 20px;
            margin-bottom: 24px;
        }

        .profile-meta-info {
            border-top: 1px solid rgba(0, 0, 0, 0.06);
            padding-top: 20px;
            text-align: left;
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .meta-item {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 13.5px;
            color: var(--text-muted);
        }

        .meta-item i {
            color: var(--primary);
            width: 18px;
        }

        .meta-item strong {
            color: var(--text-main);
        }

        /* ── RIGHT COLUMN: DETAILS & FORM ── */
        .profile-main {
            background: var(--card-bg);
            border-radius: var(--border-radius);
            padding: 40px;
            box-shadow: var(--shadow-soft);
            border: 1px solid rgba(0, 0, 0, 0.02);
            transition: var(--transition);
        }

        .profile-main:hover {
            box-shadow: var(--shadow-hover);
            transform: translateY(-4px);
        }

        .section-header {
            font-size: 22px;
            font-weight: 800;
            color: var(--text-main);
            margin-bottom: 28px;
            padding-bottom: 14px;
            border-bottom: 1px solid rgba(0, 0, 0, 0.06);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section-header i {
            color: var(--primary);
        }

        /* ── STATUS ALERTS ── */
        .alert {
            padding: 16px 20px;
            border-radius: 12px;
            margin-bottom: 24px;
            font-size: 14.5px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .alert.success {
            background: rgba(22, 163, 74, 0.08);
            border: 1.5px solid rgba(22, 163, 74, 0.2);
            color: var(--green);
        }

        .alert.error {
            background: rgba(239, 68, 68, 0.08);
            border: 1.5px solid rgba(239, 68, 68, 0.2);
            color: #EF4444;
        }

        /* ── FORM FIELDS ── */
        .form-group {
            margin-bottom: 24px;
        }

        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: var(--text-muted);
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .input-wrapper {
            position: relative;
            display: flex;
            align-items: center;
        }

        .input-wrapper i {
            position: absolute;
            left: 16px;
            color: var(--text-muted);
            font-size: 16px;
            transition: var(--transition);
        }

        .form-input {
            width: 100%;
            padding: 14px 16px 14px 48px;
            border: 2px solid #EFEFEF;
            border-radius: 12px;
            font-size: 15px;
            font-family: 'Poppins', sans-serif;
            color: var(--text-main);
            background: #FAFAFA;
            outline: none;
            transition: var(--transition);
        }

        .form-input:focus {
            border-color: var(--primary);
            background: white;
            box-shadow: 0 0 0 4px rgba(252, 128, 25, 0.1);
        }

        .form-input:focus ~ i {
            color: var(--primary);
        }

        .form-input:disabled {
            background: #F1F1F1;
            border-color: #E6E6E6;
            color: var(--text-muted);
            cursor: not-allowed;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        /* ── ACTION BUTTONS ── */
        .btn-submit {
            background: var(--primary-gradient);
            color: white;
            border: none;
            padding: 16px 32px;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            font-family: 'Poppins', sans-serif;
            cursor: pointer;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 10px 20px rgba(252, 128, 25, 0.15);
        }

        .btn-submit:hover {
            transform: translateY(-3px);
            box-shadow: 0 16px 30px rgba(252, 128, 25, 0.25);
        }

        /* ── FOOTER ── */
        footer {
            background: #1A1A1A;
            color: white;
            padding: 40px 24px 20px;
            text-align: center;
            margin-top: auto;
        }

        footer p {
            color: #7E7E7E;
            font-size: 13px;
        }

        /* ── RESPONSIVE ── */
        @media (max-width: 992px) {
            .profile-container {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 768px) {
            nav {
                padding: 0 20px;
                height: 70px;
            }

            .logo {
                font-size: 24px;
            }

            .logo::before {
                font-size: 20px;
            }

            .nav-links a {
                font-size: 13px;
                padding: 6px 10px;
            }

            .page-wrapper {
                width: 95%;
                margin: 20px auto;
            }

            .profile-main {
                padding: 30px 20px;
            }

            .form-row {
                grid-template-columns: 1fr;
                gap: 0;
            }
        }
    </style>
</head>
<body>

    <!-- ── NAVBAR ── -->
    <nav>
        <a href="restaurant" class="logo">Foodify</a>
        <div class="nav-links">
            <a href="restaurant">Home</a>
            <a href="cart.jsp"><i class="fa-solid fa-cart-shopping"></i> Cart</a>
            <a href="profile.jsp" class="active">
                <span class="nav-avatar">U</span>
                Profile
            </a>
        </div>
    </nav>

    <!-- ── PAGE CONTENT ── -->
    <div class="page-wrapper">

        <%
            // Retrieve User object from session
            User user = (User) session.getAttribute("loggedInUser");
            if (user == null) {
                user = (User) session.getAttribute("user");
            }

            // Redirect to login if user is not authenticated
            if (user == null) {
                response.sendRedirect("login.html");
                return;
            }

            // Extract values
            String name = user.getUserName();
            String email = user.getEmail();
            String role = user.getRole();
            String address = user.getAddress() != null ? user.getAddress() : "";
            
            // Get first letter of username for avatar
            String initial = (name != null && !name.isEmpty()) ? name.substring(0, 1).toUpperCase() : "U";

            // Status message
            String status = request.getParameter("status");
        %>

        <div class="profile-container">

            <!-- ── LEFT: SIDEBAR INFO ── -->
            <div class="profile-sidebar">
                <div class="profile-avatar-large"><%= initial %></div>
                <h2 class="profile-name"><%= name %></h2>
                <div class="profile-role-badge">
                    <i class="fa-solid fa-user-shield"></i> <%= role %>
                </div>

                <div class="profile-meta-info">
                    <div class="meta-item">
                        <i class="fa-solid fa-id-card"></i>
                        <span>User ID: <strong><%= user.getUserId() %></strong></span>
                    </div>
                    <% if (user.getCreatedDate() != null) { %>
                    <div class="meta-item">
                        <i class="fa-solid fa-calendar-check"></i>
                        <span>Joined: <strong><%= user.getCreatedDate().toString().substring(0, 10) %></strong></span>
                    </div>
                    <% } %>
                </div>
            </div>

            <!-- ── RIGHT: MAIN SETTINGS FORM ── -->
            <div class="profile-main">
                <h1 class="section-header">
                    <i class="fa-solid fa-user-gear"></i> Profile Settings
                </h1>

                <!-- SUCCESS/ERROR ALERT -->
                <% if ("success".equals(status)) { %>
                    <div class="alert success">
                        <i class="fa-solid fa-circle-check"></i> Profile updated successfully!
                    </div>
                <% } else if ("error".equals(status)) { %>
                    <div class="alert error">
                        <i class="fa-solid fa-circle-xmark"></i> Something went wrong. Please try again.
                    </div>
                <% } %>

                <!-- EDIT PROFILE FORM -->
                <form action="updateProfile" method="POST">
                    
                    <div class="form-row">
                        <!-- Full Name -->
                        <div class="form-group">
                            <label for="userName">Full Name</label>
                            <div class="input-wrapper">
                                <i class="fa-solid fa-user"></i>
                                <input class="form-input" type="text" id="userName" name="userName" value="<%= name %>" required>
                            </div>
                        </div>

                        <!-- Role (Disabled - view only) -->
                        <div class="form-group">
                            <label for="userRole">Account Role</label>
                            <div class="input-wrapper">
                                <i class="fa-solid fa-user-tag"></i>
                                <input class="form-input" type="text" id="userRole" value="<%= role %>" disabled>
                            </div>
                        </div>
                    </div>

                    <!-- Email Address -->
                    <div class="form-group">
                        <label for="userEmail">Email Address</label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-envelope"></i>
                            <input class="form-input" type="email" id="userEmail" name="userEmail" value="<%= email %>" required>
                        </div>
                    </div>

                    <!-- Delivery Address -->
                    <div class="form-group">
                        <label for="userAddress">Saved Delivery Address</label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-location-dot"></i>
                            <input class="form-input" type="text" id="userAddress" name="userAddress" value="<%= address %>" placeholder="Enter your full address" required>
                        </div>
                    </div>

                    <!-- Save Changes Button -->
                    <button type="submit" class="btn-submit">
                        <i class="fa-solid fa-floppy-disk"></i> Save Settings
                    </button>

                </form>
            </div>

        </div>

    </div>

    <!-- ── FOOTER ── -->
    <footer>
        <p>&copy; 2026 Foodify. All rights reserved.</p>
    </footer>

</body>
</html>
