package com.food.servlets;

import java.io.IOException;

import com.tap.DAOImpl.MenuDAOImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cartServlet")
public class CartServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();
		
		Cart cart = (Cart)session.getAttribute("cart");
		
		Integer restaurantId = (Integer)session.getAttribute("restaurantId");
		
		Integer newRestaurantId = Integer.parseInt(req.getParameter("restaurantId"));
		
		if(cart == null || restaurantId != newRestaurantId) {
			
			cart = new Cart();
			
			session.setAttribute("cart", cart);
			session.setAttribute("restaurantId", cart);
		}
		
		String action = req.getParameter("action");
		
		if(action.equals("add")) 
		{
			addItemToCart(req,cart);
		}
		else if(action.equals("update"))
		{
			updateItemToCart(req,cart);
		}
		else
		{
			removeItemToCart(req,cart);
		}
		
		resp.sendRedirect("cart.jsp");
		
	}

	private void addItemToCart(HttpServletRequest req, Cart cart) {

		int menuId = Integer.parseInt(req.getParameter("menuId"));
		int qty = Integer.parseInt(req.getParameter("qty"));
	
	
		MenuDAOImpl menuDAOImpl = new MenuDAOImpl();
		Menu menu = menuDAOImpl.getMenuById(menuId);
		
		HttpSession session = req.getSession();
		session.setAttribute("restaurantId",menu.getRestaurantId());
		
		if(menu != null) {
			CartItem cartItem = new CartItem(menuId,
					menu.getRestaurantId(),
					menu.getItemName(),
					menu.getPrice(),
					qty);
		
			Cart.addItem(cartItem);
		}
	}
	
	private void updateItemToCart(HttpServletRequest req, Cart cart) {
		
		Integer menuId = Integer.parseInt(req.getParameter("menuId"));
		Integer qty = Integer.parseInt(req.getParameter("qty"));
		
		cart.updateItem(menuId,qty);
	}


	private void removeItemToCart(HttpServletRequest req, Cart cart) {

		Integer menuId = Integer.parseInt(req.getParameter("menuId"));
		cart.removeItem(menuId);
		
	}
	
}
