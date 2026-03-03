<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Register Page</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/navbar.css" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/register.css" />

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>


<body style="background: #2c3843; color: white; margin: 0;padding-top: 70px; ">


<%@ include file="navbar.jsp"%>

<div class="container mt-1">
  <div class="register-container">
    <div class="register-title">Register</div>

    <!-- Success message -->
<c:if test="${not empty success}">
    <div style="color: green; font-weight: bold; text-align: center;" class="alert alert-success">
        ${success}
    </div>
</c:if>

<!-- Error message -->
<c:if test="${not empty error}">
    <div style="color: red; font-weight: bold; text-align: center;" class="alert alert-danger">
        ${error}
    </div>
</c:if>

    <form action="${pageContext.request.contextPath}/register" method="post">
      <input type="text" placeholder="Enter your name" name="name" required>
      <input type="text" placeholder="Enter your phone number" name="phone" required>
      <input type="email" placeholder="Enter your email" name="email" required>
      <input type="password" placeholder="Enter your password" name="password" required>
      <button class="register-btn" type="submit">Sign Up</button>
    </form>

			<div class="login-link">
				Already have an account? <a
					href="${pageContext.request.contextPath}/login">Login</a>
			</div>
	</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
