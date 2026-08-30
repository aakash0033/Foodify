package com.food.servlets;

import java.io.IOException;
import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateProfile")
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) {
            user = (User) session.getAttribute("user");
        }

        if (user == null) {
            resp.sendRedirect("login.html");
            return;
        }

        try {
            // Retrieve parameters from form
            String newName = req.getParameter("userName");
            String newEmail = req.getParameter("userEmail");
            String newAddress = req.getParameter("userAddress");

            // Update local user object
            user.setUserName(newName);
            user.setEmail(newEmail);
            user.setAddress(newAddress);

            // Update user in DB
            UserDAOImpl userDAOImpl = new UserDAOImpl();
            userDAOImpl.updateUser(user);

            // Synchronize updated user back to session attributes
            session.setAttribute("name", newName);
            session.setAttribute("user", user);
            session.setAttribute("loggedInUser", user);

            resp.sendRedirect("profile.jsp?status=success");

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("profile.jsp?status=error");
        }
    }
}
