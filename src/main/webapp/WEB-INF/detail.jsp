<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Plant List - Nursery Management</title>

    <link rel="icon" href="img/fav.ico" type="image/x-icon">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="<c:url value='/resources/css/styles.css'/>">
</head>

<body>

    <div class="container mt-5">
        <div class="row mb-4 text-center">
            <div class="col-12">
                <h1 class="display-4 text-success">Nursery Management System</h1>
                <p class="lead text-muted">Manage and view the list of plants available in your inventory.</p>
            </div>
        </div>

        <div class="row mb-3">
            <div class="col-12 text-start">
                <a href="<c:url value='/admin/dashboard'/>" class="btn btn-secondary">
                    <i class="bi bi-arrow-left-circle"></i> Back
                </a>
            </div>
        </div>

        <c:if test="${not empty plantList}">
            <table class="table table-striped table-bordered table-hover mt-4">
                <thead class="thead-dark bg-success text-white">
                    <tr>
                        <th>ID</th>
                        <th>Plant Name</th>
                        <th>Age</th>
                        <th>Price</th>
                        <th>Bag</th>
                        <th>Size</th>
                        <th>Gender</th>
                        <th>Deworming</th>
                        <th>Deworming Date</th>
                        <th>Description</th>
                        <th>Owner Name</th>
                        <th>Owner Contact</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="plant" items="${plantList}">
                        <tr>
                            <td>${plant.id}</td>
                            <td>${plant.breed}</td>
                            <td>${plant.age}</td>
                            <td>${plant.price}</td>
                            <td>${plant.bag}</td>
                            <td>${plant.size}</td>
                            <td>${plant.gender}</td>
                            <td>${plant.deworming}</td>
                            <td>${plant.dewormingDate}</td>
                            <td>${plant.description}</td>
                            <td>${username}</td>
                            <td>${phone}</td>
                            <td>
                                <a href="<c:url value='/admin/deleteplant/${plant.id}'/>" class="btn btn-danger btn-sm">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:if>

        <c:if test="${empty plantList}">
            <div class="alert alert-info mt-4">No plant records found. Add some plants to the list.</div>
        </c:if>
    </div>

    <footer class="bg-dark text-white text-center py-3 mt-5">
        <p>&copy; 2024 MBA Plantwala Nursery. All Rights Reserved.</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
