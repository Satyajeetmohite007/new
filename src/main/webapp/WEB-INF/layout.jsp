<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:if test="${not empty success}">
    <div class="alert alert-success mt-4">${success}</div>
</c:if>

<c:if test="${not empty error}">
    <div class="alert alert-danger mt-4">${error}</div>
</c:if>
