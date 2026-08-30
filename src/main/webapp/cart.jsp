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
    <title>Foodify - Your Cart</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #FC8019;
            --primary-gradient: linear-gradient(135deg, #FC8019 0%, #FF6B35 100%);
            --bg-color: #F8F8F8;
            --card-bg: #FFFFFF;
            --text-main: #2D2D2D;
            --text-muted: #7E7E7E;
            --rating-green: #16A34A;
            --border-radius: 16px;
            --shadow-soft: 0 10px 30px rgba(0, 0, 0, 0.04);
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
        }

        .nav-links a:hover,
        .nav-links a.active {
            color: var(--primary);
            background: rgba(252, 128, 25, 0.05);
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

        /* ── PAGE WRAPPER ── */
        .page-wrapper {
            max-width: 1200px;
            width: 90%;
            margin: 40px auto;
            flex-grow: 1;
        }

        /* ── PAGE HEADING ── */
        .page-heading {
            display: flex;
            align-items: center;
            gap: 14px;
            margin-bottom: 30px;
        }

        .page-heading i {
            color: var(--primary);
            font-size: 28px;
        }

        .page-heading h1 {
            font-size: 28px;
            font-weight: 800;
            color: var(--text-main);
        }

        /* ── TWO-COLUMN GRID ── */
        .cart-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 30px;
            align-items: start;
        }

        /* ── LEFT: ITEMS SECTION ── */
        .cart-items-section {
            background: var(--card-bg);
            border-radius: var(--border-radius);
            padding: 30px;
            box-shadow: var(--shadow-soft);
        }

        .cart-items-section h2 {
            font-size: 18px;
            font-weight: 700;
            color: var(--text-main);
            margin-bottom: 20px;
            padding-bottom: 14px;
            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        /* ── SINGLE CART ITEM ROW ── */
        .cart-item-row {
            display: grid;
            grid-template-columns: 2fr auto auto;
            align-items: center;
            gap: 20px;
            padding: 20px 0;
            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
        }

        .cart-item-row:last-child {
            border-bottom: none;
            padding-bottom: 0;
        }

        /* Item info */
        .cart-item-info .item-name {
            font-size: 17px;
            font-weight: 700;
            color: var(--text-main);
            margin-bottom: 4px;
        }

        .cart-item-info .item-unit-price {
            font-size: 13px;
            color: var(--text-muted);
            margin-bottom: 8px;
        }

        .cart-item-info .item-subtotal {
            font-size: 16px;
            font-weight: 700;
            color: var(--primary);
        }

        /* ── QUANTITY FORM ── */
        .quantity-form {
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .qty-display {
            width: 40px;
            height: 36px;
            border: 1px solid rgba(0, 0, 0, 0.1);
            border-radius: 8px;
            background: #FAFAFA;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 15px;
            color: var(--text-main);
        }

        .qty-btn {
            width: 36px;
            height: 36px;
            border: 1px solid rgba(0, 0, 0, 0.1);
            border-radius: 8px;
            background: white;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
            font-weight: 700;
            color: var(--primary);
            cursor: pointer;
            text-decoration: none;
            transition: var(--transition);
        }

        .qty-btn:hover {
            background: rgba(252, 128, 25, 0.08);
            border-color: var(--primary);
        }

        /* Hidden fields inside form */
        .qty-form-inline {
            display: inline;
        }

        /* ── REMOVE FORM ── */
        .remove-form {
            display: inline;
        }

        .remove-btn {
            background: none;
            border: 1px solid transparent;
            color: #FF4E4E;
            cursor: pointer;
            font-size: 13px;
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 7px 12px;
            border-radius: 8px;
            transition: var(--transition);
        }

        .remove-btn:hover {
            background: rgba(255, 78, 78, 0.07);
            border-color: rgba(255, 78, 78, 0.2);
        }

        /* ── EMPTY CART STATE ── */
        .empty-cart {
            text-align: center;
            padding: 60px 30px;
        }

        .empty-cart i {
       
            font-size: 80px;
            color: var(--primary);
            margin-bottom: 20px;
            display: block;
        }

        .empty-cart h2 {
            font-size: 22px;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .empty-cart p {

            color: var(--text-muted);
            margin-bottom: 28px;
        }

        /* ── RIGHT: BILL SUMMARY ── */
        .summary-panel {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .bill-card {
            background: var(--card-bg);
            border-radius: var(--border-radius);
            padding: 28px;
            box-shadow: var(--shadow-soft);
        }

        .bill-card h2 {
            font-size: 18px;
            font-weight: 700;
            color: var(--text-main);
            margin-bottom: 20px;
            padding-bottom: 14px;
            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
        }

        .bill-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 12px;
            font-size: 14px;
            color: var(--text-muted);
        }

        .bill-row:last-child {
            margin-bottom: 0;
        }

        .bill-row.total {
            margin-top: 18px;
            padding-top: 16px;
            border-top: 1px dashed rgba(0, 0, 0, 0.1);
            font-size: 17px;
            font-weight: 800;
            color: var(--text-main);
        }

        .bill-row.total .amount {
            font-size: 22px;
            color: var(--primary);
        }

        /* ── ACTION BUTTONS ── */
        .action-buttons {
            display: flex;
            flex-direction: column;
            gap: 14px;
        }

        .btn-checkout {
            width: 100%;
            background: var(--primary-gradient);
            color: white;
            border: none;
            padding: 16px 24px;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            font-family: 'Poppins', sans-serif;
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            text-decoration: none;
            box-shadow: 0 10px 20px rgba(252, 128, 25, 0.15);
        }

        .btn-checkout:hover {
            transform: translateY(-3px);
            box-shadow: 0 16px 30px rgba(252, 128, 25, 0.25);
        }

        .btn-add-more {
            width: 100%;
            background: white;
            color: var(--primary);
            border: 2px solid var(--primary);
            padding: 14px 24px;
            border-radius: 12px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            text-decoration: none;
        }

        .btn-add-more:hover {
            background: rgba(252, 128, 25, 0.04);
            transform: translateY(-2px);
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
            .cart-grid {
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

            .cart-item-row {
                grid-template-columns: 1fr;
                gap: 14px;
            }

            .cart-items-section {
                padding: 20px;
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
    <!-- ── NAVBAR ── -->
    <nav>
        <a href="restaurant" class="logo">Foodify</a>
        <div class="nav-links">
            <a href="restaurant">Home</a>
            <a href="login.html">Sign In</a>
            <a href="cart.jsp" class="active">
                <i class="fa-solid fa-cart-shopping"></i> Cart
            </a>
            <a href="profile.jsp">
				<span class="nav-avatar"><%= initialLetter %></span>Profile
			</a>
        </div>
    </nav>

    <!-- ── PAGE CONTENT ── -->
    <div class="page-wrapper">

        <div class="page-heading">
            <i class="fa-solid fa-cart-shopping"></i>
            <h1>Your Food Cart</h1>
        </div>

        <%
            Cart cart = (Cart) session.getAttribute("cart");
            Integer restaurantId = (Integer) session.getAttribute("restaurantId");

            double grandTotal = 0.0;
            double deliveryFee = 40.0;
            double taxes = Math.round(grandTotal * 0.05 + 5);
            if (cart != null && !cart.getItems().isEmpty()) {

            double toPay = grandTotal + deliveryFee + taxes;

        %>


        <div class="cart-grid">

            <!-- ── LEFT COLUMN: CART ITEMS ── -->
            <div class="cart-items-section">
                <h2>
                    <i class="fa-solid fa-bag-shopping"></i>
                    Items in Your Cart
                </h2>

                <% for (CartItem item : cart.getItems().values()) { 
                	grandTotal = grandTotal + item.getTotalPrice();
                

                %>
                   
                <div class="cart-item-row">

                    <!-- Item Name, Price & Subtotal -->
                    <div class="cart-item-info">
                        <p class="item-name"><%= item.getName() %></p>
                        <p class="item-unit-price">₹<%= item.getPrice() %> per item</p>
                        <p class="item-subtotal">₹<%= item.getTotalPrice() %></p>
                    </div>

                    <!-- Quantity Update (Decrease) -->
                    <div class="quantity-form">
                        <!-- Decrease Qty -->
                        <form action="cartServlet" method="post" class="qty-form-inline">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                            <input type="hidden" name="qty" value="<%= item.getQty() - 1 %>">
                            <input type="hidden" name="restaurantId" value="<%= restaurantId != null ? restaurantId : item.getRestaurantId() %>">
                            <button type="submit" class="qty-btn" title="Decrease quantity">&#8722;</button>
                        </form>

                        <!-- Current Quantity Display -->
                        <div class="qty-display"><%= item.getQty() %></div>

                        <!-- Increase Qty -->
                        <form action="cartServlet" method="post" class="qty-form-inline">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                            <input type="hidden" name="qty" value="<%= item.getQty() + 1 %>">
                            <input type="hidden" name="restaurantId" value="<%= restaurantId != null ? restaurantId : item.getRestaurantId() %>">
                            <button type="submit" class="qty-btn" title="Increase quantity">&#43;</button>
                        </form>
                    </div>

                    <!-- Remove Item -->
                    <form action="cartServlet" method="post" class="remove-form">
                        <input type="hidden" name="action" value="remove">
                        <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                        <input type="hidden" name="restaurantId" value="<%= restaurantId != null ? restaurantId : item.getRestaurantId() %>">
                        <button type="submit" class="remove-btn">
                            <i class="fa-solid fa-trash-can"></i> Remove
                        </button>
                    </form>

                </div>
                <% } %>
            </div>

            <!-- ── RIGHT COLUMN: BILL & ACTIONS ── -->
            <div class="summary-panel">

                <!-- Bill Details Card -->
                <div class="bill-card">
                    <h2>Bill Details</h2>

                    <div class="bill-row">
                        <span>Item Total</span>
                        <span>&#8377;<%= grandTotal %></span>
                    </div>
                    <div class="bill-row">
                        <span>Delivery Partner Fee</span>
                        <span>&#8377;<%= deliveryFee %></span>
                    </div>
                    <div class="bill-row">
                        <span>Govt Taxes &amp; Charges</span>
                        <span>&#8377;<%= taxes %></span>
                    </div>
                    <div class="bill-row total">
                        <span>To Pay</span>
 						<span class="amount">&#8377;<%= toPay = grandTotal + deliveryFee + taxes %></span>
                    </div>
                </div>

                <!-- Action Buttons -->
                <div class="action-buttons">
                    <a class="btn-add-more" href="menu?restaurantId=<%= restaurantId %>">
                        <i class="fa-solid fa-plus"></i> Add More Items
                    </a>
                    <a href="checkout.jsp" class="btn-checkout">
                        Proceed to Checkout <i class="fa-solid fa-arrow-right"></i>
                    </a>
                </div>

            </div>
        </div>

        <% } else { %>

        <!-- ── EMPTY CART STATE ── -->
        <div class="bill-card">
            <div class="empty-cart">
                <i class="fa-solid fa-cart-shopping"></i>
                <h2>Your Cart is Empty</h2>
                <p>Looks like you haven't added anything yet. Explore top restaurants and order something delicious!</p>
                <a href="restaurant" class="btn-checkout" style="display:inline-flex; width:auto; padding: 1px 0px 1px 0px;font-size: 22px;">
                    <i class="fa-solid fa-utensils"></i> Explore Restaurants
                </a>
            </div>
        </div>

        <% } %>

    </div>

    <!-- ── FOOTER ── -->
    <footer>
        <p>&copy; 2026 Foodify. All rights reserved.</p>
    </footer>

</body>
</html>