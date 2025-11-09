<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Nursery Management System</title>

    <link rel="icon" href="img/fav.ico" type="image/x-icon">
    <!-- Bootstrap CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <!-- Optional Custom CSS -->
    <link rel="stylesheet" href="styles.css">

    <!-- Custom CSS -->
    <style>
        body {
            background-image: url('img/img1.jpg');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
        }

        .bg-gradient {
            background: linear-gradient(to right, #2c3e50, #3498db);
        }

        .navbar {
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
        }

        .navbar-nav .nav-link:hover {
            color: #fff;
            background-color: rgba(52, 152, 219, 0.2);
            border-radius: 5px;
        }

        .register-card {
            padding: 40px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }

        .btn-primary {
            background-color: #3498db;
            border: none;
            padding: 12px 24px;
            font-size: 1.1rem;
        }

        .btn-primary:hover {
            background-color: #2980b9;
        }

        .btn-success {
            background-color: #2ecc71;
            border: none;
            padding: 12px 24px;
            font-size: 1.1rem;
        }

        .btn-success:hover {
            background-color: #27ae60;
        }

        .form-control {
            font-size: 1rem;
            padding: 12px;
        }

        footer {
            background-color: #333;
            padding: 20px 0;
            color: #fff;
        }
    </style>
</head>

<body>

    <!-- Header -->
    <div class="container-fluid bg-gradient text-white p-4">
        <h1 class="text-center display-4 font-weight-bold">
            <img src="img/fav1.png" alt="Logo" class="me-3" style="height: 100px; width: 100px; border-radius: 50%;">
            The AgroChat - Smart Nursery Partner- Login
        </h1>
        <nav class="navbar navbar-expand-lg navbar-dark bg-transparent">
            <div class="container">
                <a class="navbar-brand" href="/">
                    <i class="bi bi-house-door-fill"></i> Home
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <a class="nav-link" href="/register">
                                <i class="bi bi-person-plus-fill"></i> Register
                            </a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>
    </div>

    <!-- Login Form Section -->
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-lg-6 col-md-8 col-sm-12">
                <div class="card shadow-sm register-card">
                    <h2 class="text-center mb-4">Login to Your Account</h2>

                    <form action="/login" method="POST">
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger" role="alert">
                                ${error}
                            </div>
                        </c:if>

                        <div class="mb-3">
                            <label for="username" class="form-label">Username</label>
                            <input type="text" class="form-control" id="username" name="username" placeholder="Username" required>
                        </div>

                        <div class="mb-3">
                            <label for="password" class="form-label">Password</label>
                            <input type="password" class="form-control" id="password" name="password" placeholder="Password" required>
                        </div>

                        <button type="submit" class="btn btn-primary w-100">Login</button>
						
                        <a class="btn btn-success w-100 mt-3" href="/forgot-password">Forgot Password</a>
                    	 <div class="text-center mt-3">
                        <small>Don't have an account? 
                            <a href="/register" class="text-decoration-none">Sign Up</a>
                        </small>
                    </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="bg-dark text-white text-center py-3 mt-5">
        <p>&copy; 2025 Nursery. All Rights Reserved.</p>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.3/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.min.js"></script>

</body>

</html>
