<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Add Requirement -The AgroChat - Smart Nursery Partner 🌿</title>

    <link rel="icon" href="img/fav.ico" type="image/x-icon" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        .navbar-nav .nav-item { margin-right: 20px; }
        .card-body { padding: 1rem; }
        .bg-custom { background-color: #f8f9fa; }
        .text-custom { color: #212529; }
    </style>
</head>
<body>
<div class="container-fluid bg-custom text-custom p-4">
    <h1 class="text-center">Plant Management System</h1>
    <p class="text-center">Record Customer Requirements Easily</p>
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <div class="container">
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="btn btn-info w-100 nav-link" href="/requirement/list">View Requirements</a>
                    </li>
                    <li class="nav-item">
                        <a class="btn btn-primary w-100" href="/welcome">Home</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
</div>

<div class="container mt-4">
    <a href="/welcome" class="btn btn-secondary">← Back</a>
</div>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-lg-10 col-md-12">
            <div class="card shadow-lg">
                <div class="card-body">
                    <h2 class="card-title mb-4 text-center text-primary">Customer Plant Requirement Form</h2>
                    <form action="/requirement/submit" method="post" id="requirementForm">

                        <h5 class="text-success mb-3">Customer Details</h5>
                        <div class="row mb-3">
                            <div class="col-md-4">
                                <label for="customerName" class="form-label">Customer Name</label>
                                <input type="text" name="customerName" class="form-control" required />
                            </div>
                            <div class="col-md-4">
                                <label for="mobile" class="form-label">Mobile Number</label>
                                <input type="tel" name="mobile" class="form-control" maxlength="10"
                                       pattern="[6-9]{1}[0-9]{9}"
                                       title="Enter a valid 10-digit Indian mobile number starting with 6-9"
                                       required />
                            </div>
                            <div class="col-md-4">
                                <label for="city" class="form-label">City</label>
                                <input type="text" name="city" class="form-control" required />
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="advancePaid" class="form-label">Advance Paid (₹)</label>
                            <input type="number" step="0.01" name="advancePaid" class="form-control" required min="0" />
                        </div>

                        <hr />
                        <h5 class="text-success mb-3">Plant Requirements</h5>

                        <div id="plantRows">
                            <div class="row g-3 mb-3 plant-row">
                                <div class="col-md-3">
                                    <input type="text" name="plantItems[0].plantName" class="form-control" placeholder="Plant Name" required />
                                </div>
                                <div class="col-md-3">
                                    <input type="text" name="plantItems[0].breed" class="form-control" placeholder="Breed / Variety" />
                                </div>
                                <div class="col-md-2">
                                    <input type="number" name="plantItems[0].quantity" class="form-control" placeholder="Qty" required min="1" />
                                </div>
                                <div class="col-md-2">
                                    <input type="text" name="plantItems[0].bagSize" class="form-control" placeholder="Bag Size" required />
                                </div>
                                <div class="col-md-2">
                                    <button type="button" class="btn btn-danger w-100 remove-row">Remove</button>
                                </div>
                            </div>
                        </div>

                        <div class="mb-4 text-end">
                            <button type="button" class="btn btn-outline-success" onclick="addRow()">+ Add Plant</button>
                        </div>

                        <div class="text-center">
                            <button type="submit" class="btn btn-success btn-lg">Submit Requirement</button>
                        </div>
                        <div class="text-center mt-2">
                            <a href="/welcome" class="btn btn-secondary btn-lg">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<footer class="bg-dark text-white text-center py-3 mt-5">
    <p>&copy; 2025  Nursery. All Rights Reserved.</p>
</footer>

<script>
    let index = 1;
    function addRow() {
        const rowHtml = `
        <div class="row g-3 mb-3 plant-row">
            <div class="col-md-3">
                <input type="text" name="plantItems[\${index}].plantName" class="form-control" placeholder="Plant Name" required />
            </div>
            <div class="col-md-3">
                <input type="text" name="plantItems[\${index}].breed" class="form-control" placeholder="Breed / Variety" />
            </div>
            <div class="col-md-2">
                <input type="number" name="plantItems[\${index}].quantity" class="form-control" placeholder="Qty" required min="1" />
            </div>
            <div class="col-md-2">
                <input type="text" name="plantItems[\${index}].bagSize" class="form-control" placeholder="Bag Size" required />
            </div>
            <div class="col-md-2">
                <button type="button" class="btn btn-danger w-100 remove-row">Remove</button>
            </div>
        </div>`;
        document.getElementById("plantRows").insertAdjacentHTML('beforeend', rowHtml);
        index++;
    }

    document.addEventListener("click", function(e) {
        if (e.target.classList.contains("remove-row")) {
            e.target.closest(".plant-row").remove();
        }
    });

    document.getElementById("requirementForm").addEventListener("submit", function (e) {
        const mobileInput = document.querySelector('input[name="mobile"]');
        const mobile = mobileInput.value.trim();
        const regex = /^[6-9][0-9]{9}$/;

        if (!regex.test(mobile)) {
            alert("Please enter a valid 10-digit Indian mobile number starting with 6-9.");
            mobileInput.focus();
            e.preventDefault();
        }
    });
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
