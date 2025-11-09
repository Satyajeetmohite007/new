<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Cart -  The AgroChat - Smart Nursery Partner 🌿</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
</head>
<body>
<div class="container mt-4">
    <h2 class="text-center text-success">🌿  The AgroChat - Smart Nursery Partner 🌿 - Customer Cart</h2>

    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <div class="mt-4">
        <a href="<c:url value='/welcomeCust'/>" class="btn btn-outline-secondary">← Back</a>
    </div>

    <!-- Add Plant Form -->
    <form action="<c:url value='/customer/cart/addtocart'/>" method="post" class="row g-3 mb-4">
        <div class="col-md-4">
            <select class="form-select" id="plantSelect" name="plantId" required>
                <option value="">-- Select Plant --</option>
                <c:forEach var="plant" items="${plantList}">
                    <option value="${plant.id}">${plant.breed} (Stock: ${plant.qty})</option>
                </c:forEach>
            </select>
        </div>

        <div class="col-md-3">
            <select class="form-select" id="subPlantSelect" name="subPlantName" disabled>
                <option value="">-- Select Variety --</option>
            </select>
        </div>

        <div class="col-md-2">
            <input type="number" class="form-control" name="quantity" min="1" placeholder="Qty" required>
        </div>

        <div class="col-md-3">
            <button class="btn btn-secondary w-100">Add to Cart</button>
        </div>
    </form>

    <!-- Cart Table -->
    <table class="table table-bordered table-striped">
        <thead class="table-success">
        <tr>
            <th>Plant</th>
            <th>Sub-variety</th>
            <th>Qty</th>
            <th>Price</th>
            <th>Discount Applied</th>
            <th>Total</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <c:choose>
            <c:when test="${empty cartdata}">
                <tr>
                    <td colspan="7" class="text-center text-muted">No items in the cart</td>
                </tr>
            </c:when>
            <c:otherwise>
                <c:forEach var="p" items="${cartdata}">
                    <tr>
                        <td>${p.plantName}</td>
                        <td>${p.subPlantName}</td>
                        <td>${p.quantity}</td>
                        <td>₹ ${p.price}</td>
                        <td>
                            <c:choose>
                                <c:when test="${discount > 0}">Yes (${discount}%)</c:when>
                                <c:otherwise>No</c:otherwise>
                            </c:choose>
                        </td>
                        <td>₹ ${p.totalAmount}</td>
                        <td>
                            <form action="<c:url value='/customer/cart/remove'/>" method="post">
                                <input type="hidden" name="name" value="${p.plantName}"/>
                                <input type="hidden" name="subName" value="${p.subPlantName}"/>
                                <button class="btn btn-danger btn-sm">Remove</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </c:otherwise>
        </c:choose>
        </tbody>
    </table>

    <!-- Billing Section -->
    <div class="text-end mb-4">
        <p><strong>Total Before Discount:</strong> ₹ <c:out value="${totalBefore}" default="0.0"/></p>
        <p><strong>Discount Applied:</strong> <c:out value="${discount}" default="0.0"/>%</p>
        <p><strong>Total After Discount:</strong> ₹ <c:out value="${totalAfter}" default="0.0"/></p>
        <p><strong>GST (<c:out value="${gst}" default="0.0"/>%):</strong> ₹ <c:out value="${taxAmount}" default="0.0"/></p>
        <h4 class="text-success">Grand Total: ₹ <c:out value="${finalAmount}" default="0.0"/></h4>
    </div>

    <!-- Checkout -->
    <!-- Checkout -->
<form action="<c:url value='/customer/cart/checkout'/>" method="post"
      onsubmit="return confirm('Are you sure you want to proceed to checkout and generate the bill?')">
    <h4 class="mt-4">Customer Details</h4>

    <div class="mb-3">
        <input type="text" name="customerName" class="form-control" placeholder="Customer Name" required
               pattern="[A-Za-z\s]{2,}" title="Please enter a valid name (only letters and spaces, min 2 characters)">
    </div>

    <div class="mb-3">
        <input type="tel" name="mobile" class="form-control" placeholder="Mobile Number" required
               pattern="[6-9][0-9]{9}" title="Enter a valid 10-digit mobile number starting with 6, 7, 8, or 9">
    </div>

    <div class="mb-3">
        <input type="text" name="city" class="form-control" placeholder="City" required
               pattern="[A-Za-z\s]{2,}" title="Please enter a valid city name (only letters and spaces)">
    </div>

    <div class="mb-3">
        <input type="email" name="email" class="form-control" placeholder="Email (optional)"
               title="Enter a valid email address (optional)">
    </div>

    <div class="form-check mb-3">
        <input type="checkbox" class="form-check-input" id="paymentCheck" name="paymentDone" required>
        <label class="form-check-label" for="paymentCheck">
            I have completed the payment.
        </label>
    </div>

    <button type="submit" class="btn btn-success">Checkout & Generate Receipt</button>
    <a href="<c:url value='/welcomeCust'/>" class="btn btn-secondary">← Back to Home</a>
</form>


</div>

<!-- JS for dynamic subplant loading -->
<script>
$(document).ready(function () {
    const cartIsEmpty = ${empty cartdata};
    if (cartIsEmpty) {
        $('form[action$="/checkout"] button[type="submit"]').prop('disabled', true);
    }
});

    $(document).ready(function () {
        $('#plantSelect').change(function () {
            let plantId = $(this).val();
            let $subPlantSelect = $('#subPlantSelect');
            $subPlantSelect.empty();

            if (plantId) {
                $.ajax({
                    url: '/cattle/getSubBreeds/' + plantId,
                    method: 'GET',
                    success: function (data) {
                        if (data.length > 0) {
                            $subPlantSelect.prop('disabled', false);
                            $subPlantSelect.append('<option value="">-- Select Variety --</option>');
                            data.forEach(function (subBreed) {
                                $subPlantSelect.append('<option value="' + subBreed + '">' + subBreed + '</option>');
                            });
                        } else {
                            $subPlantSelect.prop('disabled', true);
                            $subPlantSelect.append('<option value="">No varieties available</option>');
                        }
                    },
                    error: function () {
                        alert('Failed to fetch varieties. Please try again.');
                        $subPlantSelect.prop('disabled', true);
                        $subPlantSelect.append('<option value="">Error loading varieties</option>');
                    }
                });
            } else {
                $subPlantSelect.prop('disabled', true);
                $subPlantSelect.append('<option value="">-- Select Variety --</option>');
            }
        });

        $('#plantSelect').trigger('change'); // Load on start if selected
    });
</script>
</body>
</html>
