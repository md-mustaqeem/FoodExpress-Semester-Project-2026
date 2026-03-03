<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login");
        return;
    }
%>

<style>
.page-title {
	color: white;
	margin-bottom: 20px;
	font-size: 28px;
	font-weight: bold;
}

.table-box {
	background: #ffffff;
	padding: 20px;
	border-radius: 14px;
	box-shadow: 0 4px 12px rgb(0 0 0/ 15%);
}

.table-dark th {
	background: #1f2a33 !important;
	color: #fff;
}

.table td, .table th {
	vertical-align: middle;
	font-size: 15px;
}

.menu-img {
	width: 70px;
	height: 60px;
	object-fit: cover;
	border-radius: 8px;
	border: 2px solid #eee;
}

 .desc-col {
        font-size: 14px;       
        line-height: 1.3;     
        max-width: 350px;      
        word-wrap: break-word; 
    }

    .date-col {
        text-align: center;
        white-space: nowrap;  
        font-weight: 600;
    }
    
    .th{
         text-align:center;
    }

</style>

<h1 class="page-title">
    <i class="bi bi-box-seam"></i> View All Menu Items
</h1>

<div class="table-box">

    <c:if test="${not empty success}">
        <div class="alert alert-success text-center fw-bold">${success}</div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger text-center fw-bold">${error}</div>
    </c:if>

    <c:if test="${empty menuList}">
        <div class="alert alert-warning text-center fw-bold">No Menu Items Found!</div>
    </c:if>

    <c:if test="${not empty menuList}">
        <div class="table-responsive">
            <table class="table table-bordered table-striped table-hover">

 <thead class="table-dark text-center">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Description</th>
        <th>Qty</th>
        <th>Price</th>
        <th>Image</th>
        <th>Date</th>
        <th>Update</th>
        <th>Delete</th>
        <th>Action</th>
        
    </tr>
</thead>

<tbody>
    <c:forEach var="m" items="${menuList}">
        <tr>
            <td class="text-center fw-bold">${m.id}</td>
            <td>${m.name}</td>
            <td class="desc-col">${m.description}</td>
            <td class="text-center">${m.quantity} gm</td>
            <td class="fw-bold text-success">₹${m.price}</td>

            <td class="text-center">
                <img class="menu-img"
                     src="${pageContext.request.contextPath}/images/menu/${m.imageFileName}">
            </td>

            <td class="text-center fw-bold"">
               ${m.formattedDate}
            </td>

            <!-- ⭐ EDIT BUTTON -->
            <td class="text-center">
                <form action="${pageContext.request.contextPath}/adminMenu/edit" method="get">
                  <input type="hidden" name="view" value="editmenu">
                  <input type="hidden" name="id" value="${m.id}">
                  <button type="submit" class="btn btn-primary btn-sm">Update</button>
               </form>
            </td>

            <!-- ⭐ DELETE BUTTON -->
            <td class="text-center">
                <form action="${pageContext.request.contextPath}/adminMenu/delete/${m.id}"
                      method="post"
                      onsubmit="return confirm('Are you sure you want to delete this item?');">

                    <input type="hidden" name="id" value="${m.id}" />
                    <button type="submit" class="btn btn-danger btn-sm">
                        Delete
                    </button>
                </form>
            </td>
            
            
            
            <!-- ⭐ ACTION COLUMN (Active / Inactive) -->
<td class="text-center">

    <form action="${pageContext.request.contextPath}/adminMenu/updateStatus"
      method="post"
      class="d-flex justify-content-center">

    <input type="hidden" name="id" value="${m.id}" />

    <select name="status"
            class="form-select form-select-sm me-2"
            style="width:120px;">

        <option value="ACTIVE"
            ${m.status.name() == 'ACTIVE' ? 'selected' : ''}>
            ACTIVE
        </option>

        <option value="INACTIVE"
            ${m.status.name() == 'INACTIVE' ? 'selected' : ''}>
            INACTIVE
        </option>

    </select>

    <button type="submit" class="btn btn-success btn-sm">
        Update
    </button>

</form>

</td>
            

        </tr>
    </c:forEach>
</tbody>



            </table>
        </div>
    </c:if>

</div>
