<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Requirement -The AgroChat - Smart Nursery Partner 🌿</title>
    <link rel="icon" href="/img/fav.ico" type="image/x-icon" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
<div class="container-fluid bg-custom text-custom p-4">
    <h1 class="text-center">Edit Customer Requirement</h1>
    <nav class="navbar navbar-expand-lg navbar-light bg-light mt-3">
        <div class="container">
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="btn btn-info w-100 nav-link" href="/requirement/list">Back to List</a>
                    </li>
                    <li class="nav-item">
                        <a class="btn btn-primary w-100" href="/welcome">Home</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
</div>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-lg-10 col-md-12">
            <div class="card shadow-lg">
                <div class="card-body">
                    <h2 class="text-center text-success mb-4">Update Requirement</h2>
                    <form action="/requirement/update/${requirement.id}" method="post">

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="customerName" class="form-label">Customer Name</label>
                                <input type="text" name="customerName" class="form-control" id="customerName" value="${requirement.customerName}" required />
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="mobile" class="form-label">Mobile</label>
                                <input type="text" name="mobile" class="form-control" id="mobile" value="${requirement.mobile}" required />
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="city" class="form-label">City</label>
                                <input type="text" name="city" class="form-control" id="city" value="${requirement.city}" required />
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="advancePaid" class="form-label">Advance Paid (₹)</label>
                                <input type="number" name="advancePaid" class="form-control" id="advancePaid" value="${requirement.advancePaid}" required />
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="status" class="form-label">Status</label>
                                <select name="status" id="status" class="form-control" required>
                                    <option value="Pending" ${requirement.status == 'Pending' ? 'selected' : ''}>Pending</option>
                                    <option value="Completed" ${requirement.status == 'Completed' ? 'selected' : ''}>Completed</option>
                                </select>
                            </div>
                        </div>

                        <h4 class="mt-4">Plant Items</h4>
                        <div id="plantItems">
                            <c:forEach var="item" items="${requirement.plantItems}" varStatus="loop">
                                <div class="border p-3 rounded mb-3">
                                    <input type="hidden" name="plantItems[${loop.index}].id" value="${item.id}" />
                                    <div class="row">
                                        <div class="col-md-3 mb-2">
                                            <label class="form-label">Plant Name</label>
                                            <input type="text" name="plantItems[${loop.index}].plantName" class="form-control" value="${item.plantName}" required />
                                        </div>
                                        <div class="col-md-3 mb-2">
                                            <label class="form-label">Breed</label>
                                            <input type="text" name="plantItems[${loop.index}].breed" class="form-control" value="${item.breed}" required />
                                        </div>
                                        <div class="col-md-3 mb-2">
                                            <label class="form-label">Bag Size</label>
                                            <input type="text" name="plantItems[${loop.index}].bagSize" class="form-control" value="${item.bagSize}" required />
                                        </div>
                                        <div class="col-md-3 mb-2">
                                            <label class="form-label">Quantity</label>
                                            <input type="number" name="plantItems[${loop.index}].quantity" class="form-control" value="${item.quantity}" required />
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>

                        <div class="text-center mt-4">
                            <button type="submit" class="btn btn-success btn-lg">Update Requirement</button>
                            <a href="/requirement/list" class="btn btn-secondary btn-lg">Cancel</a>
                        </div>

                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<footer class="bg-dark text-white text-center py-3 mt-5">
    <p>&copy; 2025 Nursery. All Rights Reserved.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
