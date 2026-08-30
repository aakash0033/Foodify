package com.food.servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.net.http.HttpClient;

import org.mindrot.jbcrypt.BCrypt;

import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String name = req.getParameter("name");
		String password = req.getParameter("password");
		
		HttpSession session = req.getSession();
		
		UserDAOImpl userDAOImpl = new UserDAOImpl();
		User user = userDAOImpl.getUserByUserName(name);
		if(user != null && BCrypt.checkpw(password, user.getPassword())) {
			session.setAttribute("name", name);
			session.setAttribute("user", user);
			session.setAttribute("loggedInUser", user);
			resp.sendRedirect("restaurant");
		}else {
			RequestDispatcher rd = req.getRequestDispatcher("login.html");
			rd.forward(req, resp);
		}
	}
}
