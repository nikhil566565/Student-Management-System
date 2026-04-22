<%@ page import="com.studentmanagement.dao.StudentDAO, com.studentmanagement.model.Student" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    StudentDAO dao = new StudentDAO();
    Student s = dao.getStudentById(id);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Student</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #4facfe, #00f2fe);
            min-height: 100vh;
        }

        .card {
            border-radius: 15px;
        }

        .form-control {
            border-radius: 10px;
        }

        .btn-custom {
            border-radius: 10px;
            padding: 10px;
            font-weight: bold;
        }

        .title-icon {
            font-size: 28px;
            color: #0d6efd;
        }
    </style>
</head>

<body>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 100vh;">

    <div class="card shadow-lg p-4" style="width: 500px;">

        <!-- Header -->
        <div class="text-center mb-3">
            <i class="fa fa-user-edit title-icon"></i>
            <h3 class="mt-2">Edit Student</h3>
            <p class="text-muted">Update student details</p>
        </div>

        <!-- Form -->
        <form action="UpdateStudentServlet" method="post">

            <input type="hidden" name="id" value="<%= s.getId() %>">

            <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" name="name" class="form-control" value="<%= s.getName() %>" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" value="<%= s.getEmail() %>" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Course</label>
                <input type="text" name="course" class="form-control" value="<%= s.getCourse() %>" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Phone</label>
                <input type="text" name="phone" class="form-control" value="<%= s.getPhone() %>" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Address</label>
                <textarea name="address" class="form-control" rows="2"><%= s.getAddress() %></textarea>
            </div>

            <!-- Buttons -->
            <div class="d-grid gap-2">
                <button class="btn btn-success btn-custom">
                    <i class="fa fa-save"></i> Update Student
                </button>

                <a href="ViewStudentServlet" class="btn btn-outline-dark btn-custom">
                    <i class="fa fa-arrow-left"></i> Back
                </a>
            </div>

        </form>
    </div>
</div>

</body>
</html>