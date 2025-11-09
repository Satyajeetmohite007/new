<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Receipt -  The AgroChat - Smart Nursery Partner 🌿</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
    <div class="card shadow-lg">
        <div class="card-header bg-success text-white text-center">
            <h3>🌿 The AgroChat - Smart Nursery Partner 🌿 - Receipt</h3>
        </div>
        <div class="card-body">
            <h5 class="text-primary mb-3">Receipt No: <strong>${receipt}</strong></h5>
            <p><strong>Customer:</strong> ${customerName}</p>
            <p><strong>Mobile:</strong> ${mobile}</p>
            <p><strong>City:</strong> ${city}</p>
            <p><strong>Date:</strong> ${date}</p>

            <hr>

            <h5 class="mb-3">🧾 Purchased Items:</h5>
            <table class="table table-bordered">
                <thead class="table-success">
                <tr>
                    <th>Plant</th>
                    <th>Sub-variety</th>
                    <th>Qty</th>
                    <th>Price</th>
                    <th>Total</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="item" items="${cartdata}">
                    <tr>
                        <td>${item.plantName}</td>
                        <td>${item.subPlantName}</td>
                        <td>${item.quantity}</td>
                        <td>₹ ${item.price}</td>
                        <td>₹ ${item.totalAmount}</td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>

            <div class="text-end">
                <p><strong>GST (${gst}%):</strong> ₹ ${taxAmount}</p>
                <h4 class="text-success">Grand Total: ₹ ${totalAmount}</h4>
            </div>

            <hr>

            <div class="d-flex justify-content-between">
                <a href="${pdfPath}" class="btn btn-outline-primary" target="_blank">📄 Download PDF Receipt</a>

                <a href="https://wa.me/?text=${whatsappMessage}" target="_blank"
                   class="btn btn-success">📲 Share on WhatsApp</a>

                <a href="<c:url value='/customer/cart/addtocart'/>" class="btn btn-secondary">🛒 New Order</a>
                <a href="<c:url value='/welcomeCust'/>" class="btn btn-secondary">← Back to Home</a>
                
            </div>
        </div>
    </div>
</div>
</body>
</html>
