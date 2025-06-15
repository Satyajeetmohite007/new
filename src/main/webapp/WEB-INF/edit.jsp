<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Edit Plant - MBA Nursery</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
<div class="container mt-5">
    <h2 class="text-center mb-4">Edit Plant</h2>
    <form action="/cattle/edit/${plant.id}" method="post">
        <input type="hidden" name="id" value="${plant.id}" />

        <!-- Plant Name -->
        <div class="mb-3">
            <label for="breed" class="form-label">Plant Name</label>
            <input type="text" name="breed" class="form-control" id="breed" value="${plant.breed}" readonly />
        </div>

        <!-- Category -->
        <div class="mb-3">
            <label for="category" class="form-label">Category</label>
            <select name="category" id="category" class="form-control" required>
                <option value="" disabled>Select category</option>
                <c:forEach var="cat" items="${categories}">
                    <option value="${cat}" <c:if test="${cat == plant.category}">selected</c:if>>${cat}</option>
                </c:forEach>
            </select>
        </div>

        <!-- Sub Plant Name -->
        <div class="mb-3">
            <label for="subBreed" class="form-label">Sub Plant Name</label>
            <input type="text" name="subBreed" id="subBreed" class="form-control" value="${plant.subBreed}" readonly />
        </div>

        <!-- Color -->
        <div class="mb-3">
            <label for="color" class="form-label">Color</label>
            <select name="color" id="color" class="form-control" required>
                <option value="Green" <c:if test="${plant.color == 'Green'}">selected</c:if>>Green</option>
                <option value="White" <c:if test="${plant.color == 'White'}">selected</c:if>>White</option>
                <option value="Red" <c:if test="${plant.color == 'Red'}">selected</c:if>>Red</option>
                <option value="Golden" <c:if test="${plant.color == 'Golden'}">selected</c:if>>Golden</option>
                <option value="Other" <c:if test="${plant.color == 'Other'}">selected</c:if>>Other</option>
            </select>
        </div>

        <!-- Bag Size -->
        <div class="mb-3">
            <label for="bag" class="form-label">Bag Size</label>
            <input type="number" name="bag" id="bag" class="form-control" value="${plant.bag}" min="0" required />
        </div>

        <!-- Age -->
        <div class="mb-3">
            <label for="age" class="form-label">Age (months)</label>
            <input type="number" name="age" id="age" class="form-control" value="${plant.age}" min="0" required />
        </div>

        <!-- Quantity -->
        <div class="mb-3">
            <label for="qty" class="form-label">Quantity</label>
            <input type="number" name="qty" id="qty" class="form-control" value="${plant.qty}" min="0" required />
        </div>

        <!-- Price -->
        <div class="mb-3">
            <label for="price" class="form-label">Price (₹ per unit)</label>
            <input type="number" name="price" id="price" class="form-control" value="${plant.price}" min="0" step="0.01" required />
        </div>

        <!-- Purchase Date -->
        <div class="mb-3">
            <label for="dewormingDate" class="form-label">Date of Purchasing</label>
            <input type="date" name="dewormingDate" id="dewormingDate" class="form-control" value="${plant.dewormingDate}" />
        </div>

        <!-- Description -->
        <div class="mb-3">
            <label for="description" class="form-label">Description</label>
            <textarea name="description" id="description" class="form-control" rows="4" required>${plant.description}</textarea>
        </div>

        <!-- Buttons -->
        <div class="text-center">
            <button type="submit" class="btn btn-primary">Update Plant</button>
            <a href="/cattle/viewlist?id=${userId}" class="btn btn-secondary ms-2">Cancel</a>
        </div>
    </form>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
