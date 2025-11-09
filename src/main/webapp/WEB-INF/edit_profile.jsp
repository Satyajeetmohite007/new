<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Profile</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
    <h2 class="mb-4 text-center">Edit ${user.role} Profile</h2>

    <form action="/update-profile" method="post">
        <input type="hidden" name="id" value="${user.id}">

        <div class="mb-3">
            <label for="username" class="form-label">Username</label>
            <input type="text" name="username" id="username" class="form-control" value="${user.username}" required>
        </div>

        <div class="mb-3">
            <label for="email" class="form-label">Email</label>
            <input type="email" name="email" id="email" class="form-control" value="${user.email}" required>
        </div>

        <div class="mb-3">
            <label for="phoneNumber" class="form-label">Phone Number</label>
            <input type="text" name="phoneNumber" id="phoneNumber" class="form-control" value="${user.phoneNumber}" required>
        </div>

        <input type="hidden" name="status" value="${user.status}">
        <input type="hidden" name="role" value="${user.role}">

        <button type="submit" class="btn btn-success">Update</button>
        <a href="/${user.role.toString().toLowerCase()}/profile" class="btn btn-secondary">Cancel</a>
    </form>
</div>
</body>
</html>
