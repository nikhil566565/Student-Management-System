<%@ page language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #667eea, #764ba2);
            min-height: 100vh;
        }

        .login-card {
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
            color: #667eea;
        }
    </style>
</head>

<body>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 100vh;">

    <div class="card login-card shadow-lg p-4" style="width: 400px;">

        <!-- Header -->
        <div class="text-center mb-3">
            <i class="fa fa-user-circle title-icon"></i>
            <h3 class="mt-2">Welcome Back</h3>
            <p class="text-muted">Login to your account</p>
        </div>

        <!-- ✅ SUCCESS MESSAGE -->
        <%
            if(request.getParameter("success") != null){
        %>
        <div class="alert alert-success alert-dismissible fade show text-center" role="alert">
            ✅ Registration successful! Please login
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <%
            }
        %>

        <!-- ❌ ERROR MESSAGE -->
        <%
            if(request.getParameter("error") != null){
        %>
        <div class="alert alert-danger alert-dismissible fade show text-center" role="alert">
            ❌ Invalid email or password
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <%
            }
        %>

        <!-- Form -->
        <form action="LoginServlet" method="post">

            <div class="mb-3">
                <label class="form-label">Email Address</label>
                <input type="email" name="email" class="form-control" placeholder="Enter email" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" placeholder="Enter password" required>
            </div>

            <div class="d-grid">
                <button class="btn btn-primary btn-custom">
                    <i class="fa fa-sign-in-alt"></i> Login
                </button>
            </div>

        </form>

        <!-- Footer -->
        <p class="text-center mt-3">
            Don't have an account?
            <a href="register.jsp" class="fw-bold">Register</a>
        </p>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- Auto-hide alert -->
<script>
    setTimeout(() => {
        document.querySelectorAll('.alert').forEach(el => el.remove());
    }, 3000);
</script>

</body>
</html>