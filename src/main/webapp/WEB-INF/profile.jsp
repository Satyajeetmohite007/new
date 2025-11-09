<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${user.role} Profile</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-3">

    <!-- Back Button Top Left -->
    <div class="mb-3">
        <a href="<c:choose>
                    <c:when test='${user.role == "ADMIN"}'>/admin/dashboard</c:when>
                    <c:when test='${user.role == "USER"}'>/welcome</c:when>
                    <c:otherwise>/welcomeCust</c:otherwise>
                 </c:choose>" 
           class="btn btn-secondary">
           ← Back
        </a>
    </div>

    <h2 class="mb-4 text-center">${user.role} Profile</h2>

    <c:if test="${not empty message}">
        <div class="alert alert-success">${message}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <table class="table table-bordered">
        <tr><th>ID</th><td>${user.id}</td></tr>
        <tr><th>Username</th><td>${user.username}</td></tr>
        <tr><th>Email</th><td>${user.email}</td></tr>
        <tr><th>Phone Number</th><td>${user.phoneNumber}</td></tr>
        <tr><th>Status</th><td>${user.status}</td></tr>
        <tr><th>Role</th><td>${user.role}</td></tr>
    </table>

    <div class="d-flex justify-content-between">
        <a href="/${user.role.toString().toLowerCase()}/edit-profile" class="btn btn-primary">Edit Profile</a>
        <a href="/logout" class="btn btn-danger">Logout</a>
    </div>
</div>
</body>
</html>
