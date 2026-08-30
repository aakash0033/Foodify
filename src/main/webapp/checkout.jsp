<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>
<%@ page import="com.tap.model.Cart" %>
<%@ page import="com.tap.model.CartItem" %>
<%@ page import="com.tap.model.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Foodify - Checkout</title>

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

<!-- Font Awesome Icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
/* ============================
   THEME VARIABLES
   ============================ */
:root {
    --primary: #FC8019;
    --primary-gradient: linear-gradient(135deg, #FC8019 0%, #FF6B35 100%);
    --secondary: #FF6B35;
    --bg-color: #F8F8F8;
    --card-bg: #FFFFFF;
    --text-main: #2D2D2D;
    --text-muted: #7E7E7E;
    --rating-green: #16A34A;
    --border-radius: 16px;
    --shadow-soft: 0 10px 30px rgba(0, 0, 0, 0.04);
    --shadow-hover: 0 20px 40px rgba(252, 128, 25, 0.12);
    --transition: all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
}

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

/* ============================
   NAVBAR
   ============================ */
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
    backdrop-filter: blur(10px);
    border-bottom: 1px solid rgba(0, 0, 0, 0.02);
}

.logo {
    color: var(--primary);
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

.menu {
    display: flex;
    align-items: center;
    gap: 12px;
}

.menu a {
    text-decoration: none;
    color: var(--text-main);
    margin-left: 20px;
    font-size: 15px;
    font-weight: 500;
    padding: 8px 16px;
    border-radius: 30px;
    transition: var(--transition);
}

.menu a:hover, .menu a.active {
    color: var(--primary);
    background: rgba(252, 128, 25, 0.05);
}

.menu a[href*="profile"] {
    display: inline-flex;
    align-items: center;
    gap: 6px;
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
    font-size: 11px;
    font-weight: 700;
    margin-right: 4px;
    vertical-align: middle;
    box-shadow: 0 2px 6px rgba(252, 128, 25, 0.2);
}

/* ============================
   CHECKOUT PROGRESS STEPS
   ============================ */
.checkout-progress {
    max-width: 1200px;
    width: 90%;
    margin: 30px auto 0;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 12px;
}

.progress-step {
    display: flex;
    align-items: center;
    gap: 10px;
    color: var(--text-muted);
    font-size: 14px;
    font-weight: 600;
}

.progress-step .step-circle {
    width: 30px;
    height: 30px;
    border-radius: 50%;
    background: #EFEFEF;
    color: var(--text-muted);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 13px;
    transition: var(--transition);
}

.progress-step.completed .step-circle {
    background: var(--rating-green);
    color: white;
}

.progress-step.active .step-circle {
    background: var(--primary-gradient);
    color: white;
}

.progress-step.active span {
    color: var(--text-main);
}

.progress-line {
    width: 60px;
    height: 2px;
    background: #EFEFEF;
}

.progress-line.completed {
    background: var(--rating-green);
}

/* ============================
   MAIN LAYOUT
   ============================ */
.checkout-container {
    max-width: 1200px;
    width: 90%;
    margin: 30px auto 40px;
    flex-grow: 1;
    display: grid;
    grid-template-columns: 1.6fr 1fr;
    gap: 30px;
    align-items: start;
}

.checkout-header-title {
    grid-column: 1 / -1;
    font-size: 28px;
    font-weight: 800;
    color: var(--text-main);
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 10px;
}

.checkout-header-title i {
    color: var(--primary);
}

/* ============================
   LEFT COLUMN - DELIVERY INFORMATION
   ============================ */
.delivery-section {
    display: flex;
    flex-direction: column;
    gap: 24px;
}

.checkout-card {
    background: var(--card-bg);
    border-radius: var(--border-radius);
    padding: 30px;
    box-shadow: var(--shadow-soft);
    border: 1px solid rgba(0, 0, 0, 0.02);
}

.checkout-card-title {
    font-size: 19px;
    font-weight: 700;
    color: var(--text-main);
    margin-bottom: 22px;
    display: flex;
    align-items: center;
    gap: 10px;
    border-bottom: 1px solid rgba(0, 0, 0, 0.05);
    padding-bottom: 14px;
}

.checkout-card-title i {
    color: var(--primary);
}

/* FORM ELEMENTS */
.form-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 18px;
}

