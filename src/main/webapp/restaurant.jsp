<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import = "java.util.List, com.tap.model.Restaurant, com.tap.model.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Foodify - Premium Food Delivery</title>

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

<!-- Font Awesome Icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
/* Reset and Theme Variables */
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
}

/* NAVBAR */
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
}

.logo::before {
	content: '\f2e7'; /* FontAwesome food icon */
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

.menu a:hover {
	color: var(--primary);
	background: rgba(252, 128, 25, 0.05);
}

/* Dynamic styling for cart/profile links */
.menu a[href*="cart"], .menu a:nth-child(4), .menu a[href*="profile"] {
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

.menu a[href*="cart"]::before {
	content: '\f07a';
	font-family: 'Font Awesome 6 Free';
	font-weight: 900;
}

/* Hero Section */
.hero {
	background: linear-gradient(135deg, rgba(252, 128, 25, 0.04) 0%, rgba(255, 107, 53, 0.06) 100%);
	padding: 60px 24px;
	text-align: center;
}

.hero-content {
	max-width: 800px;
	margin: 0 auto;
}

.hero h1 {
	font-size: 40px;
	font-weight: 800;
	margin-bottom: 12px;
	letter-spacing: -0.5px;
}

.hero h1 span {
	background: var(--primary-gradient);
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
}

.hero p {
	color: var(--text-muted);
	font-size: 16px;
	margin-bottom: 24px;
}

/* Heading & Section Title */
.heading {
	max-width: 1200px;
	margin: 40px auto 20px;
	padding: 0 40px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.heading h1 {
	font-size: 24px;
	color: var(--text-main);
	font-weight: 700;
	position: relative;
	padding-bottom: 6px;
}

.heading h1::after {
	content: '';
	position: absolute;
	bottom: 0;
	left: 0;
	width: 50px;
	height: 4px;
	background: var(--primary-gradient);
	border-radius: 2px;
}

.heading p {
	color: var(--text-muted);
	font-size: 14px;
}

/* Container & Cards Grid */
.container {
	width: 90%;
	max-width: 1200px;
	margin: auto;
	display: grid;
	grid-template-columns: repeat(auto-fill, minmax(290px, 1fr));
	gap: 30px;
	margin-bottom: 60px;
}

.card {
	background: var(--card-bg);
	border-radius: var(--border-radius);
	overflow: hidden;
	box-shadow: var(--shadow-soft);
	transition: var(--transition);
	position: relative;
	display: flex;
	flex-direction: column;
	border: 1px solid rgba(0, 0, 0, 0.02);
}

.card:hover {
	transform: translateY(-8px);
	box-shadow: var(--shadow-hover);
}

/* Image Wrapper with Zoom & Badges */
.img-wrapper {
	position: relative;
	overflow: hidden;
	height: 200px;
}

.card img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	transition: var(--transition);
}

.card:hover img {
	transform: scale(1.08);
}

/* Heart Icon (Favorite) */
.fav-btn {
	position: absolute;
	top: 16px;
	right: 16px;
	width: 36px;
	height: 36px;
	border-radius: 50%;
	background: white;
	border: none;
	display: flex;
	align-items: center;
	justify-content: center;
	color: #FF4E4E;
	cursor: pointer;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
	transition: var(--transition);
	z-index: 2;
}

.fav-btn:hover {
	transform: scale(1.1);
	background: #FF4E4E;
	color: white;
}

/* Offer Badge */
.offer-badge {
	position: absolute;
	bottom: 12px;
	left: 12px;
	background: var(--primary-gradient);
	color: white;
	padding: 4px 12px;
	font-size: 11px;
	font-weight: 700;
	border-radius: 6px;
	box-shadow: 0 4px 10px rgba(252, 128, 25, 0.3);
	display: flex;
	align-items: center;
	gap: 4px;
	z-index: 2;
}

/* Status Tags */
.status-tags {
	position: absolute;
	top: 16px;
	left: 16px;
	display: flex;
	flex-direction: column;
	gap: 6px;
	z-index: 2;
}

.tag-status {
	background: rgba(0, 0, 0, 0.65);
	backdrop-filter: blur(4px);
	color: white;
	padding: 3px 10px;
	font-size: 11px;
	font-weight: 600;
	border-radius: 20px;
}

.tag-status.open {
	background: rgba(22, 163, 74, 0.85);
}

.tag-veg {
	width: 20px;
	height: 20px;
	background: white;
	border: 2px solid #16A34A;
	border-radius: 4px;
	display: flex;
	align-items: center;
	justify-content: center;
}

.tag-veg::after {
	content: '';
	width: 8px;
	height: 8px;
	border-radius: 50%;
	background: #16A34A;
}

/* Content Area */
.content {
	padding: 20px;
	display: flex;
	flex-direction: column;
	flex-grow: 1;
}

.content h2 {
	margin-bottom: 8px;
	color: var(--text-main);
	font-size: 18px;
	font-weight: 700;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}

.meta-info {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 12px;
}

.rating {
	display: inline-flex;
	align-items: center;
	gap: 4px;
	background: rgba(22, 163, 74, 0.1);
	color: var(--rating-green);
	padding: 4px 8px;
	border-radius: 8px;
	font-size: 12px;
	font-weight: 700;
}

.time {
	display: inline-flex;
	align-items: center;
	gap: 4px;
	color: var(--text-muted);
	font-size: 12px;
	font-weight: 600;
}

.time::before {
	content: '\f017';
	font-family: 'Font Awesome 6 Free';
	font-weight: 400;
}

.cuisine {
	color: var(--text-muted);
	margin-bottom: 8px;
	font-size: 13.5px;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}

.address {
	color: #9A9A9A;
	font-size: 12.5px;
	margin-bottom: 16px;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}

.address::before {
	content: '\f3c5';
	font-family: 'Font Awesome 6 Free';
	font-weight: 900;
	margin-right: 4px;
	color: var(--primary);
}

.card-footer {
	margin-top: auto;
	padding-top: 16px;
	border-top: 1px solid rgba(0, 0, 0, 0.05);
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.view-menu-btn {
	text-decoration: none;
	background: var(--primary-gradient);
	color: white;
	padding: 8px 16px;
	border-radius: 10px;
	font-size: 12px;
	font-weight: 600;
	display: flex;
	align-items: center;
	gap: 6px;
	box-shadow: 0 4px 10px rgba(252, 128, 25, 0.2);
	transition: var(--transition);
	width: 100%;
	justify-content: center;
}

.view-menu-btn:hover {
	transform: translateY(-2px);
	box-shadow: 0 6px 15px rgba(252, 128, 25, 0.3);
}

/* Footer styling */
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

/* RESPONSIVE DESIGN (MOBILE-FIRST) */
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
	
	.hero h1 {
		font-size: 28px;
	}
	
	.hero p {
		font-size: 14px;
	}

	.heading {
		padding: 0 20px;
		flex-direction: column;
		align-items: flex-start;
		gap: 6px;
	}
	
	.container {
		width: 95%;
		grid-template-columns: 1fr; /* Stack cards vertically on phones */
		gap: 20px;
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
	<nav>
		<div class="logo">Foodify</div>
		<div class="menu">
			<a href="restaurant">Home</a>
			<a href="login.html">Sign In</a>
			<a href="register.html">Sign Up</a>
			<a href="cart.jsp">Cart</a> 
			<a href="profile.jsp">
				<span class="nav-avatar"><%= initialLetter %></span>Profile
			</a>
		</div>
	</nav>

	<div class="hero">
		<div class="hero-content">
			<h1>Premium Food Delivery from <span>Local Favorites</span></h1>
			<p>Order fresh meals, track in real-time, and experience lightning-fast delivery.</p>
		</div>
	</div>

	<div class="heading">
		<h1>Popular Restaurants in Bangalore</h1>
		<p>Discover the best restaurants around you.</p>
	</div>
	
	<div class="container">
	
	<%
	List<Restaurant> allRestaurants = (List<Restaurant>)request.getAttribute("allRestaurants");
	if (allRestaurants != null && !allRestaurants.isEmpty()) {
		for(Restaurant restaurant : allRestaurants) {
	%>	
		<div class="card">
			<div class="img-wrapper">
				<img src="<%= restaurant.getImagePath() %>" alt="<%= restaurant.getName() %>">
				
				<!-- Favorite icon (Heart) -->
				<button class="fav-btn" aria-label="Favorite"><i class="fa-regular fa-heart"></i></button>
				
				<!-- Offer Badge -->
				<div class="offer-badge"><i class="fa-solid fa-tags"></i> 50% OFF up to ₹100</div>
				
				<!-- Status tags & Veg indicator -->
				<div class="status-tags">
					<span class="tag-status open"><%= restaurant.isActive() ? "Open" : "Closed" %></span>
					<span class="tag-veg"></span>
				</div>
			</div>

			<div class="content">
				<h2><%= restaurant.getName() %></h2>

				<div class="meta-info">
					<span class="rating">⭐ <%= restaurant.getRating()%></span> 
					<span class="time"><%= restaurant.getDeliveryTime() %>mins</span>
				</div>

				<p class="cuisine"><%= restaurant.getCuisineType() %></p>
				<p class="address"><%= restaurant.getAddress() %></p>
				
				<div class="card-footer">
					<a href="menu?restaurantId=<%= restaurant.getRestaurantId() %>" class="view-menu-btn">View Menu <i class="fa-solid fa-arrow-right"></i></a>
				</div>
			</div>
		</div>
	<%
		}
	} else {
	%>
		<div style="grid-column: 1/-1; text-align: center; padding: 40px; color: var(--text-muted);">
			<i class="fa-solid fa-utensils" style="font-size: 48px; color: var(--primary); margin-bottom: 16px;"></i>
			<p>No restaurants found. Please check back later!</p>
		</div>
	<%
	}
	%>
	</div>

	<footer>
		<p>&copy; 2026 Foodify. All rights reserved.</p>
	</footer>

</body>
</html>