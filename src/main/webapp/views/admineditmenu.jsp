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

<h1 class="page-title"><i class="bi bi-pencil-square"></i> Update Menu Item</h1>

<div class="form-card">

    <form action="${pageContext.request.contextPath}/adminMenu/update"
          method="post" enctype="multipart/form-data">

        <input type="hidden" name="id" value="${menu.id}" />

        <!-- IMAGE -->
        <label>Current Image:</label><br>
        <img src="${pageContext.request.contextPath}/images/menu/${menu.imageFileName}"
             width="120" style="border-radius:8px; margin-bottom:12px;"><br>

        <label>Upload New Image (Optional):</label>
        <input type="file" name="imageFile" accept="image/*">

        <label>Menu Name:</label>
        <input type="text" name="name" value="${menu.name}" required>

        <label>Description:</label>
        <textarea name="description" rows="3" required>${menu.description}</textarea>

        <label>Quantity:</label>
        <input type="number" name="quantity" value="${menu.quantity}" required>

        <label>Price:</label>
        <input type="number" step="0.01" name="price" value="${menu.price}" required>

        <button class="btn-submit" type="submit">Update Menu</button>
    </form>

</div>
