<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Plant Details -  The AgroChat - Smart Nursery Partner 🌿</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>


    
<div class="container mt-4">
    <h2 class="text-success text-center">🌿 Plant Details</h2>

    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <div class="card mt-3 shadow">
        <div class="card-header bg-success text-white fs-5">
            ${plant.breed} 
            <c:if test="${not empty plant.subBreed}">
                (${plant.subBreed})
            </c:if>
        </div>
        <div class="card-body">
            <p><strong>Breed:</strong> ${plant.subBreed}</p>
            <p><strong>Category:</strong> ${plant.category}</p>
            <p><strong>Color:</strong> ${plant.color}</p>
            <p><strong>Bag Size:</strong> ${plant.bag}</p>
            <p><strong>Age:</strong> ${plant.age} months</p>
            <p><strong>Quantity:</strong> ${plant.qty}</p>
            <p><strong>Price:</strong> ₹${plant.price} per unit</p>
            <p><strong>Purchased On:</strong> ${plant.dewormingDate}</p>
            <p><strong>Description:</strong> ${plant.description}</p>
        </div>
    </div>

    <div class="mt-4 text-center">
    
     <a href="/welcome" class="btn btn-secondary">← Back to Main Menu</a>
    </div>
</div>
</body>
</html>
