<%@ page import="com.studentmanagement.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if(user == null){
        response.sendRedirect("login.jsp");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f4f6f9;
        }

        .sidebar {
            height: 100vh;
            background: #1e293b;
            color: white;
            position: fixed;
            width: 220px;
        }

        .sidebar h4 {
            padding: 20px;
            text-align: center;
            border-bottom: 1px solid #334155;
        }

        .sidebar a {
            display: block;
            padding: 12px 20px;
            color: #cbd5f5;
            text-decoration: none;
        }

        .sidebar a:hover {
            background: #334155;
            color: white;
        }

        .content {
            margin-left: 220px;
            padding: 20px;
        }

        .card-box {
            border-radius: 15px;
            transition: 0.3s;
        }

        .card-box:hover {
            transform: translateY(-5px);
        }

        .icon {
            font-size: 30px;
        }
    </style>
</head>

<body>

<!-- Sidebar -->
<div class="sidebar">
    <h4>🎓 SMS Panel</h4>

    <a href="dashboard.jsp"><i class="fa fa-home"></i> Dashboard</a>
    <a href="add-student.jsp"><i class="fa fa-user-plus"></i> Add Student</a>
    <a href="ViewStudentServlet"><i class="fa fa-list"></i> View Students</a>
    <a href="profile.jsp"><i class="fa fa-user"></i> Profile</a>
</div>

<!-- Content -->
<div class="content">

    <!-- Top Navbar -->
    <nav class="navbar navbar-light bg-white shadow-sm mb-4 px-3 rounded">
        <span class="fw-bold">Welcome, <%= user.getName() %> 👋</span>
        <a href="LogoutServlet" class="btn btn-danger btn-sm">
            <i class="fa fa-sign-out-alt"></i> Logout
        </a>
    </nav>

    <!-- Cards -->
    <div class="row">

        <!-- Add Student -->
        <div class="col-md-4 mb-4">
            <div class="card card-box shadow p-3 text-center">
                <div class="icon text-primary mb-2">
                    <i class="fa fa-user-plus"></i>
                </div>
                <h5>Add Student</h5>
                <p class="text-muted">Insert new student details</p>
                <a href="add-student.jsp" class="btn btn-primary w-100">
                    Go
                </a>
            </div>
        </div>

        <!-- View Students -->
        <div class="col-md-4 mb-4">
            <div class="card card-box shadow p-3 text-center">
                <div class="icon text-success mb-2">
                    <i class="fa fa-list"></i>
                </div>
                <h5>View Students</h5>
                <p class="text-muted">Check all student records</p>
                <a href="ViewStudentServlet" class="btn btn-success w-100">
                    Go
                </a>
            </div>
        </div>

        <!-- Profile -->
        <div class="col-md-4 mb-4">
            <div class="card card-box shadow p-3 text-center">
                <div class="icon text-warning mb-2">
                    <i class="fa fa-user"></i>
                </div>
                <h5>Profile</h5>
                <p class="text-muted">View your profile</p>
                <a href="profile.jsp" class="btn btn-warning w-100">
                    Go
                </a>
            </div>
        </div>

    </div>

</div>

</body>
</html>