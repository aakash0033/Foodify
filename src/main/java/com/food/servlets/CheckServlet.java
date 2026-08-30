package com.food.servlets;

import java.io.IOException;

import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class CheckServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String name = req.getParameter("name");
		String password = req.getParameter("password");

		UserDAOImpl UserDAOImpl = new UserDAOImpl();
		User userByUserName = UserDAOImpl.getUserByUserName(name);

		if (userByUserName != null) {

			if (userByUserName.getPassword().equals(password)) {

				resp.getWriter().println("Login Successful");

			} else {

				resp.getWriter().println("Invalid Password");

			}

		} else {

			resp.getWriter().println("User Not Found");

		}
	}
}

