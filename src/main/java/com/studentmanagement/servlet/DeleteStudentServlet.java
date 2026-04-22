package com.studentmanagement.servlet;

import com.studentmanagement.dao.StudentDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/DeleteStudentServlet")   // 🔥 IMPORTANT
public class DeleteStudentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            System.out.println("DeleteServlet HIT ✅"); // debug

            int id = Integer.parseInt(req.getParameter("id"));

            StudentDAO dao = new StudentDAO();
            boolean status = dao.deleteStudent(id);

            if (status) {
                System.out.println("Student Deleted ✅");
                res.sendRedirect("ViewStudentServlet?success=1");
            } else {
                System.out.println("Delete Failed ❌");
                res.sendRedirect("ViewStudentServlet?error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("ViewStudentServlet?error=1");
        }
    }

    // 🔥 ADD THIS (prevents 405 error if POST hits)
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        doGet(req, res);
    }
}