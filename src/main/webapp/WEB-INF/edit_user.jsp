<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit User</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="/styles.css">
</head>
<body>
<div class="container-fluid bg-custom text-custom p-4">
    <h1 class="text-center">
        <img src="/img/fav1.png" alt="Logo" class="me-3" style="height: 100px; width: 100px; border-radius: 50%;">
        The AgroChat - Smart Nursery Partner 🌿 - Admin
    </h1>
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <div class="container">
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="btn btn-info w-100 nav-link" href="${pageContext.request.contextPath}/admin/users">Manage Users</a></li>
                    <li class="nav-item"><a class="btn btn-danger w-100 nav-link" href="/">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>
</div>

<div class="container mt-5">
    <h2>Edit User Details</h2>

    <form action="${pageContext.request.contextPath}/admin/users/update" method="post">
        <input type="hidden" name="id" value="${user.id}" />

        <div class="mb-3">
            <label class="form-label">Username</label>
            <input type="text" name="username" class="form-control" value="${user.username}" required />
        </div>

        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control" value="${user.email}" required />
        </div>

        <div class="mb-3">
            <label class="form-label">Phone</label>
            <input type="text" name="phoneNumber" class="form-control" value="${user.phoneNumber}" />
        </div>

        <!-- keep password hidden so it doesn't get lost -->
        <input type="hidden" name="password" value="${user.password}" />

        <div class="mb-3">
            <label class="form-label">Status</label>
            <select name="status" class="form-select">
                <option value="Active" ${user.status == 'Active' ? 'selected' : ''}>Active</option>
                <option value="Blocked" ${user.status == 'Blocked' ? 'selected' : ''}>Blocked</option>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Role</label>
            <select name="role" class="form-select">
                <option value="USER" ${user.role == 'USER' ? 'selected' : ''}>USER</option>
                <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
            </select>
        </div>

        <button type="submit" class="btn btn-success">Update User</button>
        <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-secondary">Cancel</a>
    </form>
</div>

<footer class="bg-dark text-white text-center py-3 mt-5">
    <p>&copy; 2025 Nursery App. All rights reserved.</p>
</footer>
</body>
</html>
