<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit User</title>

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

        .form-group {
            margin-bottom: 20px;
        }

        .form-control {
            width: 100%;
            padding: 10px;
            border-radius: 4px;
        }

        .btn {
            padding: 8px 16px;
            font-size: 16px;
            border-radius: 4px;
        }

        .btn-primary {
            background-color: #007bff;
            border: none;
        }

        .btn-primary:hover {
            background-color: #0056b3;
        }

        .alert {
            margin-top: 20px;
        }
    </style>
</head>

<body>

    <div class="container">

<a class="btn btn-primary" href="/admin/users">Back</a>
        <!-- Page Title -->
        <h1>Edit User</h1>

        <!-- Form for editing user details -->
        <form action="${pageContext.request.contextPath}/admin/edit/${user.id}" method="post">
        
            <div class="form-group">
                <label for="username">Username</label>
                <!-- Input field for the username, using the value from the user object -->
                <input type="text" id="username" name="username" value="${user.username}" class="form-control" required />
            </div>
            <div class="form-group">
                <label for="email">Email</label>
                <!-- Input field for the email, using the value from the user object -->
                <input type="email" id="email" name="email" value="${user.email}" class="form-control" required />
            </div>
            <div class="form-group">
                <label for="status">Status</label>
                <!-- Dropdown for selecting user status, checking the current status -->
                <select id="status" name="status" class="form-control">
                    <option value="Active" ${user.status == 'Active' ? 'selected' : ''}>Active</option>
                    <option value="Blocked" ${user.status == 'Blocked' ? 'selected' : ''}>Blocked</option>
                </select>
            </div>
            <div class="form-group">
                <button type="submit" class="btn btn-primary">Save Changes</button>
                <a class="btn btn-primary" href="/admin/users">Cancel</a>
            </div>
        </form>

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

    </div>

    <!-- Bootstrap JS, Popper.js, and jQuery -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.3/dist/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

</body>

</html>
