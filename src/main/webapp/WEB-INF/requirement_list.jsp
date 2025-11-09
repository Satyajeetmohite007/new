<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Requirement List - Smart Nursery Partner 🌿</title>
    <link rel="icon" href="img/fav.ico" type="image/x-icon" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
<div class="container-fluid bg-custom text-custom p-4">
    <h1 class="text-center">Plant Management System</h1>
    <p class="text-center">View All Customer Requirements</p>
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <div class="container">
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="btn btn-info w-100 nav-link" href="/requirement/form">Add New Requirement</a>
                    </li>
                    <li class="nav-item">
                        <a class="btn btn-primary w-100" href="/welcome">Home</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
</div>

<div class="container mt-4">
    <h2 class="text-center text-success mb-4">Customer Requirements List</h2>
    <div class="table-responsive">
        <table class="table table-bordered table-hover text-center align-middle">
            <thead class="table-dark">
                <tr>
                    <th>Date</th>
                    <th>Customer</th>
                    <th>Mobile</th>
                    <th>City</th>
                    <th>Advance (₹)</th>
                    <th>Plant Details</th>
                    <th>Status</th>
                    <th colspan="2">Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="req" items="${requirements}">
                    <tr>
                        <td>${req.requirementDate}</td>
                        <td>${req.customerName}</td>
                        <td>${req.mobile}</td>
                        <td>${req.city}</td>
                        <td>${req.advancePaid}</td>
                        <td class="text-start">
                            <ul class="mb-0">
                                <c:forEach var="item" items="${req.plantItems}">
                                    <li>
                                        <strong>${item.plantName}</strong> -
                                        ${item.breed} -
                                        ${item.bagSize} bag -
                                        ${item.quantity} qty
                                    </li>
                                </c:forEach>
                            </ul>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${req.status eq 'Completed'}">
                                    <span class="badge bg-success">Completed</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge bg-warning text-dark">Pending</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <a href="/requirement/edit/${req.id}" class="btn btn-sm btn-outline-primary">Edit</a>
                        </td>
                        <td>
                            <form action="/requirement/delete/${req.id}" method="post" onsubmit="return confirm('Are you sure you want to delete this requirement?');">
                                <button type="submit" class="btn btn-sm btn-outline-danger">Delete</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<footer class="bg-dark text-white text-center py-3 mt-5">
    <p>&copy; 2025 Nursery. All Rights Reserved.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
