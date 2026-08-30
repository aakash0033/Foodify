<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.Menu"%>
<%@ page import="com.tap.model.User"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Foodify | Menu</title>

<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
:root {
	--primary: #FC8019;
	--gradient: linear-gradient(135deg, #FC8019, #FF6B35);
	--bg: #f8f8f8;
	--card: #fff;
	--text: #222;
	--muted: #777;
	--green: #16A34A;
	--red: #dc2626;
	--shadow: 0 10px 25px rgba(0, 0, 0, .08);
	--hover: 0 20px 35px rgba(252, 128, 25, .18);
}

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Poppins', sans-serif;
}

body {
	background: var(--bg);
}

nav {
	height: 80px;
	background: #fff;
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 0 70px;
	box-shadow: 0 5px 20px rgba(0, 0, 0, .05);
	position: sticky;
	top: 0;
	z-index: 999;
}

.logo {
	font-size: 30px;
	font-weight: 800;
	background: var(--gradient);
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
}

.links a {
	text-decoration: none;
	color: #333;
	margin-left: 25px;
	font-weight: 500;
	transition: .3s;
}

.links a:hover {
	color: #FC8019;
}

.links a[href*="profile"] {
	display: inline-flex;
	align-items: center;
	gap: 6px;
}

.nav-avatar {
	width: 24px;
	height: 24px;
	border-radius: 50%;
	background: linear-gradient(135deg, #FC8019 0%, #FF6B35 100%);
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

.hero {
	padding: 70px 20px;
	text-align: center;
	background: linear-gradient(135deg, #fff5ed, #fff);
}

.hero h1 {
	font-size: 42px;
	font-weight: 800;
}

.hero span {
	background: var(--gradient);
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
}

.hero p {
	margin-top: 15px;
	color: #777;
	font-size: 16px;
}

.heading {
	width: 90%;
	margin: 40px auto 20px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.heading h2 {
	font-size: 30px;
}

.heading p {
	color: #777;
}

.container {
	width: 90%;
	margin: auto;
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
	gap: 30px;
	padding-bottom: 60px;
}

.card {
	background: #fff;
	border-radius: 18px;
	overflow: hidden;
	box-shadow: var(--shadow);
	transition: .4s;
}

.card:hover {
	transform: translateY(-8px);
	box-shadow: var(--hover);
}

.image {
	position: relative;
	height: 220px;
	overflow: hidden;
}

.image img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	transition: .5s;
}

.card:hover img {
	transform: scale(1.08);
}

.favorite {
	position: absolute;
	top: 15px;
	right: 15px;
	height: 40px;
	width: 40px;
	background: #fff;
	border-radius: 50%;
	display: flex;
	justify-content: center;
	align-items: center;
	box-shadow: 0 5px 15px rgba(0, 0, 0, .15);
	color: red;
}

.offer {
	position: absolute;
	bottom: 15px;
	left: 15px;
	background: var(--gradient);
	color: #fff;
	padding: 6px 15px;
	border-radius: 8px;
	font-size: 12px;
	font-weight: 600;
}

.type {
	position: absolute;
	top: 15px;
	left: 15px;
	background: #fff;
	padding: 5px 10px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: 600;
	color: green;
}

.content {
	padding: 20px;
}

.top {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 10px;
}

.top h3 {
	font-size: 22px;
}

.price {
	color: #FC8019;
	font-size: 22px;
	font-weight: 700;
}

.rating {
	display: inline-block;
	background: #16A34A20;
	color: green;
	padding: 5px 10px;
	border-radius: 8px;
	font-weight: 600;
	margin-bottom: 12px;
}

.description {
	color: #666;
	font-size: 14px;
	line-height: 24px;
	margin-bottom: 18px;
}

.bottom {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding-top: 15px;
	border-top: 1px solid #eee;
}

.available {
	background: #d1fae5;
	color: #166534;
	padding: 6px 12px;
	border-radius: 30px;
	font-size: 12px;
	font-weight: 600;
}

.unavailable {
	background: #fee2e2;
	color: #991b1b;
	padding: 6px 12px;
	border-radius: 30px;
	font-size: 12px;
	font-weight: 600;
}

button {
	background: var(--gradient);
	border: none;
	color: #fff;
	padding: 10px 22px;
	border-radius: 10px;
	cursor: pointer;
	font-size: 14px;
	font-weight: 600;
	transition: .3s;
}

button:hover {
	transform: translateY(-2px);
}

footer {
	background: #222;
	color: #bbb;
	padding: 40px;
	text-align: center;
}

@media ( max-width :768px) {
	nav {
		padding: 0 20px;
	}
	.links a {
		margin-left: 10px;
		font-size: 13px;
	}
	.hero h1 {
		font-size: 30px;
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

		<div class="links">

			 <a href="restaurant">Home</a>
			  <a href="cart.jsp">Cart</a>
			<a href="profile.jsp">
				<span class="nav-avatar"><%= initialLetter %></span>Profile
			</a>

		</div>

	</nav>

	<section class="hero">

		<h1>
			Delicious <span>Menu</span>
		</h1>

		<p>Choose your favourite dishes and enjoy quick delivery.</p>

	</section>

	<div class="heading">

		<h2>Recommended Dishes</h2>

		<p>Freshly prepared with premium ingredients</p>

	</div>

	<div class="container">
	
	<%
	List<Menu> menusByRestaurantId = (List<Menu>)request.getAttribute("menusByRestaurantId");
	if (menusByRestaurantId != null) {
		for (Menu menu : menusByRestaurantId) {
	%>
		<div class="card">

		<div class="image">

			<img
				src="<%= (menu.getImagePath() != null && !menu.getImagePath().isEmpty()) ? request.getContextPath() + "/" + menu.getImagePath() : "https://images.unsplash.com/photo-1563379091339-03246963d96c?w=900" %>"
				alt="<%= menu.getItemName() %>">


		</div>

		<div class="content">

			<div class="top">

				<h3><%= menu.getItemName() %></h3>

				<div class="price">₹<%= menu.getPrice() %></div>

			</div>

			<div class="description"><%= menu.getDescription() %></div>

			<div class="bottom">

				<span class="available"> Available </span>


				
				<form action="cartServlet" method="post">
				
				<input type=hidden name=menuId value=<%=menu.getMenuId() %>>
				<input type=hidden name=restaurantId value=<%=menu.getRestaurantId() %>>
				<input type=hidden name=qty value=1>
				<input type=hidden name=action value=add>
				<button type="submit" >Add to Cart</button>
				
				</form>

			</div>

		</div>

	</div>
	<%
		}
	}
	%>



		<!-- Duplicate the card block above to add more menu items -->

	</div>

	<footer>

		<h3>Foodify</h3>

		<p>Fresh Food | Fast Delivery | Great Taste</p>

		<p style="margin-top: 10px;">© 2026 Foodify. All Rights Reserved.</p>

	</footer>

</body>
</html>