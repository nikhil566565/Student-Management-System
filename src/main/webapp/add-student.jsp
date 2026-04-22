<!DOCTYPE html>
<html>
<head>
    <title>Add Student</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <!-- Custom Style -->
    <style>
        body {
            background: linear-gradient(135deg, #667eea, #764ba2);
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
            color: #667eea;
        }
    </style>
</head>

<body>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 100vh;">

    <div class="card shadow-lg p-4" style="width: 500px;">

        <!-- Header -->
        <div class="text-center mb-3">
            <i class="fa fa-user-plus title-icon"></i>
            <h3 class="mt-2">Add New Student</h3>
            <p class="text-muted">Fill details to add student</p>
        </div>

        <!-- Form -->
        <form action="AddStudentServlet" method="post">

            <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" name="name" class="form-control" placeholder="Enter name" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Email Address</label>
                <input type="email" name="email" class="form-control" placeholder="Enter email" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Course</label>
                <input type="text" name="course" class="form-control" placeholder="Enter course" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Phone Number</label>
                <input type="text" name="phone" class="form-control" placeholder="Enter phone" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Address</label>
                <textarea name="address" class="form-control" rows="2" placeholder="Enter address"></textarea>
            </div>

            <!-- Buttons -->
            <div class="d-grid gap-2">
                <button class="btn btn-primary btn-custom">
                    <i class="fa fa-save"></i> Add Student
                </button>

                <a href="dashboard.jsp" class="btn btn-outline-secondary btn-custom">
                    <i class="fa fa-arrow-left"></i> Back
                </a>
            </div>

        </form>
    </div>
</div>

</body>
</html>