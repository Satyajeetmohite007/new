<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cart View - Plant Management System</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body>
<!-- Add this before closing </div> of the container -->
<div class="mt-4">
    <a href="/welcome" class="btn btn-outline-secondary">← Back</a>
</div>
<div class="container mt-4">
    <h2>My Cart</h2>
    <form action="/mycart/addtocart" method="post">
        Plant Name: <input type="text" name="plantName" required>
        Quantity: <input type="number" name="quantity" required>
        <button type="submit" class="btn btn-success">Add to Cart</button>
    </form>
    <br>

    <c:if test="${not empty cartdata}">
        <table class="table table-bordered">
            <thead>
            <tr>
                <th>Plant Name</th>
                <th>Quantity</th>
                <th>Price</th>
                <th>Total</th>
                <th>Action</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${cartdata}" var="p">
                <tr>
                    <td>${p.plantName}</td>
                    <td>${p.quantity}</td>
                    <td>${p.price}</td>
                    <td>${p.totalAmount}</td>
                    <td>
                        <form action="/mycart/remove" method="post" style="display:inline">
                            <input type="hidden" name="name" value="${p.plantName}"/>
                            <button class="btn btn-danger btn-sm">Remove</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <form action="/mycart/applydiscount" method="post">
            <label>Discount (%):</label>
            <input type="number" name="discount" required min="0" max="100">
            <button type="submit" class="btn btn-warning">Apply Discount</button>
        </form>

        <form action="/mycart/removediscount" method="post" class="mt-2">
            <button type="submit" class="btn btn-secondary">Remove Discount</button>
        </form>

        <form action="/mycart/checkout" method="post" class="mt-3">
            <div class="row">
                <div class="col-md-3">
                    <input type="text" name="customerName" class="form-control" placeholder="Customer Name" required>
                </div>
                <div class="col-md-3">
                    <input type="text" name="mobile" class="form-control" placeholder="Mobile Number" required>
                </div>
                <div class="col-md-3">
                    <input type="text" name="city" class="form-control" placeholder="City" required>
                </div>
                <div class="col-md-3">
                    <input type="email" name="email" class="form-control" placeholder="Email (optional)">
                </div>
            </div>
            <button type="submit" class="btn btn-primary mt-2">Checkout</button>
        </form>

        <c:if test="${not empty finalAmount}">
            <div class="mt-3">
                <strong>Total Before Discount:</strong> ₹${totalBefore}<br>
                <strong>After Discount:</strong> ₹${totalAfter}<br>
                <strong>Tax (${gst}%):</strong> ₹${taxAmount}<br>
                <strong>Final Amount:</strong> ₹${finalAmount}<br>
            </div>
        </c:if>

    </c:if>

    <c:if test="${empty cartdata}">
        <p>Your cart is empty.</p>
    </c:if>
</div>
</body>
</html>
