<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>


<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login");
        return;
    }
%>


<style>
.main-content {
    margin-top: 60px;   /* navbar ke niche safe space */
    }
</style>

<h1 style="color:white; margin-bottom:20px;">
    <i class="bi bi-receipt-cutoff"></i> All Users Orders
</h1>

<div class="table-container">
   
   <h1>Hello</h1> 
   
</div>
