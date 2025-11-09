<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>All Transactions -Smart Nursery Partner 🌿</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>

<div class="container mt-4">

    <!-- Back Button -->
    <div class="mb-3">
        <a href="/welcome" class="btn btn-outline-secondary">← Back</a>
    </div>

    <h2 class="text-center text-success mb-4">🌿 All Transactions - The AgroChat - Smart Nursery Partner 🌿</h2>

    <!-- Search Form -->
    <form action="/mycart/transactions/search" method="get" class="row g-3 mb-4">
        <div class="col-md-4">
            <input type="text" name="query" class="form-control" placeholder="Search by name or date" value="${param.query}" />
        </div>
        <div class="col-md-3">
            <input type="date" name="startDate" class="form-control" value="${param.startDate}" />
        </div>
        <div class="col-md-3">
            <input type="date" name="endDate" class="form-control" value="${param.endDate}" />
        </div>
        <div class="col-md-2 d-grid gap-2 d-md-flex">
            <button type="submit" class="btn btn-primary">Search</button>
            <a href="/mycart/transactions" class="btn btn-secondary">Reset</a>
        </div>
    </form>

    <!-- No Records -->
    <c:if test="${empty transactions}">
        <div class="alert alert-info text-center">No transactions found.</div>
    </c:if>

    <!-- Transaction List -->
    <c:forEach var="tx" items="${transactions}">
        <div class="card mb-4 shadow">
            <div class="card-header bg-success text-white">
                <strong>Receipt No:</strong> ${tx.receiptNo} |
                <strong>Date:</strong> ${tx.date}
            </div>
            <div class="card-body">
                <p><strong>Customer:</strong> ${tx.customerName}</p>
                <p><strong>Mobile:</strong> ${tx.mobile}</p>
                <p><strong>City:</strong> ${tx.city}</p>

                <!-- Transaction Items -->
                <table class="table table-bordered">
                    <thead class="table-light">
                        <tr>
                            <th>Plant</th>
                            <th>Subplant</th>
                            <th>Qty</th>
                            <th>Price</th>
                            <th>Total</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${tx.items}">
                            <tr>
                                <td>${p.plantName}</td>
                                <td><c:out value="${p.subPlantName}" default="-" /></td>
                                <td>${p.quantity}</td>
                                <td>₹ ${p.price}</td>
                                <td>₹ ${p.totalAmount}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>

                <!-- Totals and PDF -->
              <!-- Totals and PDF -->
<div class="text-end">
    <p><strong>Discount:</strong> ₹ <c:out value="${tx.discount}" default="0.0" /></p>
    <p><strong>GST:</strong> ₹ <c:out value="${tx.taxAmount}" default="0.0" /></p>
    <h5 class="text-success"><strong>Total Paid:</strong> ₹ <c:out value="${tx.totalAmount}" default="0.0" /></h5>
    <c:if test="${not empty tx.pdfPath}">
        <a href="${tx.pdfPath}" class="btn btn-sm btn-outline-primary" target="_blank">📄 Download PDF</a>
    </c:if>
</div>

            </div>
        </div>
    </c:forEach>

</div>

</body>
</html>
