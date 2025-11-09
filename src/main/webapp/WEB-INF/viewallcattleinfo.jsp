<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Plant List - Smart Nursery Partner 🌿</title>

    <link rel="icon" href="img/fav.ico" type="image/x-icon">
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="<c:url value='/resources/css/styles.css'/>">
</head>
<body>

    <div class="container mt-4">
        <!-- Header -->
        <div class="row mb-4">
            <div class="col-12 text-center">
                <h1>The AgroChat - Smart Nursery Partner 🌿</h1>
                <p>Explore and manage the list of available plants</p>
            </div>
        </div>

        <!-- Back Button -->
        <div class="row">
            <div class="col-12 text-start mb-3">
                <a href="<c:url value='/admin/dashboard'/>" class="btn btn-secondary"><i class="bi bi-arrow-left-circle"></i> Back to Dashboard</a>
            </div>
        </div>

        <!-- Check if the plant list is not empty -->
        <c:if test="${not empty cattleList}">
            <table class="table table-striped table-bordered table-hover mt-4">
                <thead class="thead-dark bg-success text-white">
                    <tr>
                        <th>Owner Name</th>
                        <th>Owner Contact</th>
                        <th>Plant ID</th>
                        <th>Plant Name</th>
                        <th>Age</th>
                        <th>Qty Available</th>
                        <th>Price (₹)</th>
                        <th>Fertilized</th>
                        <th>Fertilizer Date</th>
                        <th>Description</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="user" items="${userList}">
                        <c:forEach var="cattle" items="${user.cattleList}">
                            <tr>
                                <c:if test="${cattle == user.cattleList[0]}">
                                    <td rowspan="${user.cattleList.size()}">${user.username}</td>
                                    <td rowspan="${user.cattleList.size()}">${user.phoneNumber}</td>
                                </c:if>
                                <td>${cattle.id}</td>
                                <td>${cattle.breed}</td> <!-- Used as Plant Name -->
                                <td>${cattle.age}</td>
                                <td>${cattle.qty}</td>
                                <td>${cattle.price}</td>
                                <td>${cattle.deworming}</td> <!-- Reused as Fertilized -->
                                <td>${cattle.dewormingDate}</td> <!-- Reused as Fertilizer Date -->
                                <td>${cattle.description}</td>
                                <td>
                                    <a href="<c:url value='/admin/deletecattle/${cattle.id}'/>" 
                                       class="btn btn-danger btn-sm"
                                       onclick="return confirm('Are you sure you want to delete this plant?');">
                                       Delete
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:forEach>
                </tbody>
            </table>
        </c:if>

        <!-- No records message -->
        <c:if test="${empty cattleList}">
            <div class="alert alert-info mt-4">No plant records found. Add some plants to the list.</div>
        </c:if>

        <!-- Navigation Buttons -->
        <a href="<c:url value='/admin/view'/>" class="btn btn-primary mt-4">All Plants</a>
        <a href="<c:url value='/admin/dashboard'/>" class="btn btn-primary mt-4">Back</a>
    </div>

    <!-- Footer -->
    <footer class="bg-dark text-white text-center py-3 mt-5">
        <p>&copy; 2025  Nursery. All Rights Reserved.</p>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
