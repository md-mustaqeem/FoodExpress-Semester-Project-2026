<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/adminnavbar.css">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

<style>
    body { background: #2c3843; color: white; margin: 0; }
    .sidebar { width: 240px; background: #1f2a33; height: 100vh; position: fixed; top: 0; left: 0; padding-top: 80px; }
    .sidebar a { display: block; padding: 15px 20px; font-size: 17px; color: white; text-decoration: none; border-bottom: 1px solid #2b3a44; transition: 0.3s; }
    .sidebar a:hover { background: #26333d; }
    .sidebar a.active { background: #0099cc; color: white; font-weight: bold; }
    .main-content { margin-left: 250px; padding: 20px; margin-top: 80px; }
</style>

</head>
<body>

<%
    String admin = (String) session.getAttribute("admin");

    if (admin == null) {
        response.sendRedirect("login");
        return;
    }
%>

<%@ include file="adminnavbar.jsp" %>

<div class="sidebar">

    <a href="admin-dashbord?view=home"
        class="${param.view == 'home' ? 'active' : ''}">
        <i class="bi bi-house-door-fill"></i> Home
    </a>

    <a href="admin-dashbord?view=orders"
        class="${param.view == 'orders' ? 'active' : ''}">
        <i class="bi bi-receipt"></i> AllOrders
    </a>

    <a href="admin-dashbord?view=paymentuser"
        class="${param.view == 'paymentuser' ? 'active' : ''}">
        <i class="bi bi-cash-stack"></i> Payments
    </a>

    <a href="admin-dashbord?view=kitchen"
        class="${param.view == 'kitchen' ? 'active' : ''}">
        <i class="bi bi-image"></i> Kitchen Upload
    </a>

    <a href="admin-dashbord?view=products"
        class="${param.view == 'products' ? 'active' : ''}">
        <i class="bi bi-box-seam"></i> AddMenu
    </a>

    <a href="${pageContext.request.contextPath}/adminMenu/view"
       class="${param.view == 'viewproducts' ? 'active' : ''}">
        <i class="bi bi-box-seam"></i> ViewMenu
    </a>
    
    <a href="admin-dashbord?view=users"
        class="${param.view == 'users' ? 'active' : ''}">
        <i class="bi bi-people-fill"></i> Users
    </a>

    <a href="admin-dashbord?view=settings"
        class="${param.view == 'settings' ? 'active' : ''}">
        <i class="bi bi-gear-fill"></i> Settings
    </a>
    


</div>

<div class="main-content">
    <c:choose>

        <c:when test="${param.view == 'home'}">
            <%@ include file="adminhome.jsp" %>
        </c:when>

        <c:when test="${param.view == 'orders'}">
            <%@ include file="allOrders.jsp" %>
        </c:when>

        <c:when test="${param.view == 'paymentuser'}">
            <%@ include file="paymentuser.jsp" %>
        </c:when>

        <c:when test="${param.view == 'users'}">
            <%@ include file="adminusers.jsp" %>
        </c:when>

        <c:when test="${param.view == 'products'}">
            <%@ include file="adminproduct.jsp" %>
        </c:when>

        <c:when test="${param.view == 'viewproducts'}">
            <%@ include file="adminviewproduct.jsp" %>
        </c:when>

        <c:when test="${param.view == 'kitchen'}">
            <%@ include file="adminUploadKitchen.jsp" %>
        </c:when>

        <c:when test="${param.view == 'settings'}">
            <%@ include file="adminsetting.jsp" %>
        </c:when>
                
        <c:when test="${param.view == 'editmenu'}">
           <%@ include file="admineditmenu.jsp" %>
        </c:when>

        <c:otherwise>
            <h1>Welcome, Admin!</h1>
            <p>Select an option from the sidebar.</p>
        </c:otherwise>
              
    </c:choose>

</div>

</body>
</html>
