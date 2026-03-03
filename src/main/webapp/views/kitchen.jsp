<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Kitchen Page</title>

<!-- Bootstrap & Navbar -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/navbar.css" />



<style>
/* 🌈 Page Background */
body {
    background: linear-gradient(135deg, #1e293b, #0f172a, #1e293b);
    color: white;
    margin: 0;
    font-family: 'Poppins', sans-serif;
    min-height: 100vh;
    padding-top: 30px;  
}

/* 🏠 Page Header */
h1 {
    font-size: 2.4rem;
    font-weight: 700;
    color: #f8fafc;
    text-shadow: 0 4px 20px rgba(255,255,255,0.15);
    letter-spacing: 1px;
}

/* 🖼️ Image Gallery Layout */
.kitchen-images {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(380px, 1fr));
    gap: 32px;
    justify-items: center;
    padding: 40px 20px;
}

/* 🍽️ Image Card Styling */
.kitchen-images img {
    width: 100%;
    max-width: 480px; /* image size increased */
    height: 320px; /* bigger height */
    border-radius: 20px;
    object-fit: cover;
    box-shadow: 0 8px 28px rgba(0,0,0,0.5);
    border: 3px solid rgba(255,255,255,0.15);
    transition: all 0.4s ease;
}

/* ✨ Hover Effect */
.kitchen-images img:hover {
    transform: scale(1.06);
    box-shadow: 0 12px 40px rgba(255,255,255,0.25);
    border-color: #facc15;
    cursor: pointer;
}

/* 🧱 Container Adjustment */
.container {
    margin-top: 60px;
    margin-bottom: 60px;
    border-radius: 20px;
    background: rgba(255,255,255,0.05);
    padding: 40px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.4);
}
</style>
</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="container text-center">
    <h1 class="mb-2">🍲 Deliciously Updated Every Sunday 🍲</h1><hr>
    
    <div class="kitchen-images">
        <c:forEach var="img" items="${kitchenImages}">
            <img src="${pageContext.request.contextPath}/images/kitchen/${img}" alt="Kitchen Image">
        </c:forEach>
    </div>
</div>


   <!-- Footer -->
    <footer class="bg-dark text-white text-center py-4">
        <p>© 2025 FoodExpress. All rights reserved.</p>
        <div class="socials mt-2">
            <a href="#" class="text-white mx-2">Facebook</a>
            <a href="#" class="text-white mx-2">Instagram</a>
            <a href="#" class="text-white mx-2">Twitter</a>
        </div>
    </footer>

</body>
</html>