.form-group {
    margin-bottom: 20px;
    position: relative;
}

.form-group.full-width {
    grid-column: 1 / -1;
}

.form-label {
    display: block;
    margin-bottom: 8px;
    font-size: 14px;
    font-weight: 500;
    color: var(--text-main);
}

.form-label .required {
    color: var(--secondary);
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
    pointer-events: none;
}

.form-input,
.form-textarea,
.form-select {
    width: 100%;
    padding: 14px 16px 14px 48px;
    border: 2px solid #EFEFEF;
    border-radius: 12px;
    font-size: 14px;
    outline: none;
    transition: var(--transition);
    background: white;
    color: var(--text-main);
}

.form-select {
    appearance: none;
    -webkit-appearance: none;
    background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='8'%3E%3Cpath d='M1 1l5 5 5-5' stroke='%237E7E7E' stroke-width='2' fill='none' fill-rule='evenodd'/%3E%3C/svg%3E");
    background-repeat: no-repeat;
    background-position: right 16px center;
    cursor: pointer;
}

.form-textarea {
    resize: vertical;
    min-height: 90px;
    padding-top: 14px;
}

.form-input:focus,
.form-textarea:focus,
.form-select:focus {
    border-color: var(--primary);
    box-shadow: 0 0 0 4px rgba(252, 128, 25, 0.1);
}

.form-input:focus + i {
    color: var(--primary);
}

/* ADDRESS TYPE PILLS */
.address-type-group {
    display: flex;
    gap: 12px;
    margin-bottom: 24px;
    flex-wrap: wrap;
}

.address-type-pill {
    position: relative;
}

.address-type-pill input {
    position: absolute;
    opacity: 0;
    width: 100%;
    height: 100%;
    cursor: pointer;
    margin: 0;
}

.address-type-pill label {
    display: flex;
    align-items: center;
    gap: 8px;
    padding: 10px 20px;
    border: 2px solid #EFEFEF;
    border-radius: 30px;
    font-size: 14px;
    font-weight: 600;
    color: var(--text-muted);
    cursor: pointer;
    transition: var(--transition);
}

.address-type-pill input:checked + label {
    border-color: var(--primary);
    background: rgba(252, 128, 25, 0.06);
    color: var(--primary);
}

/* DELIVERY INSTRUCTIONS CHECKBOX LIST */
.instruction-options {
    display: flex;
    flex-direction: column;
    gap: 14px;
}

.instruction-check {
    display: flex;
    align-items: center;
    gap: 10px;
    font-size: 14px;
    color: var(--text-main);
    cursor: pointer;
}

.instruction-check input {
    accent-color: var(--primary);
    width: 17px;
    height: 17px;
    cursor: pointer;
}

/* PAYMENT METHODS */
.payment-options {
    display: flex;
    flex-direction: column;
    gap: 14px;
}

.payment-option {
    position: relative;
}

.payment-option input {
    position: absolute;
    opacity: 0;
    width: 100%;
    height: 100%;
    cursor: pointer;
    margin: 0;
    z-index: 2;
}

.payment-option label {
    display: flex;
    align-items: center;
    gap: 16px;
    padding: 16px 20px;
    border: 2px solid #EFEFEF;
    border-radius: 12px;
    cursor: pointer;
    transition: var(--transition);
}

.payment-option input:checked + label {
    border-color: var(--primary);
    background: rgba(252, 128, 25, 0.05);
}

.payment-icon {
    width: 42px;
    height: 42px;
    border-radius: 10px;
    background: #FAFAFA;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 18px;
    color: var(--primary);
    flex-shrink: 0;
}

.payment-details {
    flex-grow: 1;
}

.payment-details h4 {
    font-size: 15px;
    font-weight: 600;
    color: var(--text-main);
    margin-bottom: 2px;
}

.payment-details p {
    font-size: 12.5px;
    color: var(--text-muted);
}

.payment-radio-indicator {
    width: 20px;
    height: 20px;
    border-radius: 50%;
    border: 2px solid #DDD;
    flex-shrink: 0;
    position: relative;
    transition: var(--transition);
}

.payment-option input:checked + label .payment-radio-indicator {
    border-color: var(--primary);
}

.payment-option input:checked + label .payment-radio-indicator::after {
    content: '';
    position: absolute;
    top: 3px;
    left: 3px;
    width: 10px;
    height: 10px;
    border-radius: 50%;
    background: var(--primary-gradient);
}

