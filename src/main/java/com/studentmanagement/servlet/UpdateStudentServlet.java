package com.studentmanagement.servlet;

import com.studentmanagement.dao.StudentDAO;
import com.studentmanagement.model.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateStudentServlet")   // 🔥 IMPORTANT
public class UpdateStudentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            System.out.println("UpdateServlet HIT ✅");

            Student s = new Student();
            s.setId(Integer.parseInt(req.getParameter("id")));
            s.setName(req.getParameter("name"));
            s.setEmail(req.getParameter("email"));
            s.setCourse(req.getParameter("course"));
            s.setPhone(req.getParameter("phone"));
            s.setAddress(req.getParameter("address"));

            StudentDAO dao = new StudentDAO();

            if (dao.updateStudent(s)) {
                System.out.println("Student Updated ✅");
                res.sendRedirect("ViewStudentServlet?success=1");
            } else {
                System.out.println("Update Failed ❌");
                res.sendRedirect("edit-student.jsp?error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("edit-student.jsp?error=1");
        }
    }

    // 🔥 Prevent 405 error
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.sendRedirect("ViewStudentServlet");
    }
}