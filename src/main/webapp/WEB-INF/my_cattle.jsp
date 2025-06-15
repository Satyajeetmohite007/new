<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Plant List - Nursery Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <link rel="icon" href="img/fav.ico" type="image/x-icon">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="<c:url value='/resources/css/styles.css'/>">
</head>

<body>

<div class="container mt-5">

    <!-- Header -->
    <div class="text-center mb-4">
        <h1 class="display-4 text-success">Nursery Management System</h1>
        <p class="lead text-muted">Manage and view the list of plants in your nursery.</p>
    </div>

    <!-- Back Button -->
    <div class="mb-3 text-start">
        <a href="<c:url value='/welcome'/>" class="btn btn-secondary">← Back</a>
    </div>

    <!-- Plant List Table -->
    <c:if test="${not empty cattleLis}">
        <table class="table table-striped table-bordered table-hover">
            <thead class="bg-success text-white">
                <tr>
                    <th>ID</th>
                    <th>Plant Name</th>
                    <th>Breed</th>
                    <th>Category</th>
                    <th>Age</th>
                    <th>Quantity</th>
                    <th>Price (₹)</th>
                    <th>Fertilized</th>
                    <th>Fertilizer Date</th>
                    <th>Description</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="cattle" items="${cattleLis}">
                    <tr>
                        <td>${cattle.id}</td>
                        <td>${cattle.breed}</td>
                        <td>${cattle.subBreed}</td>
                        <td>${cattle.category}</td>
                        <td>${cattle.age}</td>
                        <td>${cattle.qty}</td>
                        <td>${cattle.price}</td>
                        <td>${cattle.deworming}</td>
                        <td>
                            <c:choose>
                                <c:when test="${not empty cattle.dewormingDate}">
                                    ${cattle.dewormingDate}
                                </c:when>
                                <c:otherwise>N/A</c:otherwise>
                            </c:choose>
                        </td>
                        <td>${cattle.description}</td>
                        <td>
                            <a href="<c:url value='/cattle/edit/${cattle.id}'/>?id=${cattle.user.id}" class="btn btn-warning btn-sm">Edit</a>
                            <a href="<c:url value='/cattle/delete/${cattle.id}'/>?id=${cattle.user.id}" 
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Are you sure you want to delete this plant?');">
                               Delete
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:if>

    <!-- No Records -->
    <c:if test="${empty cattleLis}">
        <div class="alert alert-info mt-4 text-center">No plant records found. Add some plants to your nursery inventory.</div>
    </c:if>

    <!-- Add Buttons -->
    <div class="mt-4">
        <a href="<c:url value='/cattle/add'/>" class="btn btn-primary">Add New Plant</a>
        <a href="<c:url value='/welcome'/>" class="btn btn-secondary">Back</a>
    </div>

</div>

<!-- Footer -->
<footer class="bg-dark text-white text-center py-3 mt-5">
    <p>&copy; 2025 MBA Plantwala Nursery. All Rights Reserved.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
