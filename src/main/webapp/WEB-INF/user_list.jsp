<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User List</title>

    <!-- Bootstrap CSS -->
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">

    <!-- Custom CSS -->
    <style>
        body {
            background-color: #f8f9fa;
            font-family: Arial, sans-serif;
        }

        h1 {
            color: #343a40;
            text-align: center;
            margin-top: 30px;
        }

        .container {
            margin-top: 50px;
        }

        .alert {
            margin-top: 20px;
        }

        table {
            width: 100%;
            margin-top: 30px;
        }

        th, td {
            padding: 12px;
            text-align: center;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        td {
            background-color: #ffffff;
        }

        .actions a {
            color: #007bff;
            text-decoration: none;
            margin: 0 5px;
        }

        .actions a:hover {
            text-decoration: underline;
        }

        .btn {
            padding: 8px 12px;
            border-radius: 4px;
            font-size: 14px;
        }

        .btn-block, .btn-block:hover {
            width: 100%;
        }
    </style>
</head>

<body>
<div class="container-fluid bg-custom text-custom p-4">
    <h1 class="text-center">
        <img src="img/fav1.jpg" class="me-3" style="height: 100px; width: 100px; border-radius: 50%;">Cattle Management System
    </h1>
    <p class="text-center">Manage your cattle, buy and sell easily.</p>
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <div class="container">
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav w-100 d-flex justify-content-between">
                    <!-- Left-side buttons -->
                    <div class="d-flex">
                         <li class="nav-item">
                            <a class="btn btn-info w-100 nav-link" href="/admin/dashboard">Go Back</a>
                        </li>
                    </div>
                    
                    <!-- Right-side buttons -->
                    <div class="d-flex">
                       
                        <li class="nav-item">
                            <a class="btn btn-info w-100 nav-link" href="/admin/add">Add Admin</a>
                        </li>
                        <li class="nav-item">
                            <a class="btn btn-primary w-100 nav-link" href="/admin/view">View All Cattle</a>
                        </li>
                    </div>
                </ul>
            </div>
        </div>
    </nav>
</div>

    <div class="container">

        <!-- Page Title -->
        <h1>User List</h1>

        <!-- Display success message -->
        <c:if test="${not empty message}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <strong>Success!</strong> ${message}
                <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
        </c:if>

        <!-- Display error message -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <strong>Error!</strong> ${error}
                <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
        </c:if>

        <!-- Table displaying user list -->
        <table class="table table-bordered table-striped">
            <thead class="thead-dark">
                <tr>
                    <th>Username</th>
                    <th>Email</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <!-- Iterate over the users list -->
                <c:forEach var="user" items="${users}">
                    <tr>
                        <td>${user.username}</td>
                        <td>${user.email}</td>
                        <td>${user.status}</td>
                        <td class="actions">
                            <!-- Action Links -->
                            <a href="${pageContext.request.contextPath}/admin/edit/${user.id}" class="btn btn-warning btn-sm">Edit</a>
                            <a href="${pageContext.request.contextPath}/admin/delete/${user.id}" class="btn btn-danger btn-sm" 
                               onclick="return confirm('Are you sure you want to delete this user?')">Delete</a>
                            <c:if test="${user.status != 'Blocked'}">
                                <a href="${pageContext.request.contextPath}/admin/block/${user.id}" class="btn btn-secondary btn-sm">Block</a>
                            </c:if>
                            <c:if test="${user.status == 'Blocked'}">
                                <a href="${pageContext.request.contextPath}/admin/unblock/${user.id}" class="btn btn-success btn-sm">Unblock</a>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

    </div>

    <!-- Bootstrap JS, Popper.js, and jQuery -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.3/dist/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>

</html>
