<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Search Receipt</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4">
    <h2>Search Receipt</h2>
    <form method="post" action="/receipt/view">
        <div class="mb-3">
            <label for="receiptNo" class="form-label">Enter Receipt Number:</label>
            <input type="text" class="form-control" id="receiptNo" name="receiptNo" required>
        </div>
        <button type="submit" class="btn btn-success">View Receipt</button>
    </form>

    <form method="post" action="/receipt/email" class="mt-3">
        <div class="mb-3">
            <label for="receiptNo2" class="form-label">Email Receipt by Receipt Number:</label>
            <input type="text" class="form-control" id="receiptNo2" name="receiptNo" required>
        </div>
        <button type="submit" class="btn btn-primary">Send Receipt to Email</button>
    </form>

    <c:if test="${not empty error}">
        <div class="alert alert-danger mt-3">${error}</div>
    </c:if>
    <c:if test="${not empty message}">
        <div class="alert alert-success mt-3">${message}</div>
    </c:if>
</div>
</body>
</html>
