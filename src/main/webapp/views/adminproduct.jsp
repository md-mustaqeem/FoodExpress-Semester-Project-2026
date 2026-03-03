<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>


<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login");
        return;
    }
%>


<style>
.main-content { margin-top: 60px; }

.form-card {
    background: #1f1f1f;
    padding: 25px;
    border-radius: 12px;
    max-width: 500px;
    width: 95%;
    margin: 0 auto;
    margin-top: 30px;
    box-shadow: 0px 0px 10px #000;
}

.form-card label {
    color: #e5e5e5;
    font-weight: 600;
}

.form-card input, .form-card textarea {
    width: 100%;
    padding: 10px;
    border-radius: 6px;
    border: none;
    margin-bottom: 15px;
    font-size: 15px;
    background: #2d2d2d;
    color: white;
}

.btn-submit {
    background: #0d6efd;
    padding: 12px;
    border-radius: 8px;
    width: 100%;
    color: white;
    font-weight: 600;
    border: none;
    cursor: pointer;
    transition: 0.3s;
    font-size: 16px;
}

.btn-submit:hover { background: #084298; }

.page-title {
    color:white;
    margin-bottom:20px;
    text-align:center;
    font-size:28px;
    font-weight:bold;
}
</style>

<!-- SUCCESS -->
<c:if test="${not empty success}">
    <div class="alert alert-success text-center">${success}</div>
</c:if>

<!-- ERROR -->
<c:if test="${not empty error}">
    <div class="alert alert-danger text-center">${error}</div>
</c:if>

<h1 class="page-title"><i class="bi bi-receipt-cutoff"></i> Add New Menu Item</h1>

<div class="form-card">

    <form action="/adminMenu/add" method="post" enctype="multipart/form-data">

        <label>Upload Menu Image:</label>
        <input type="file" name="imageFile" accept="image/*" required>

        <label>Menu Name:</label>
        <input type="text" name="name" placeholder="Enter menu name" required>

        <label>Description:</label>
        <textarea name="description" rows="3" placeholder="Enter description" required></textarea>

        <label>Quantity:</label>
        <input type="number" name="quantity" required>

        <label>Price:</label>
        <input type="number" step="0.01" name="price" required>

        <button class="btn-submit" type="submit">Add Menu</button>
    </form>

</div>