/* ============================
   RIGHT COLUMN - ORDER SUMMARY
   ============================ */
.summary-panel {
    display: flex;
    flex-direction: column;
    gap: 24px;
    position: sticky;
    top: 100px;
}

.summary-card {
    background: var(--card-bg);
    border-radius: var(--border-radius);
    padding: 30px;
    box-shadow: var(--shadow-soft);
    border: 1px solid rgba(0, 0, 0, 0.02);
}

.summary-card h2 {
    font-size: 20px;
    font-weight: 800;
    color: var(--text-main);
    margin-bottom: 20px;
    border-bottom: 1px solid rgba(0, 0, 0, 0.05);
    padding-bottom: 10px;
    display: flex;
    align-items: center;
    gap: 10px;
}

.summary-card h2 i {
    color: var(--primary);
}

/* MINI ORDER ITEMS LIST */
.order-items-list {
    display: flex;
    flex-direction: column;
    gap: 16px;
    max-height: 280px;
    overflow-y: auto;
    margin-bottom: 20px;
    padding-right: 6px;
}

.order-items-list::-webkit-scrollbar {
    width: 5px;
}

.order-items-list::-webkit-scrollbar-thumb {
    background: rgba(252, 128, 25, 0.25);
    border-radius: 10px;
}

.order-item {
    display: flex;
    align-items: center;
    gap: 14px;
}

.order-item-img-wrapper {
    width: 56px;
    height: 56px;
    border-radius: 10px;
    overflow: hidden;
    border: 1px solid rgba(0, 0, 0, 0.05);
    flex-shrink: 0;
}

.order-item-img-wrapper img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.order-item-info {
    flex-grow: 1;
    min-width: 0;
}

.order-item-info h4 {
    font-size: 14px;
    font-weight: 600;
    color: var(--text-main);
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
}

.order-item-info span {
    font-size: 12.5px;
    color: var(--text-muted);
}

.order-item-price {
    font-size: 14px;
    font-weight: 700;
    color: var(--text-main);
    flex-shrink: 0;
}

/* PROMO CODE */
.promo-code-box {
    display: flex;
    gap: 10px;
    margin-bottom: 22px;
}

.promo-input {
    flex-grow: 1;
    padding: 12px 16px;
    border: 2px dashed rgba(252, 128, 25, 0.3);
    border-radius: 10px;
    font-size: 13.5px;
    outline: none;
    background: rgba(252, 128, 25, 0.03);
    transition: var(--transition);
}

.promo-input:focus {
    border-color: var(--primary);
}

.promo-apply-btn {
    padding: 12px 20px;
    background: var(--primary-gradient);
    color: white;
    border: none;
    border-radius: 10px;
    font-size: 13.5px;
    font-weight: 700;
    cursor: pointer;
    transition: var(--transition);
    white-space: nowrap;
}

.promo-apply-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 16px rgba(252, 128, 25, 0.2);
}

/* BILL BREAKDOWN */
.summary-row {
    display: flex;
    justify-content: space-between;
    margin-bottom: 14px;
    font-size: 14px;
    color: var(--text-muted);
}

.summary-row.discount span:last-child {
    color: var(--rating-green);
    font-weight: 600;
}

.summary-row.total {
    margin-top: 20px;
    border-top: 1px dashed rgba(0, 0, 0, 0.1);
    padding-top: 18px;
    font-size: 18px;
    font-weight: 800;
    color: var(--text-main);
}

.summary-row.total .total-price {
    color: var(--primary);
    font-size: 22px;
}

.eta-banner {
    display: flex;
    align-items: center;
    gap: 10px;
    background: rgba(22, 163, 74, 0.06);
    color: var(--rating-green);
    font-size: 13px;
    font-weight: 600;
    padding: 12px 16px;
    border-radius: 10px;
    margin-top: 20px;
}

/* PLACE ORDER BUTTON */
.place-order-btn {
    width: 100%;
    background: var(--primary-gradient);
    color: white;
    border: none;
    padding: 16px;
    border-radius: 12px;
    font-size: 16px;
    font-weight: 700;
    cursor: pointer;
    transition: var(--transition);
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    box-shadow: 0 10px 20px rgba(252, 128, 25, 0.15);
    text-decoration: none;
}

