<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nursery App</title>
 	<link rel="icon" href="img/fav.ico" type="image/x-icon">
    <!-- Bootstrap CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Custom CSS for additional styling -->
    <link rel="stylesheet" href="styles.css">

    <style>
        /* Background image for the page */
        body {
            background-image: url('img/img1.jpg'); /* Replace with your image URL */
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
        }

        /* Header Section */
        .bg-primary {
            background-color: rgba(0, 0, 255, 0.8); /* Slightly transparent background */
        }

        /* Increase the width of the container */
        .custom-container {
            max-width: 1200px; /* Larger width for the content */
        }

        /* Increase the width of the card */
        .custom-card {
            padding: 30px;
            min-height: 300px;
            height: auto;
            border-radius: 15px; /* Rounded corners for the card */
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); /* Soft shadow */
            background-color: rgba(255, 255, 255, 0.8); /* Semi-transparent background for the card */
        }

        /* Full height section */
        .full-height-section {
            min-height: 80vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        /* Typography for headings */
        .custom-card h2 {
            font-size: 3rem;  /* Larger and more modern font size */
            font-family: 'Arial', sans-serif;
            font-weight: bold;
            color: #333;
        }

        .custom-card p {
            font-size: 1.5rem;
            font-family: 'Arial', sans-serif;
            color: #555;
        }

        /* Button styles */
        .btn {
            font-size: 1.2rem;
            padding: 14px 28px;
            border-radius: 30px; /* Round buttons */
            transition: background-color 0.3s ease, transform 0.2s ease;
        }

        .btn:hover {
            background-color: #0056b3;
            transform: translateY(-3px);
        }

        .btn-secondary:hover {
            background-color: #6c757d;
            transform: translateY(-3px);
        }

        /* Footer Section */
        footer {
            background-color: rgba(0, 0, 0, 0.7); /* Darker footer */
            color: white;
            padding: 20px 0;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .custom-card {
                padding: 20px;
            }

            .custom-card h2 {
                font-size: 2rem;
            }

            .custom-card p {
                font-size: 1rem;
            }
        }
    </style>

</head>

<body>

   
<div class="container-fluid bg-gradient p-4">
    <h1 class="text-center text-white display-4 font-weight-bold d-flex justify-content-center align-items-center">
        <img src="img/fav1.png" alt="Logo" class="me-3" style="height: 100px; width: 100px; border-radius: 50%;">

        The AgroChat - Smart Nursery Partner 🌿
    </h1>
        <div class="container">
            <a class="navbar-brand text-white" href="/">
                <i class="bi bi-house-door-fill"></i> Home
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
           
   <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link text-white" href="/register">
                            <i class="bi bi-person-plus-fill"></i> Register
                        </a>
                    </li>
   
                    <li class="nav-item">
                        <a class="nav-link text-white" href="/login">
                            <i class="bi bi-box-arrow-in-right"></i> Login
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
</div>


    <!-- Main Content Section -->
    <div class="container mt-5 custom-container full-height-section">
        <div class="row justify-content-center w-100">
            <div class="col-lg-10 col-md-12 col-sm-12"> <!-- Adjust column size -->
                <div class="card shadow-sm custom-card"> <!-- Custom card for padding and height -->
                    <h2 class="text-center">Welcome to  The AgroChat - Smart Nursery Partner 🌿!</h2>
                    <p class="text-center">Register to plant or view listings to purchase plants.</p>
                    <div class="text-center">
               <!--          <a href="/register" class="btn btn-primary mx-2">Register</a> -->
                        <a href="/login" class="btn btn-secondary mx-2">Login</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer Section -->
    <footer class="bg-dark text-white text-center py-3 mt-5">
       <p>&copy; 2025 Nursery. All Rights Reserved.</p>
    </footer>

    <!-- Bootstrap JS and Popper.js CDN -->
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.3/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.min.js"></script>

</body>

</html>
