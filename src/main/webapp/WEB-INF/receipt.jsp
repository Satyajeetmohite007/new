<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Receipt -The AgroChat - Smart Nursery Partner 🌿</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>

<div class="container mt-4">

    <!-- Header -->
    <div class="text-center mb-4">
        <h2 class="text-success">🌿 The AgroChat - Smart Nursery Partner 🌿</h2>
        <h4>Receipt No: ${receipt}</h4>
        <p>Date: ${date}</p>
    </div>

    <!-- Customer Details -->
    <div class="mb-3">
        <strong>Customer Name:</strong> ${customerName}<br>
        <strong>Mobile:</strong> ${mobile}<br>
        <strong>City:</strong> ${city}<br>
    </div>

    <!-- Item List Table -->
    <table class="table table-bordered">
        <thead class="table-success">
            <tr>
                <th>Plant</th>
                <th>Sub-Variety</th>
                <th>Category</th>
                <th>Qty</th>
                <th>Price</th>
                <th>Total</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="p" items="${cartdata}">
                <tr>
                    <td>${p.plantName}</td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty p.subPlantName}">${p.subPlantName}</c:when>
                            <c:otherwise>-</c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty p.category}">${p.category}</c:when>
                            <c:otherwise>-</c:otherwise>
                        </c:choose>
                    </td>
                    <td>${p.quantity}</td>
                    <td>₹ ${p.price}</td>
                    <td>₹ ${p.totalAmount}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <!-- Totals -->
    <div class="text-end">
<p><strong>GST (<c:out value="${gst}" default="0.0"/>%):</strong> ₹ <c:out value="${taxAmount}" default="0.0" /></p>
<h4><strong>Total Amount Paid:</strong> ₹ <c:out value="${grandTotal}" default="0.0" /></h4>

    </div>

    <!-- Actions -->
    <div class="text-center mt-4">
        <a href="<c:url value='${pdfPath}'/>" class="btn btn-primary me-2" target="_blank">📄 Download PDF</a>
        <a href="https://wa.me/91${mobile}?text=${whatsappMessage}" class="btn btn-success" target="_blank">📤 Send via WhatsApp</a>
    </div>

    <!-- Footer -->
    <div class="text-center mt-4">
        <em>Thank you for shopping with  The AgroChat - Smart Nursery Partner 🌿</em>
    </div>

</div>

</body>
</html>
