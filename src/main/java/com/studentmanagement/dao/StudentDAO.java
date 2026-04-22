package com.studentmanagement.dao;

import com.studentmanagement.model.Student;
import java.sql.*;
import java.util.*;

public class StudentDAO {

    public boolean addStudent(Student s) {
        boolean status = false;

        try (Connection con = DBConnection.getConnection()) {

            System.out.println("DB Connection: " + con); // debug

            String sql = "INSERT INTO students(name,email,course,phone,address) VALUES (?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, s.getName());
            ps.setString(2, s.getEmail());
            ps.setString(3, s.getCourse());
            ps.setString(4, s.getPhone());
            ps.setString(5, s.getAddress());

            int rows = ps.executeUpdate();

            System.out.println("Rows inserted: " + rows); // debug

            if (rows > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace(); // 🔥 VERY IMPORTANT
        }

        return status;
    }

    public List<Student> getAllStudents() {
        List<Student> list = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM students";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Student s = new Student(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("course"),
                        rs.getString("phone"),
                        rs.getString("address"));
                list.add(s);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public boolean deleteStudent(int id) {
        boolean status = false;

        try (Connection con = DBConnection.getConnection()) {
            String sql = "DELETE FROM students WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);
            status = ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public Student getStudentById(int id) {
        Student s = null;

        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM students WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                s = new Student(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("course"),
                        rs.getString("phone"),
                        rs.getString("address"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return s;
    }

    public boolean updateStudent(Student s) {
        boolean status = false;

        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE students SET name=?, email=?, course=?, phone=?, address=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, s.getName());
            ps.setString(2, s.getEmail());
            ps.setString(3, s.getCourse());
            ps.setString(4, s.getPhone());
            ps.setString(5, s.getAddress());
            ps.setInt(6, s.getId());

            status = ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}