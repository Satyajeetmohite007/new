<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Cart - Smart Nursery Partner 🌿</title>
    <link rel="icon" href="img/fav.ico" type="image/x-icon">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="container mt-4">
    <h2 class="mb-4">🛒 Your Plant Cart</h2>

    <c:if test="${not empty message}">
        <div class="alert alert-success">${message}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <c:if test="${not empty cartdata}">
        <table class="table table-bordered table-striped">
            <thead class="table-success">
                <tr>
                    <th>#</th>
                    <th>Plant Name</th>
                    <th>Quantity</th>
                    <th>Unit Price (₹)</th>
                    <th>Total Price (₹)</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="item" items="${cartdata}" varStatus="loop">
                    <tr>
                        <td>${loop.index + 1}</td>
                        <td>${item.plantName}</td>
                        <td>${item.quantity}</td>
                        <td>${item.price}</td>
                        <td>${item.totalAmount}</td>
                        <td>
                            <form action="/mycart/remove" method="post" style="display:inline;">
                                <input type="hidden" name="name" value="${item.plantName}" />
                                <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('Remove this item from the cart?');">Remove</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

        <div class="border p-3 rounded bg-light">
            <h5>🧾 Customer Details for Checkout</h5>
            <form action="/mycart/checkout" method="post" class="row g-3 mt-2">
                <div class="col-md-4">
                    <label class="form-label">Name *</label>
                    <input type="text" name="customerName" class="form-control" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Mobile *</label>
                    <input type="text" name="mobile" class="form-control" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label">City *</label>
                    <input type="text" name="city" class="form-control" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Email (Optional)</label>
                    <input type="email" name="email" class="form-control">
                </div>
                <div class="col-12 d-flex justify-content-between">
                    <a href="/mycart/addtocart" class="btn btn-secondary">➕ Add More Plants</a>
                    <button type="submit" class="btn btn-success">✅ Confirm & Checkout</button>
                </div>
            </form>
        </div>
    </c:if>

    <c:if test="${empty cartdata}">
        <div class="alert alert-info mt-3">Your cart is currently empty.</div>
        <a href="/mycart/addtocart" class="btn btn-primary">Browse Plants</a>
    </c:if>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
