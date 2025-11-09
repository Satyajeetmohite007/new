<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Plant List - Smart Nursery Partner 🌿</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="icon" href="img/fav.ico" type="image/x-icon">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css">
</head>
<body>

<div class="container mt-4">
    <!-- Header -->
    <div class="text-center mb-4">
        <h1>The AgroChat - Smart Nursery Partner 🌿</h1>
        <p class="text-muted">Explore and manage your nursery's plant inventory</p>
    </div>

    <!-- Search Form -->
    <form method="get" action="<c:url value='/cattle/view'/>" class="row g-2 mb-4">
        <div class="col-md-4">
            <input type="text" name="plantName" class="form-control" placeholder="Search by Plant Name" value="${plantName}">
        </div>
        <div class="col-md-2">
            <button type="submit" class="btn btn-success w-100">Search</button>
        </div>
        <div class="col-md-2">
            <a href="<c:url value='/cattle/view'/>" class="btn btn-secondary w-100">Reset</a>
        </div>
    </form>

    <!-- Back -->
    <div class="mb-3">
        <a href="<c:url value='/welcome'/>" class="btn btn-outline-secondary">← Back to Home</a>
    </div>

    <!-- Table Display -->
    <c:if test="${not empty cattleList}">
        <table class="table table-bordered table-hover table-striped">
            <thead class="table-success">
                <tr>
                    <th>Owner</th>
                    <th>Phone</th>
                    <th>ID</th>
                    <th>Plant</th>
                    <th>Sub-Variety</th>
                    <th>Category</th>
                    <th>Age</th>
                    <th>Qty</th>
                    <th>Price (₹)</th>
                    <th>Fertilized</th>
                    <th>Fertilizer Date</th>
                    <th>Description</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:set var="lastUserId" value="0" />
                <c:forEach var="plant" items="${cattleList}" varStatus="loop">
                    <tr>
                        <c:if test="${lastUserId != plant.user.id}">
                            <c:set var="count" value="0" />
                            <c:forEach var="p" items="${cattleList}">
                                <c:if test="${p.user.id == plant.user.id}">
                                    <c:set var="count" value="${count + 1}" />
                                </c:if>
                            </c:forEach>
                            <td rowspan="${count}">${plant.user.username}</td>
                            <td rowspan="${count}">${plant.user.phoneNumber}</td>
                            <c:set var="lastUserId" value="${plant.user.id}" />
                        </c:if>
                        <c:if test="${lastUserId == plant.user.id && loop.index > 0}">
                            <!-- skip owner and phone -->
                        </c:if>
                        <td>${plant.id}</td>
                        <td>
                            <c:choose>
                                <c:when test="${not empty plantName && fn:toLowerCase(plant.breed) == fn:toLowerCase(plantName)}">
                                    <span class="bg-warning fw-bold p-1">${plant.breed}</span>
                                </c:when>
                                <c:otherwise>
                                    ${plant.breed}
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>${plant.subBreed}</td>
                        <td>${plant.category}</td>
                        <td>${plant.age}</td>
                        <td>${plant.qty}</td>
                        <td>${plant.price}</td>
                        <td>${plant.deworming}</td>
                        <td>${plant.dewormingDate}</td>
                        <td>${plant.description}</td>
                       <td class="text-nowrap">
    <div class="d-flex flex-column gap-1">
        <a href="<c:url value='/cattle/details/${plant.id}'/>"
           class="btn btn-info btn-sm px-2 py-0">Details</a>

    </div>
</td>

                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:if>

    <!-- Empty State -->
    <c:if test="${empty cattleList}">
        <div class="alert alert-info text-center mt-4">
            No plant records found. Add some plants to the inventory.
        </div>
    </c:if>

    <!-- Add Plant -->
    <div class="mt-4 text-center">
        <a href="<c:url value='/cattle/add'/>" class="btn btn-primary">➕ Add New Plant</a>
        <a href="<c:url value='/welcome'/>" class="btn btn-secondary ms-2">Back</a>
    </div>
</div>

<!-- Footer -->
<footer class="bg-dark text-white text-center py-3 mt-5">
    <p>&copy; 2025 Nursery. All Rights Reserved.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
