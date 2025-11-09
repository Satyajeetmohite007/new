<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Plant Listings - The AgroChat - Smart Nursery Partner 🌿</title>
    <link rel="icon" href="img/fav.ico" type="image/x-icon">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .navbar-nav .nav-item { margin-right: 15px; }
        .card-body { padding: 1rem; }
        .bg-custom { background-color: #f0fff0; }
        .text-custom { color: #2d572c; }
    </style>
</head>

<body>

<!-- Header -->
<div class="container-fluid bg-custom text-custom p-4">
    <h1 class="text-center">
        <img src="img/fav1.png" alt="Logo" class="me-3" style="height: 100px; width: 100px; border-radius: 50%;">
        The AgroChat - Smart Nursery Partner 🌿
    </h1>
    <p class="text-center">Our green touch to Mother Earth</p>

    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <div class="container">
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="btn btn-success nav-link" href="/admin/add">Add Admin</a>
                    </li>
                    <li class="nav-item">
                        <a class="btn btn-success nav-link" href="/plant/add">Add Plant</a>
                    </li>
                    <li class="nav-item">
                        <a class="btn btn-primary nav-link" href="/admin/users">User Management</a>
                    </li>
                    <li class="nav-item">
                        <a class="btn btn-primary nav-link" href="/admin/view">Plant Management</a>
                    </li>
                    <li class="nav-item">
                        <a class="btn btn-danger nav-link" href="/logout">Logout</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
</div>

<!-- Plant Listings -->
<div class="container mt-5">
    <h2 class="text-center mb-4">Available Plants for Sale</h2>

    <!-- Low Stock Alert -->
    <c:if test="${not empty lowStockPlants}">
        <div class="alert alert-warning" role="alert">
            <strong>⚠ Low Stock Alert!</strong> The following plants have less than 10 in stock:
            <ul class="mb-0">
                <c:forEach var="plant" items="${lowStockPlants}">
                    <li>
                        <a href="${pageContext.request.contextPath}/plant/edit/${plant.id}" 
                           class="text-decoration-none fw-bold text-danger">
                            ${plant.name}
                        </a> - ${plant.qty} left
                    </li>
                </c:forEach>
            </ul>
        </div>
    </c:if>
    <!-- End Low Stock Alert -->

    <div class="row">
        <c:if test="${empty userList}">
            <div class="alert alert-warning text-center">
                No plants listed yet. Add some plants to get started!
            </div>
        </c:if>

        <c:forEach var="user" items="${userList}">
            <c:forEach var="plant" items="${user.plantList}">
                <div class="col-md-4 mb-4">
                    <div class="card">
                        <img src="/img/plant.jpg" class="card-img-top" alt="Plant Image">
                        <div class="card-body">
                            <h5 class="card-title">${plant.breed} - ₹${plant.price}</h5>
                            <p class="card-text"><strong>Type:</strong> ${plant.category}</p>
                            <p class="card-text">
                                <strong>Stock:</strong> 
                                <span class="<c:if test='${plant.qty < 10}'>text-danger fw-bold</c:if>">
                                    ${plant.qty} units
                                </span>
                            </p>
                            <p class="card-text"><strong>Description:</strong> ${plant.description}</p>
                            <a href="<c:url value='/admin/vieww?id=${user.id}'/>" class="btn btn-success btn-sm">View Details</a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </c:forEach>
    </div>
</div>


<!-- Footer -->
<footer class="bg-dark text-white text-center py-3 mt-5">
    <p>&copy; 2025 Nursery. All Rights Reserved.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
