package com.food.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImpl.MenuDAOImpl;
import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.Menu;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet{
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		
		int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));
		
		req.getSession().setAttribute("restaurantId", restaurantId);
		
		MenuDAOImpl menuDAOImpl = new MenuDAOImpl();
		List<Menu> menusByRestaurantId = menuDAOImpl.getMenusByRestaurantId(restaurantId);
		
		for (Menu menu : menusByRestaurantId) {
			System.out.println(menu);
		}
		
		req.setAttribute("menusByRestaurantId", menusByRestaurantId);
		RequestDispatcher rd = req.getRequestDispatcher("menu.jsp");
		rd.forward(req, resp);
	}
}
