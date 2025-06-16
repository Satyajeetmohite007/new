<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> <!-- Include JSTL taglib -->

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Plant Listings - Nursery App</title>
 	<link rel="icon" href="img/fav.ico" type="image/x-icon">
    <!-- Bootstrap CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Optional Custom CSS -->
    <link rel="stylesheet" href="styles.css">
    <style>
        .navbar-nav .nav-item {
            margin-right: 20px; /* Adjust space as needed */
        }

        .card-body {
            padding: 1rem;
        }

        /* Update the background color to light grey or your preferred color */
        .bg-custom {
            background-color: #f8f9fa; /* Light grey background */
        }

        /* Optionally, adjust text colors if needed */
        .text-custom {
            color: #212529; /* Dark text color */
        }
    </style>
</head>

<body>

    <!-- Header Section -->
    <div class="container-fluid bg-custom text-custom p-4">
        <h1 class="text-center"><img src="img/fav1.jpg" alt="Logo" class="me-3" style="height: 100px; width: 100px; border-radius: 50%;">MBA Plantwala Nursery</h1>
        <p class="text-center">Manage your Plants, buy and sell easily.</p>
        <nav class="navbar navbar-expand-lg navbar-light bg-light">
            <div class="container">
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                      <li class="nav-item">
    <a class="btn btn-info w-100 nav-link " href="/cattle/add">Add Plant</a>
</li>
<li class="nav-item">
    <a class="btn btn-primary w-100 nav-link " href="/mycart/addtocart">Sell Plant</a>
</li>
<li class="nav-item">
    <a class="btn btn-info w-100 nav-link " href="/cattle/viewlist">View My Plants</a>
</li>
<li class="nav-item">
    <a class="btn btn-primary w-100 " href="/cattle/view">View All Plants</a>
</li>
<li class="nav-item">
    <a class="btn btn-primary w-100 " href="mycart/transactions" class="btn btn-outline-success btn-lg">
        🧾 View All Transactions
    </a>
</li>
 <li class="nav-item">
    <a class="btn btn-info w-100 nav-link " href="/requirement/form">New Requirement</a>
</li>
 <li class="nav-item">
    <a class="btn btn-info w-100 nav-link " href="/requirement/list">View Requirements</a>
</li>

<li class="nav-item">
    <a class="btn btn-danger w-100 nav-link " href="/">Logout</a>
</li>

                    </ul>
                </div>
            </div>
        </nav>
    </div>

    <!-- Cattle Listings Section -->
    <div class="container mt-5">
        <h2 class="text-center mb-4">Available Plants for Sale</h2>

        <div class="row">
            <!-- Check if cattle is not empty -->
            <c:forEach var="cattl" items="${cattle}">
                <div class="col-md-4 mb-4">
                    <div class="card">
                        <!-- Placeholder Image -->
                        <img src="/img/img.jpg" class="card-img-top" alt="Cattle Image">
                        <div class="card-body">
                            <h5 class="card-title">${cattl.breed} - ${cattl.age} Years</h5>
                            <p class="card-text"><strong>Price:</strong> Rs:${cattl.price}</p>
                            <p class="card-text"><strong>Qty:</strong> ${cattl.qty} </p>
                            <p class="card-text"><strong>Description:</strong> ${cattl.description}</p>
                            <a href="/cattle/details/${cattl.id}" class="btn btn-primary">View Details</a>

                        </div>
                    </div>
                </div>
            </c:forEach>

            <!-- If there are no cattle, display a message -->
            <c:if test="${empty cattle}">
                <div class="alert alert-info mt-4">No Plants found. Add some plants to the list.</div>
            </c:if>
        </div>

        <!-- Pagination or Load More button -->
    </div>

    <!-- Footer Section -->
    <footer class="bg-dark text-white text-center py-3 mt-5">
        <p>&copy; 2024 Plant Management App. All rights reserved.</p>
    </footer>

    <!-- Bootstrap JS and Popper.js CDN -->
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.3/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.min.js"></script>

</body>
</html>
