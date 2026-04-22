<%@ page language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #43cea2, #185a9d);
            min-height: 100vh;
        }

        .register-card {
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
            font-size: 35px;
            color: #43cea2;
        }
    </style>
</head>

<body>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 100vh;">

    <div class="card register-card shadow-lg p-4" style="width: 400px;">

        <!-- Header -->
        <div class="text-center mb-3">
            <i class="fa fa-user-plus title-icon"></i>
            <h3 class="mt-2">Create Account</h3>
            <p class="text-muted">Register to get started</p>
        </div>

        <!-- ❌ ERROR MESSAGE -->
        <%
            if(request.getParameter("error") != null){
        %>
        <div class="alert alert-danger alert-dismissible fade show text-center">
            ❌ Registration failed! Try again
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <%
            }
        %>

        <!-- Form -->
        <form action="RegisterServlet" method="post">

            <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" name="name" class="form-control" placeholder="Enter name" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Email Address</label>
                <input type="email" name="email" class="form-control" placeholder="Enter email" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" placeholder="Enter password" required>
            </div>

            <div class="d-grid">
                <button class="btn btn-success btn-custom">
                    <i class="fa fa-user-plus"></i> Register
                </button>
            </div>

        </form>

        <!-- Footer -->
        <p class="text-center mt-3">
            Already have an account?
            <a href="login.jsp" class="fw-bold">Login</a>
        </p>

    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- Auto-hide alert -->
<script>
    setTimeout(() => {
        document.querySelectorAll('.alert').forEach(el => el.remove());
    }, 3000);
</script>

</body>
</html>