<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>
<%@ page import="com.tap.model.Cart" %>
<%@ page import="com.tap.model.CartItem" %>
<%@ page import="com.tap.model.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Foodify - Order Confirmed!</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* ─────────────────────────────────────────
           VARIABLES
        ───────────────────────────────────────── */
        :root {
            --primary:          #FC8019;
            --primary-gradient: linear-gradient(135deg, #FC8019 0%, #FF6B35 100%);
            --bg-color:         #F8F8F8;
            --card-bg:          #FFFFFF;
            --text-main:        #2D2D2D;
            --text-muted:       #7E7E7E;
            --green:            #16A34A;
            --border-radius:    16px;
            --shadow-soft:      0 10px 30px rgba(0,0,0,0.05);
            --transition:       all 0.35s cubic-bezier(0.16,1,0.3,1);
        }

        /* ─────────────────────────────────────────
           RESET
        ───────────────────────────────────────── */
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Poppins',sans-serif; }

        body {
            background: var(--bg-color);
            color: var(--text-main);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            overflow-x: hidden;
        }

        /* ─────────────────────────────────────────
           NAVBAR
        ───────────────────────────────────────── */
        nav {
            height: 80px;
            background: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 80px;
            box-shadow: 0 4px 20px rgba(0,0,0,.03);
            position: sticky;
            top: 0;
            z-index: 1000;
            border-bottom: 1px solid rgba(0,0,0,0.02);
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

        .nav-links { display:flex; align-items:center; gap:4px; }

        .nav-links a {
            text-decoration: none;
            color: var(--text-main);
            font-size: 15px;
            font-weight: 500;
            padding: 8px 16px;
            border-radius: 30px;
            transition: var(--transition);
        }

        .nav-links a:hover {
            color: var(--primary);
            background: rgba(252,128,25,0.05);
        }

        .nav-links a[href*="profile"] {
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

        /* ─────────────────────────────────────────
           PROGRESS STEPS
        ───────────────────────────────────────── */
        .progress-bar {
            background: white;
            border-bottom: 1px solid rgba(0,0,0,0.07);
            padding: 18px 80px;
        }

        .steps {
            display: flex;
            align-items: center;
            justify-content: center;
            max-width: 600px;
            margin: 0 auto;
        }

        .step {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 6px;
            flex: 1;
            position: relative;
        }

        .step:not(:last-child)::after {
            content: '';
            position: absolute;
            top: 18px;
            left: 60%;
            width: 80%;
            height: 2px;
            background: var(--green);
        }

        .step-circle {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
            font-weight: 700;
            background: var(--green);
            border: 2px solid var(--green);
            color: white;
            z-index: 1;
        }

        .step-label {
            font-size: 12px;
            font-weight: 600;
            color: var(--green);
        }

        /* ─────────────────────────────────────────
           SCOOTER ANIMATION STAGE
        ───────────────────────────────────────── */
        .scooter-stage {
            width: 100%;
            height: 90px;
            overflow: hidden;
            position: relative;
            background: linear-gradient(135deg, rgba(252,128,25,0.04) 0%, rgba(255,107,53,0.07) 100%);
            border-bottom: 1px solid rgba(252,128,25,0.1);
        }

        /* Road dashes */
        .road-line {
            position: absolute;
            bottom: 22px;
            left: 0;
            width: 100%;
            height: 3px;
            background: repeating-linear-gradient(
                90deg,
                rgba(252,128,25,0.25) 0px,
                rgba(252,128,25,0.25) 40px,
                transparent 40px,
                transparent 80px
            );
            animation: roadScroll 0.8s linear infinite;
        }

        @keyframes roadScroll {
            from { background-position: 0 0; }
            to   { background-position: 80px 0; }
        }

        /* Scooter emoji rider */
        .scooter {
            position: absolute;
            bottom: 24px;
            font-size: 42px;
            line-height: 1;
            animation: scooterRide 3.2s cubic-bezier(0.22,1,0.36,1) forwards;
        }

        @keyframes scooterRide {
            0%   { left: -80px;  opacity: 0; transform: scale(0.8); }
            8%   { opacity: 1;   transform: scale(1); }
            75%  { left: 48%;    transform: scale(1) scaleX(1); }
            80%  { left: 50%;    transform: scale(1.12) scaleX(1); }
            100% { left: 50%;    transform: scale(1) scaleX(1); }
        }

        /* Speed lines behind scooter */
        .speed-lines {
            position: absolute;
            bottom: 42px;
            animation: speedFade 3.2s cubic-bezier(0.22,1,0.36,1) forwards;
        }

        @keyframes speedFade {
            0%   { left: -120px; opacity: 0; }
            8%   { opacity: 1; }
            74%  { left: calc(48% - 80px); opacity: 0.8; }
            100% { left: calc(50% - 80px); opacity: 0; }
        }

        .speed-lines span {
            display: block;
            height: 2px;
            border-radius: 2px;
            background: linear-gradient(90deg, transparent, rgba(252,128,25,0.5));
            margin-bottom: 4px;
        }

        .speed-lines span:nth-child(1) { width: 55px; }
        .speed-lines span:nth-child(2) { width: 40px; margin-left: 8px; }
        .speed-lines span:nth-child(3) { width: 65px; }

        /* Bounce wheels */
        @keyframes wheelBounce {
            0%, 100% { transform: translateY(0); }
            50%       { transform: translateY(-2px); }
        }

        /* ─────────────────────────────────────────
           CONFETTI / SPARKLES
        ───────────────────────────────────────── */
        .confetti-wrap {
            position: fixed;
            top: 0; left: 0;
            width: 100%; height: 100%;
            pointer-events: none;
            z-index: 0;
            overflow: hidden;
        }

        .spark {
            position: absolute;
            width: 8px;
            height: 8px;
            border-radius: 50%;
            opacity: 0;
            animation: sparkFall 2.8s ease-in forwards;
        }

        /* Individual spark positions and colours */
        .spark:nth-child(1)  { left:5%;  top:-10%; background:#FC8019; animation-delay:2.4s; width:10px; height:10px; }
        .spark:nth-child(2)  { left:12%; top:-5%;  background:#FFD700; animation-delay:2.6s; }
        .spark:nth-child(3)  { left:20%; top:-8%;  background:#FF6B35; animation-delay:2.5s; width:6px; height:6px; }
        .spark:nth-child(4)  { left:28%; top:-12%; background:#16A34A; animation-delay:2.7s; width:12px; height:12px; }
        .spark:nth-child(5)  { left:35%; top:-6%;  background:#FC8019; animation-delay:2.45s;}
        .spark:nth-child(6)  { left:42%; top:-9%;  background:#FFD700; animation-delay:2.55s; width:10px; height:10px; }
        .spark:nth-child(7)  { left:50%; top:-4%;  background:#FF6B35; animation-delay:2.5s; }
        .spark:nth-child(8)  { left:58%; top:-11%; background:#6366F1; animation-delay:2.6s; width:9px; height:9px; }
        .spark:nth-child(9)  { left:65%; top:-7%;  background:#FC8019; animation-delay:2.65s;}
        .spark:nth-child(10) { left:72%; top:-5%;  background:#FFD700; animation-delay:2.5s; width:7px; height:7px; }
        .spark:nth-child(11) { left:80%; top:-9%;  background:#16A34A; animation-delay:2.7s; }
        .spark:nth-child(12) { left:88%; top:-6%;  background:#FF6B35; animation-delay:2.55s; width:11px; height:11px; }
        .spark:nth-child(13) { left:94%; top:-8%;  background:#FC8019; animation-delay:2.4s; }
        .spark:nth-child(14) { left:8%;  top:-14%; background:#6366F1; animation-delay:2.8s; width:6px; height:6px; }
        .spark:nth-child(15) { left:55%; top:-13%; background:#FFD700; animation-delay:2.75s; width:9px; height:9px; }
        .spark:nth-child(16) { left:78%; top:-15%; background:#FC8019; animation-delay:2.9s; }
        .spark:nth-child(17) { left:32%; top:-16%; background:#FF6B35; animation-delay:2.85s; width:8px; height:8px; }
        .spark:nth-child(18) { left:48%; top:-18%; background:#16A34A; animation-delay:3.0s; width:12px; height:12px; }

        /* Star-shaped sparks */
        .spark.star {
            border-radius: 0;
            width: 14px; height: 14px;
            clip-path: polygon(50% 0%,61% 35%,98% 35%,68% 57%,79% 91%,50% 70%,21% 91%,32% 57%,2% 35%,39% 35%);
        }

        .spark.star:nth-child(19) { left:15%; top:-10%; background:#FFD700; animation-delay:2.6s; }
        .spark.star:nth-child(20) { left:45%; top:-12%; background:#FC8019; animation-delay:2.8s; }
        .spark.star:nth-child(21) { left:70%; top:-8%;  background:#FFD700; animation-delay:2.5s; }
        .spark.star:nth-child(22) { left:88%; top:-14%; background:#FF6B35; animation-delay:2.9s; }

        @keyframes sparkFall {
            0%   { opacity: 0;   transform: translateY(0)  rotate(0deg)   scale(0.4); }
            15%  { opacity: 1;   transform: translateY(40px) rotate(45deg)  scale(1);   }
            80%  { opacity: 0.9; transform: translateY(92vh) rotate(380deg) scale(0.8); }
            100% { opacity: 0;   transform: translateY(100vh) rotate(540deg) scale(0.3); }
        }

        /* ─────────────────────────────────────────
           MAIN CONFIRMATION CARD
        ───────────────────────────────────────── */
        .page-wrapper {
            max-width: 900px;
            width: 90%;
            margin: 36px auto;
            flex-grow: 1;
            position: relative;
            z-index: 1;
        }

        .confirm-card {
            background: var(--card-bg);
            border-radius: var(--border-radius);
            padding: 50px 40px 40px;
            box-shadow: var(--shadow-soft);
            text-align: center;
            animation: cardReveal 0.6s ease 3.0s both;
        }

        @keyframes cardReveal {
            from { opacity:0; transform: translateY(30px) scale(0.97); }
            to   { opacity:1; transform: translateY(0)    scale(1);    }
        }

        /* Big animated checkmark */
        .check-wrap {
            width: 96px;
            height: 96px;
            border-radius: 50%;
            background: linear-gradient(135deg, #16A34A, #22C55E);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 28px;
            box-shadow: 0 12px 30px rgba(22,163,74,0.3);
            animation: checkBounce 0.7s cubic-bezier(0.34,1.56,0.64,1) 3.0s both;
        }

        @keyframes checkBounce {
            0%   { opacity:0; transform: scale(0.2) rotate(-30deg); }
            70%  { transform: scale(1.15) rotate(5deg); }
            100% { opacity:1; transform: scale(1)    rotate(0deg);  }
        }

        .check-wrap i {
            font-size: 44px;
            color: white;
        }

        /* "Order Confirmed!" headline */
        .confirm-title {
            font-size: 36px;
            font-weight: 800;
            color: var(--text-main);
            margin-bottom: 10px;
            animation: textPop 0.6s cubic-bezier(0.34,1.56,0.64,1) 3.3s both;
        }

        .confirm-title span {
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .confirm-subtitle {
            font-size: 16px;
            color: var(--text-muted);
            margin-bottom: 36px;
            animation: textPop 0.6s ease 3.5s both;
        }

        @keyframes textPop {
            from { opacity:0; transform: translateY(16px); }
            to   { opacity:1; transform: translateY(0);    }
        }

        /* Delivery time pill */
        .delivery-eta {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background: rgba(252,128,25,0.07);
            border: 1.5px solid rgba(252,128,25,0.2);
            color: var(--primary);
            font-weight: 700;
            font-size: 16px;
            padding: 12px 28px;
            border-radius: 50px;
            margin-bottom: 40px;
            animation: textPop 0.6s ease 3.7s both;
        }

        .delivery-eta i { font-size: 20px; }

        /* ─────────────────────────────────────────
           ORDER DETAILS TABLE
        ───────────────────────────────────────── */
        .order-details {
            background: #FAFAFA;
            border-radius: 12px;
            padding: 24px;
            text-align: left;
            margin-bottom: 28px;
            animation: textPop 0.6s ease 3.9s both;
        }

        .order-details h3 {
            font-size: 16px;
            font-weight: 700;
            color: var(--text-main);
            margin-bottom: 18px;
            padding-bottom: 12px;
            border-bottom: 1px solid rgba(0,0,0,0.07);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .order-details h3 i { color: var(--primary); font-size: 15px; }

        .order-detail-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 9px 0;
            font-size: 14px;
            border-bottom: 1px solid rgba(0,0,0,0.04);
        }

        .order-detail-row:last-child { border-bottom: none; }

        .order-detail-row .label {
            color: var(--text-muted);
            font-weight: 500;
        }

        .order-detail-row .value {
            font-weight: 700;
            color: var(--text-main);
        }

        .value.orange { color: var(--primary); font-size: 16px; }
        .value.green  { color: var(--green); }

        /* ─────────────────────────────────────────
           ITEMS LIST
        ───────────────────────────────────────── */
        .items-section {
            background: #FAFAFA;
            border-radius: 12px;
            padding: 24px;
            text-align: left;
            margin-bottom: 28px;
            animation: textPop 0.6s ease 4.1s both;
        }

        .items-section h3 {
            font-size: 16px;
            font-weight: 700;
            color: var(--text-main);
            margin-bottom: 16px;
            padding-bottom: 12px;
            border-bottom: 1px solid rgba(0,0,0,0.07);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .items-section h3 i { color: var(--primary); font-size: 15px; }

        .ordered-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 9px 0;
            font-size: 14px;
            border-bottom: 1px dashed rgba(0,0,0,0.07);
        }

        .ordered-item:last-child { border-bottom: none; }

        .ordered-item-name { font-weight: 600; color: var(--text-main); }
        .ordered-item-qty  { font-size: 12px; color: var(--text-muted); margin-top: 2px; }
        .ordered-item-price { font-weight: 700; color: var(--primary); }

        /* ─────────────────────────────────────────
           ACTION BUTTONS
        ───────────────────────────────────────── */
        .action-group {
            display: flex;
            gap: 16px;
            justify-content: center;
            flex-wrap: wrap;
            animation: textPop 0.6s ease 4.3s both;
        }

        .btn-primary-action {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background: var(--primary-gradient);
            color: white;
            text-decoration: none;
            padding: 14px 32px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 15px;
            box-shadow: 0 10px 24px rgba(252,128,25,0.2);
            transition: var(--transition);
        }

        .btn-primary-action:hover {
            transform: translateY(-3px);
            box-shadow: 0 16px 30px rgba(252,128,25,0.3);
        }

        .btn-secondary-action {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background: white;
            color: var(--primary);
            text-decoration: none;
            padding: 14px 32px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 15px;
            border: 2px solid var(--primary);
            transition: var(--transition);
        }

        .btn-secondary-action:hover {
            background: rgba(252,128,25,0.04);
            transform: translateY(-2px);
        }

        /* ─────────────────────────────────────────
           FOOTER
        ───────────────────────────────────────── */
        footer {
            background: #1A1A1A;
            color: white;
            padding: 36px 24px 20px;
            text-align: center;
            margin-top: auto;
        }

        footer p { color: #7E7E7E; font-size: 13px; }

        /* ─────────────────────────────────────────
           RESPONSIVE
        ───────────────────────────────────────── */
        @media (max-width: 768px) {
            nav { padding: 0 20px; height: 70px; }
            .logo { font-size: 24px; }
            .logo::before { font-size: 20px; }
            .nav-links a { font-size: 13px; padding: 6px 10px; }
            .progress-bar { padding: 16px 20px; }
            .page-wrapper { width: 95%; margin: 20px auto; }
            .confirm-card { padding: 36px 20px 28px; }
            .confirm-title { font-size: 26px; }
            .action-group { flex-direction: column; align-items: stretch; }
            .btn-primary-action,
            .btn-secondary-action { justify-content: center; }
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

    <!-- ── CONFETTI LAYER ── -->
    <div class="confetti-wrap">
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark"></div>
        <div class="spark star"></div>
        <div class="spark star"></div>
        <div class="spark star"></div>
        <div class="spark star"></div>
    </div>

    <!-- ── NAVBAR ── -->
    <nav>
        <a href="restaurant" class="logo">Foodify</a>
        <div class="nav-links">
            <a href="restaurant">Home</a>
            <a href="cart.jsp"><i class="fa-solid fa-cart-shopping"></i> Cart</a>
            <a href="profile.jsp">
                <span class="nav-avatar"><%= initialLetter %></span>Profile
            </a>
        </div>
    </nav>

    <!-- ── PROGRESS STEPS ── -->
    <div class="progress-bar">
        <div class="steps">
            <div class="step">
                <div class="step-circle"><i class="fa-solid fa-check"></i></div>
                <span class="step-label">Cart</span>
            </div>
            <div class="step">
                <div class="step-circle"><i class="fa-solid fa-check"></i></div>
                <span class="step-label">Checkout</span>
            </div>
            <div class="step">
                <div class="step-circle"><i class="fa-solid fa-check"></i></div>
                <span class="step-label">Confirmed</span>
            </div>
        </div>
    </div>

    <!-- ── DELIVERY SCOOTER ANIMATION ── -->
    <div class="scooter-stage">
        <div class="road-line"></div>
        <div class="speed-lines">
            <span></span>
            <span></span>
            <span></span>
        </div>
        <div class="scooter">🛵</div>
    </div>

    <!-- ── PAGE CONTENT ── -->
    <div class="page-wrapper">

        <%
            Cart cart              = (Cart) session.getAttribute("cart");
            User user              = (User) session.getAttribute("loggedInUser");
            Map<Integer,CartItem> cartItems = (cart != null) ? cart.getItems() : null;

            /* Pick up totals the checkout form passed as request attributes
               (your placeOrder servlet should set these before forwarding) */
            String totalAmountStr = (String) request.getAttribute("totalAmount");
            String paymentMethod  = (String) request.getAttribute("paymentMethod");
            String deliveryAddr   = (String) request.getAttribute("deliveryAddress");
            String fullName       = (String) request.getAttribute("fullName");

            double totalAmount = (totalAmountStr != null) ? Double.parseDouble(totalAmountStr) : 0.0;

            /* Fallback: recompute from session cart if servlet didn't forward */
            if (totalAmount == 0.0 && cartItems != null) {
                double sub = 0;
                for (CartItem ci : cartItems.values()) sub += ci.getTotalPrice();
                totalAmount = sub + 40 + Math.round(sub * 0.05 + 5);
            }

            if (paymentMethod  == null) paymentMethod  = "COD";
            if (fullName       == null) fullName        = (user != null) ? user.getUserName() : "Customer";
            if (deliveryAddr   == null) deliveryAddr    = (user != null && user.getAddress() != null)
                                                            ? user.getAddress() : "Your delivery address";

            /* Simulated order ID (replace with real DB order ID when servlet forwards it) */
            String orderId = (String) request.getAttribute("orderId");
            if (orderId == null) orderId = "FDY-" + (int)(Math.random()*90000+10000);
        %>

        <div class="confirm-card">

            <!-- Animated Checkmark -->
            <div class="check-wrap">
                <i class="fa-solid fa-check"></i>
            </div>

            <!-- Headline -->
            <h1 class="confirm-title">
                <span>Order Confirmed!</span> 🎉
            </h1>
            <p class="confirm-subtitle">
                Your food is being prepared and will be on its way shortly.
            </p>

            <!-- ETA Pill -->
            <div class="delivery-eta">
                <i class="fa-solid fa-clock"></i>
                Estimated Delivery: <strong>30 – 45 mins</strong>
            </div>

            <!-- Order Details -->
            <div class="order-details">
                <h3><i class="fa-solid fa-receipt"></i> Order Details</h3>

                <div class="order-detail-row">
                    <span class="label">Order ID</span>
                    <span class="value orange"><%= orderId %></span>
                </div>
                <div class="order-detail-row">
                    <span class="label">Delivering to</span>
                    <span class="value"><%= fullName %></span>
                </div>
                <div class="order-detail-row">
                    <span class="label">Address</span>
                    <span class="value"><%= deliveryAddr %></span>
                </div>
                <div class="order-detail-row">
                    <span class="label">Payment</span>
                    <span class="value green">
                        <%
                            if ("COD".equals(paymentMethod))       out.print("Cash on Delivery");
                            else if ("UPI".equals(paymentMethod))  out.print("UPI");
                            else                                   out.print("Card");
                        %>
                    </span>
                </div>
                <div class="order-detail-row">
                    <span class="label">Total Paid</span>
                    <span class="value orange">&#8377;<%= totalAmount %></span>
                </div>
            </div>

            <!-- Items Ordered -->
            <% if (cartItems != null && !cartItems.isEmpty()) { %>
            <div class="items-section">
                <h3><i class="fa-solid fa-bag-shopping"></i> Items Ordered</h3>
                <% for (CartItem item : cartItems.values()) { %>
                <div class="ordered-item">
                    <div>
                        <div class="ordered-item-name"><%= item.getName() %></div>
                        <div class="ordered-item-qty">Qty: <%= item.getQty() %> &times; &#8377;<%= item.getPrice() %></div>
                    </div>
                    <div class="ordered-item-price">&#8377;<%= item.getTotalPrice() %></div>
                </div>
                <% } %>
            </div>
            <% } %>

            <!-- Action Buttons -->
            <div class="action-group">
                <a href="restaurant" class="btn-primary-action">
                    <i class="fa-solid fa-utensils"></i> Order Again
                </a>
                <a href="restaurant" class="btn-secondary-action">
                    <i class="fa-solid fa-house"></i> Go to Home
                </a>
            </div>

        </div>
    </div>

    <!-- ── FOOTER ── -->
    <footer>
        <p>&copy; 2026 Foodify. All rights reserved.</p>
    </footer>

</body>
</html>
