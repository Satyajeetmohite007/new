<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - MBA Plantwala Nursery</title>
    <link rel="icon" href="img/fav.ico" type="image/x-icon">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="styles.css">

    <style>
        body {
            background-image: url('img/img1.jpg');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
        }

        .bg-gradient {
            background: linear-gradient(to right, #2e7d32, #81c784); /* Green gradient */
        }

        .navbar {
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
        }

        .navbar-nav .nav-link:hover {
            color: #fff;
            background-color: rgba(76, 175, 80, 0.2);
            border-radius: 5px;
        }

        .register-card {
            padding: 40px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            background-color: #ffffffd6;
            border-radius: 12px;
        }

        .btn-primary {
            background-color: #4caf50;
            border: none;
            padding: 12px 24px;
            font-size: 1.1rem;
        }

        .btn-primary:hover {
            background-color: #388e3c;
        }

        .form-control {
            font-size: 1rem;
            padding: 12px;
        }

        footer {
            background-color: #2e7d32;
            padding: 20px 0;
            color: #fff;
        }
    </style>
</head>

<body>

<!-- Header -->
<div class="container-fluid bg-gradient text-white p-4">
    <h1 class="text-center display-4 fw-bold">
        <img src="img/fav1.jpg" alt="Logo" class="me-3" style="height: 100px; width: 100px; border-radius: 50%;">
        MBA Plantwala Nursery - Admin Register
    </h1>
    <nav class="navbar navbar-expand-lg navbar-dark bg-transparent">
        <div class="container">
            <a class="navbar-brand" href="/admin/dashboard">
                <i class="bi bi-house-door-fill"></i> Back to Dashboard
            </a>
        </div>
    </nav>
</div>

<!-- Register Form -->
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-lg-6 col-md-8 col-sm-12">
            <div class="card shadow-sm register-card">
                <h2 class="text-center mb-4 text-success">Create Nursery Admin Account</h2>
                <a class="btn btn-success w-100 mb-3" href="/admin/dashboard">← Go to Dashboard</a>
                <form action="/admin/add" method="POST">
                    <c:if test="${not empty registered}">
                        <div class="alert alert-danger" role="alert">
                            ${registered}
                        </div>
                    </c:if>

                    <div class="mb-3">
                        <label for="username" class="form-label">Username</label>
                        <input type="text" class="form-control" id="username" name="username" placeholder="Enter Username" required>
                    </div>
                    <div class="mb-3">
                        <label for="password" class="form-label">Password</label>
                        <input type="password" class="form-control" id="password" name="password" placeholder="Enter Password" required>
                    </div>
                    <div class="mb-3">
                        <label for="email" class="form-label">Email ID</label>
                        <input type="email" class="form-control" id="email" name="email" placeholder="Enter Email" required>
                    </div>
                    <div class="mb-3">
                        <label for="phoneNumber" class="form-label">Phone Number</label>
                        <input type="text" class="form-control" id="phoneNumber" name="phoneNumber" placeholder="Enter Phone Number" required>
                    </div>
                    <button type="submit" class="btn btn-primary w-100">Register Admin</button>
                    <a class="btn btn-outline-secondary w-100 mt-3" href="/admin/dashboard">Cancel</a>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- Footer -->
<footer class="text-center mt-5">
    <p>&copy; 2025 MBA Plantwala Nursery. All rights reserved.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.3/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.min.js"></script>

</body>
</html>
