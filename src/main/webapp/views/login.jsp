<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Login Page</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/navbar.css" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css" />

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>

<body style="background: #2c3843; color: white; margin: 0;padding-top: 70px; ">

<%@ include file="navbar.jsp"%>

<div class="container mt-1">
  <div class="login-container">
    <div class="login-title">Login</div>

    <!-- Error message -->
<c:if test="${not empty error}">
    <div style="color:red; font-weight:bold; font-size:18px; margin-bottom:10px;">
        ${error}
    </div>
</c:if>

    <form action="${pageContext.request.contextPath}/login" method="post">
      <input type="email" placeholder="Enter your email" name="email" required>
      <input type="password" placeholder="Enter your password" name="password" required>
      <button class="login-btn" type="submit">Sign In</button>
    </form>

    <div class="register-link">
      Don't have an account? 
      <a href="${pageContext.request.contextPath}/register">Register</a>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
