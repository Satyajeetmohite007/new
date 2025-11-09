<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="/styles.css">
</head>
<body>
<div class="container-fluid bg-custom text-custom p-4">
    <h1 class="text-center">
        <img src="/img/fav1.png" alt="Logo" class="me-3" style="height: 100px; width: 100px; border-radius: 50%;">
         Nursery - Admin
    </h1>
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <div class="container">
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="btn btn-info w-100 nav-link" href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                   
                    <a href="${pageContext.request.contextPath}/admin/customers" class="btn btn-success mb-3">Manage Customers</a>
                     <li class="nav-item"><a class="btn btn-danger w-100 nav-link" href="/">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>
</div>

<div class="container mt-5">
    <h2 class="mb-4">User Management</h2>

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
            <th>Username</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Role</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="user" items="${users}">
            <tr>
                <td>${user.id}</td>
                <td>${user.username}</td>
                <td>${user.email}</td>
                <td>${user.phoneNumber}</td>
                <td>${user.role}</td>
                <td>${user.status}</td>
                <td>
                    <a class="btn btn-sm btn-warning" href="${pageContext.request.contextPath}/admin/users/edit/${user.id}">Edit</a>
                    <form action="${pageContext.request.contextPath}/admin/users/updateRole" method="post" style="display:inline-block;">
                        <input type="hidden" name="userId" value="${user.id}" />
<select name="role" class="form-select form-select-sm d-inline-block w-auto">
    <option value="USER" ${user.role == 'USER' ? 'selected' : ''}>USER</option>
    <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
    <option value="CUSTOMER" ${user.role == 'CUSTOMER' ? 'selected' : ''}>CUSTOMER</option>
</select>
                        <button type="submit" class="btn btn-sm btn-info">Update Role</button>
                  

                  
                  
                    </form>
                    <a class="btn btn-sm btn-danger" href="${pageContext.request.contextPath}/admin/users/delete/${user.id}" onclick="return confirm('Are you sure?')">Delete</a>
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