.place-order-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 15px 30px rgba(252, 128, 25, 0.25);
}

.secure-note {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    font-size: 12.5px;
    color: var(--text-muted);
    margin-top: 16px;
}

.secure-note i {
    color: var(--rating-green);
}

.back-to-cart {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    font-size: 14px;
    font-weight: 600;
    color: var(--text-muted);
    text-decoration: none;
    transition: var(--transition);
}

.back-to-cart:hover {
    color: var(--primary);
}

/* ============================
   FOOTER
   ============================ */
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

/* ============================
   RESPONSIVE DESIGN
   ============================ */
@media (max-width: 992px) {
    .checkout-container {
        grid-template-columns: 1fr;
    }

    .summary-panel {
        position: static;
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

    .menu a {
        margin-left: 10px;
        font-size: 13px;
        padding: 6px 10px;
    }

    .checkout-progress {
        width: 95%;
        gap: 6px;
    }

    .progress-step span {
        display: none;
    }

    .progress-line {
        width: 30px;
    }

    .checkout-container {
        width: 95%;
        margin: 20px auto;
    }

    .checkout-card {
        padding: 22px;
    }

    .form-row {
        grid-template-columns: 1fr;
    }

    .address-type-group {
        flex-wrap: wrap;
    }
}

@media (max-width: 480px) {
    .payment-option label {
        padding: 14px 16px;
        gap: 12px;
    }

    .order-item-info h4 {
        max-width: 130px;
    }
}
</style>
</head>
<body>
	<%
		User loggedInUser = (User) session.getAttribute("loggedInUser");
		if (loggedInUser == null) {
			loggedInUser = (User) session.getAttribute("user");
		}
		String initialLetter = (loggedInUser != null && loggedInUser.getUserName() != null && !loggedInUser.getUserName().isEmpty()) 
								? loggedInUser.getUserName().substring(0, 1).toUpperCase() : "U";
	%>
    <!-- NAVBAR -->
    <nav>
        <a href="restaurant" class="logo">Foodify</a>
        <div class="menu">
            <a href="restaurant">Home</a>
            <a href="cart.jsp">Cart</a>
            <a href="checkout.jsp" class="active">Checkout</a>
            <a href="profile.jsp">
				<span class="nav-avatar"><%= initialLetter %></span>Profile
			</a>
        </div>
    </nav>

    <!-- CHECKOUT PROGRESS -->
    <div class="checkout-progress" id="checkoutProgress">
        <div class="progress-step completed">
            <div class="step-circle"><i class="fa-solid fa-check"></i></div>
            <span>Cart</span>
        </div>
        <div class="progress-line completed"></div>
        <div class="progress-step active">
            <div class="step-circle">2</div>
            <span>Checkout</span>
        </div>
        <div class="progress-line"></div>
        <div class="progress-step">
            <div class="step-circle">3</div>
            <span>Confirmation</span>
        </div>
    </div>

    <!-- MAIN CHECKOUT SECTION -->
    <div class="checkout-container" id="checkoutContainer">
        <h1 class="checkout-header-title">
            <i class="fa-solid fa-bag-shopping"></i> Checkout
        </h1>

        <!-- LEFT COLUMN: DELIVERY INFORMATION -->
        <div class="delivery-section" id="deliverySection">

            <!-- DELIVERY ADDRESS FORM -->
            <div class="checkout-card" id="deliveryAddressCard">
                <h3 class="checkout-card-title">
                    <i class="fa-solid fa-location-dot"></i> Delivery Information
                </h3>

                <form id="deliveryInfoForm" action="CheckOutServlet" method="POST">
                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label" for="fullName">Full Name <span class="required">*</span></label>
                            <div class="input-wrapper">
                                <i class="fa-regular fa-user"></i>
                                <input class="form-input" type="text" id="fullName" name="fullName" placeholder="Enter your full name" required>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label" for="phoneNumber">Phone Number <span class="required">*</span></label>
                            <div class="input-wrapper">
                                <i class="fa-solid fa-phone"></i>
                                <input class="form-input" type="tel" id="phoneNumber" name="phoneNumber" placeholder="10-digit mobile number" pattern="[0-9]{10}" required>
                            </div>
                        </div>
                    </div>

                    <div class="form-group full-width">
                        <label class="form-label" for="emailAddress">Email Address</label>
                        <div class="input-wrapper">
                            <i class="fa-regular fa-envelope"></i>
                            <input class="form-input" type="email" id="emailAddress" name="emailAddress" placeholder="Enter your email for order updates">
                        </div>
                    </div>

                    <div class="form-group full-width">
                        <label class="form-label" for="addressLine1">Address Line 1 <span class="required">*</span></label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-house"></i>
                            <input class="form-input" type="text" id="addressLine1" name="addressLine1" placeholder="House no., Building name, Street" required>
                        </div>
                    </div>

                    <div class="form-group full-width">
                        <label class="form-label" for="addressLine2">Address Line 2</label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-signs-post"></i>
                            <input class="form-input" type="text" id="addressLine2" name="addressLine2" placeholder="Landmark, Area (optional)">
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label" for="city">City <span class="required">*</span></label>
                            <div class="input-wrapper">
                                <i class="fa-solid fa-city"></i>
                                <input class="form-input" type="text" id="city" name="city" placeholder="e.g. Bengaluru" required>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label" for="pincode">Pincode <span class="required">*</span></label>
                            <div class="input-wrapper">
                                <i class="fa-solid fa-map-pin"></i>
                                <input class="form-input" type="text" id="pincode" name="pincode" placeholder="6-digit pincode" pattern="[0-9]{6}" required>
                            </div>
                        </div>
                    </div>

                    <div class="form-group full-width">
                        <label class="form-label" for="state">State <span class="required">*</span></label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-map"></i>
                            <select class="form-select" id="state" name="state" required>
                                <option value="" selected disabled>Select your state</option>
                                <option value="Karnataka">Karnataka</option>
                                <option value="Maharashtra">Maharashtra</option>
                                <option value="Tamil Nadu">Tamil Nadu</option>
                                <option value="Telangana">Telangana</option>
                                <option value="Delhi">Delhi</option>
                                <option value="Other">Other</option>
                            </select>
                        </div>
                    </div>

                    <label class="form-label">Save Address As</label>
                    <div class="address-type-group" id="addressTypeGroup">
                        <div class="address-type-pill">
                            <input type="radio" id="addressHome" name="addressType" value="home" checked>
                            <label for="addressHome"><i class="fa-solid fa-house"></i> Home</label>
                        </div>
                        <div class="address-type-pill">
                            <input type="radio" id="addressWork" name="addressType" value="work">
                            <label for="addressWork"><i class="fa-solid fa-briefcase"></i> Work</label>
                        </div>
                        <div class="address-type-pill">
                            <input type="radio" id="addressOther" name="addressType" value="other">
                            <label for="addressOther"><i class="fa-solid fa-location-dot"></i> Other</label>
                        </div>
                    </div>

                    <div class="form-group full-width" style="margin-bottom: 0;">
                        <label class="form-label" for="deliveryInstructions">Delivery Instructions</label>
                        <textarea class="form-textarea" id="deliveryInstructions" name="deliveryInstructions" placeholder="E.g. Ring the bell twice, leave at the door, etc."></textarea>
                    </div>
                </form>
            </div>

            <!-- DELIVERY PREFERENCES -->
            <div class="checkout-card" id="deliveryPreferencesCard">
                <h3 class="checkout-card-title">
                    <i class="fa-solid fa-truck-fast"></i> Delivery Preferences
                </h3>
                <div class="instruction-options" id="deliveryPreferences">
                    <label class="instruction-check">
                        <input type="checkbox" name="contactlessDelivery" id="contactlessDelivery">
                        Contactless delivery (leave at the door)
                    </label>
                    <label class="instruction-check">
                        <input type="checkbox" name="avoidCall" id="avoidCall">
                        Avoid calling, send a text instead
                    </label>
                    <label class="instruction-check">
                        <input type="checkbox" name="cutleryRequired" id="cutleryRequired" checked>
                        Send cutlery and napkins
                    </label>
                </div>
            </div>

            <!-- PAYMENT METHOD -->
            <div class="checkout-card" id="paymentMethodCard">
                <h3 class="checkout-card-title">
                    <i class="fa-solid fa-credit-card"></i> Payment Method
                </h3>
                <div class="payment-options" id="paymentOptions">
                    <div class="payment-option">
                        <input type="radio" id="payUpi" name="paymentMethod" value="upi" checked>
                        <label for="payUpi">
                            <div class="payment-icon"><i class="fa-solid fa-mobile-screen"></i></div>
                            <div class="payment-details">
                                <h4>UPI</h4>
                                <p>Pay via Google Pay, PhonePe, Paytm</p>
                            </div>
                            <div class="payment-radio-indicator"></div>
                        </label>
                    </div>

                    <div class="payment-option">
                        <input type="radio" id="payCard" name="paymentMethod" value="card">
                        <label for="payCard">
                            <div class="payment-icon"><i class="fa-regular fa-credit-card"></i></div>
                            <div class="payment-details">
                                <h4>Credit / Debit Card</h4>
                                <p>Visa, Mastercard, RuPay accepted</p>
                            </div>
                            <div class="payment-radio-indicator"></div>
                        </label>
                    </div>

                    <div class="payment-option">
                        <input type="radio" id="payCod" name="paymentMethod" value="cod">
                        <label for="payCod">
                            <div class="payment-icon"><i class="fa-solid fa-money-bill-wave"></i></div>
                            <div class="payment-details">
                                <h4>Cash on Delivery</h4>
                                <p>Pay when your order arrives</p>
                            </div>
                            <div class="payment-radio-indicator"></div>
                        </label>
                    </div>
                </div>
            </div>
        </div>

        <!-- RIGHT COLUMN: ORDER SUMMARY -->
        <div class="summary-panel" id="summaryPanel">
            <div class="summary-card" id="orderSummaryCard">
                <h2><i class="fa-solid fa-receipt"></i> Order Summary</h2>

				<% 
					Cart cart = (Cart)session.getAttribute("cart"); 
					
					double itemTotal = 0;
					double deliveryCharges = 40;
					double gst = 45;
		
					
					if(cart != null && !cart.getItems().isEmpty())
					{
						for(CartItem item: cart.getItems().values())
						{
							 itemTotal = itemTotal + item.getTotalPrice();
						}
					}
						double grandTotal = itemTotal + deliveryCharges + gst;
					
						session.setAttribute("grandTotal", grandTotal);
				%>

				<%
				if(cart != null && !cart.getItems().isEmpty())
				{
					for(CartItem item: cart.getItems().values())
					{
				%>		
	                <div class="order-items-list" id="orderItemsList">
                    <div class="order-item" id="orderItem-1">

                        <div class="order-item-info">
                            <h4><%= item.getName() %></h4>
                             <span>Qty: <%= item.getQty() %> &times; ₹<%=item.getPrice() %></span>
                        </div>
                        <div class="order-item-price">₹<%= item.getTotalPrice() %></div>
                    </div>
                    </div>
						
				<%		
					}
				}	
				%>

				 <div class="summary-row">
                    <span>Item Total</span>
                    <span id="itemTotal">₹<%= itemTotal %></span>
                </div>
                <div class="summary-row">
                    <span>Delivery Partner Fee</span>
                    <span id="deliveryFee">₹<%= deliveryCharges %></span>
                </div>
                <div class="summary-row">
                    <span>Govt Taxes &amp; Restaurant Charges</span>
                     <span id="taxesAndCharges">₹<%= gst %></span>
                </div>

                <div class="summary-row total">
                    <span>To Pay</span>
                    <span class="total-price" id="totalToPay">₹<%= grandTotal %></span>
                </div>

                <div class="eta-banner">
                    <i class="fa-regular fa-clock"></i>
                    Estimated delivery in 30–35 minutes
                </div>
            

            <div href="orderConfirmation.jsp" class="checkout-card" style="padding: 24px;">
                <button type="submit" form="deliveryInfoForm" class="place-order-btn" id="placeOrderBtn">
                    Place Order <i class="fa-solid fa-arrow-right"></i>
                </button>
                <div class="secure-note">
                    <i class="fa-solid fa-shield-halved"></i> Safe and secure payments
                </div>
            </div>

            <a href="cart.jsp" class="back-to-cart">
                <i class="fa-solid fa-arrow-left"></i> Back to Cart
            </a>
        </div>
    </div>

    <!-- FOOTER -->
    <footer>
        <p>&copy; 2026 Foodify. All rights reserved.</p>
    </footer>

</body>
</html>