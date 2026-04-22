package com.studentmanagement.servlet;

import com.studentmanagement.dao.UserDAO;
import com.studentmanagement.model.User;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;


@WebServlet("/RegisterServlet") 
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        User user = new User(0, name, email, password);

        UserDAO dao = new UserDAO();

        if (dao.register(user)) {
            res.sendRedirect("login.jsp");
        } else {
            res.sendRedirect("register.jsp?error=1");
        }
    }
}