package com.studentmanagement.servlet;

import com.studentmanagement.dao.StudentDAO;
import com.studentmanagement.model.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddStudentServlet")   // 🔥 MUST BE PRESENT
public class AddStudentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        System.out.println("AddStudentServlet HIT ✅"); // debug

        Student s = new Student();
        s.setName(req.getParameter("name"));
        s.setEmail(req.getParameter("email"));
        s.setCourse(req.getParameter("course"));
        s.setPhone(req.getParameter("phone"));
        s.setAddress(req.getParameter("address"));

        StudentDAO dao = new StudentDAO();

        if (dao.addStudent(s)) {
            System.out.println("Student Added ✅");
            res.sendRedirect("ViewStudentServlet?success=1");
        } else {
            System.out.println("Insert Failed ❌");
            res.sendRedirect("add-student.jsp?error=1");
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.sendRedirect("add-student.jsp");
    }
}