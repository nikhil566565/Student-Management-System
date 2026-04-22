<%@ page import="java.util.*, com.studentmanagement.model.Student" %>
<!DOCTYPE html>
<html>
<head>
    <title>Students</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f4f6f9;
        }

        .card {
            border-radius: 15px;
        }

        .table th, .table td {
            vertical-align: middle;
        }

        .btn {
            border-radius: 8px;
        }

        .header {
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="container mt-5">

    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3 class="header"><i class="fa fa-list"></i> Student List</h3>
        <a href="add-student.jsp" class="btn btn-primary">
            <i class="fa fa-user-plus"></i> Add Student
        </a>
    </div>

    <!-- Success / Error Message -->
    <%
        if(request.getParameter("success") != null){
    %>
    <div class="alert alert-success text-center">✅ Operation successful</div>
    <%
        }
        if(request.getParameter("error") != null){
    %>
    <div class="alert alert-danger text-center">❌ Something went wrong</div>
    <%
        }
    %>

    <!-- Table Card -->
    <div class="card shadow p-3">

        <table class="table table-hover align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th><i class="fa fa-user"></i> Name</th>
                    <th><i class="fa fa-envelope"></i> Email</th>
                    <th><i class="fa fa-book"></i> Course</th>
                    <th><i class="fa fa-phone"></i> Phone</th>
                    <th><i class="fa fa-cogs"></i> Action</th>
                </tr>
            </thead>

            <tbody>
            <%
                List<Student> list = (List<Student>) request.getAttribute("studentList");
                if(list != null && !list.isEmpty()){
                    for(Student s : list){
            %>
                <tr>
                    <td><%= s.getId() %></td>
                    <td><%= s.getName() %></td>
                    <td><%= s.getEmail() %></td>
                    <td><%= s.getCourse() %></td>
                    <td><%= s.getPhone() %></td>
                    <td>
                        <a href="edit-student.jsp?id=<%= s.getId() %>" class="btn btn-warning btn-sm">
                            <i class="fa fa-edit"></i>
                        </a>

                        <a href="DeleteStudentServlet?id=<%= s.getId() %>" 
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Are you sure to delete?')">
                            <i class="fa fa-trash"></i>
                        </a>
                    </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="6" class="text-center text-muted">No students found</td>
                </tr>
            <%
                }
            %>
            </tbody>

        </table>

    </div>

    <!-- Back Button -->
    <div class="mt-3 text-center">
        <a href="dashboard.jsp" class="btn btn-secondary">
            <i class="fa fa-arrow-left"></i> Back to Dashboard
        </a>
    </div>

</div>

<!-- Auto-hide alerts -->
<script>
    setTimeout(() => {
        document.querySelectorAll('.alert').forEach(el => el.remove());
    }, 3000);
</script>

</body>
</html>