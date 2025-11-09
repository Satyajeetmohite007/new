<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Customer Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container-fluid bg-custom text-custom p-4">
    <h1 class="text-center">
        <img src="/img/fav1.png" alt="Logo" class="me-3" style="height: 100px; width: 100px; border-radius: 50%;">
         The AgroChat - Smart Nursery Partner 🌿 - Customers
    </h1>
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <div class="container">
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="btn btn-info w-100 nav-link" href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                    <li class="nav-item"><a class="btn btn-danger w-100 nav-link" href="/">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>
</div>

<div class="container mt-5">
    <h2 class="mb-4">Customer Management</h2>

    <c:if test="${not empty message}">
        <div class="alert alert-success">${message}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <table class="table table-bordered table-striped">
        <thead class="table-dark">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
      <c:forEach var="user" items="${customers}">
    <tr>
        <td>${user.id}</td>
        <td>${user.username}</td>
        <td>${user.email}</td>
        <td>${user.phoneNumber}</td>
        <td>${user.status}</td>
        <td>
            <a class="btn btn-sm btn-warning" href="${pageContext.request.contextPath}/admin/customers/edit/${user.id}">Edit</a>
            <a class="btn btn-sm btn-danger" href="${pageContext.request.contextPath}/admin/customers/delete/${user.id}" onclick="return confirm('Are you sure?')">Delete</a>
            <form action="${pageContext.request.contextPath}/admin/customers/block/${user.id}" method="post" style="display:inline;">
                <button type="submit" class="btn btn-sm ${user.status == 'Blocked' ? 'btn-success' : 'btn-secondary'}" 
                    onclick="return confirm('Are you sure you want to ${user.status == 'Blocked' ? 'unblock' : 'block'} this customer?')">
                    ${user.status == 'Blocked' ? 'Unblock' : 'Block'}
                </button>
            </form>
        </td>
    </tr>
</c:forEach>

        </tbody>
    </table>
</div>

<footer class="bg-dark text-white text-center py-3 mt-5">
    <p>&copy; 2025 Nursery App. All rights reserved.</p>
</footer>
</body>
</html>
