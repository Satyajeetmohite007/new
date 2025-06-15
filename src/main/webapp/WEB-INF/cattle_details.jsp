<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Plant Details - MBA Plantwala Nursery</title>

    <link rel="icon" href="img/fav.ico" type="image/x-icon">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="styles.css">

    <style>
        body {
            background: url('img/img1.jpg') no-repeat center center fixed;
            background-size: cover;
        }

        .navbar-brand,
        .nav-link {
            font-weight: 500;
        }

        .card {
            background-color: rgba(255, 255, 255, 0.95);
            border-radius: 12px;
        }

        .header-banner {
            background: linear-gradient(to right, #2e7d32, #81c784);
            color: white;
        }

        .btn-contact {
            background-color: #4caf50;
            border: none;
        }

        .btn-contact:hover {
            background-color: #388e3c;
        }

        footer {
            background-color: #2e7d32;
            color: #fff;
        }
    </style>
</head>

<body>

<!-- Header Section -->
<div class="container-fluid header-banner p-4">
    <h1 class="text-center display-5 fw-bold">
        MBA Plantwala Nursery - Plant Details
    </h1>
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="/welcome">🏠 Home</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="/cattle/view">🌿 View All Plants</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/">🚪 Logout</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
</div>

<!-- Plant Details Section -->
<div class="container mt-5">
    <div class="row">
        <div class="col-lg-8 offset-lg-2">
            <div class="card shadow-lg p-4">
                <h2 class="text-center mb-4 text-success">${cattle.breed}</h2>
                <div class="row">
                    <div class="col-md-6">
                        <p><strong>Color:</strong> ${cattle.color}</p>
                        <p><strong>Age:</strong> ${cattle.age} years</p>
                        <p><strong>Price:</strong> ₹${cattle.price}</p>
                    </div>
                    <div class="col-md-6">
                        <p><strong>Description:</strong> ${cattle.description}</p>
                        <p><strong>Nursery Admin:</strong> ${cattle.owner.username}</p>
                        <p><strong>Contact Number:</strong> ${cattle.owner.phoneNumber}</p>
                        <a href="mailto:${cattle.owner.email}" class="btn btn-contact text-white mt-2">📧 Contact via Email</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Footer Section -->
<footer class="text-center py-3 mt-5">
    <p>&copy; 2025 MBA Plantwala Nursery. All rights reserved.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.3/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.min.js"></script>

</body>
</html>
