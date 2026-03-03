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
/* Container Styling */
.table-container {
    margin-top: 30px;
    background: #1b1b1b;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 0 15px #00000050;
}

/* Title */
.payment-title {
    color: #fff;
    font-size: 28px;
    font-weight: bold;
    margin-bottom: 20px;
}

/* Responsive Scroll */
.table-responsive {
    width: 100%;
    overflow-x: auto;
}

/* Table Styling */
.table-custom {
    width: 100%;
    min-width: 900px; /* Mobile scroll */
    border-collapse: collapse;
}

.table-custom th {
    background: #242424;
    color: #00eaff;
    padding: 14px;
    font-size: 16px;
    border-bottom: 2px solid #333;
    text-align:center;
}

.table-custom td {
    padding: 12px;
    color: #eaeaea;
    border-bottom: 1px solid #333;
    text-align: center;
}

/* Hover Effect */
.table-custom tbody tr:hover {
    background: blue;
    transition: 0.2s ease-in-out;
}

/* Rounded corners */
.table-custom thead tr th:first-child { border-top-left-radius: 8px; }
.table-custom thead tr th:last-child { border-top-right-radius: 8px; }

/* Status Badges */
.badge-success {
    padding: 6px 12px;
    background: #17c964;
    color: #000;
    border-radius: 6px;
    font-weight: bold;
}

.badge-pending {
    padding: 6px 12px;
    background: #f1c40f;
    color: #000;
    border-radius: 6px;
    font-weight: bold;
}

.badge-failed {
    padding: 6px 12px;
    background: #e74c3c;
    color: #fff;
    border-radius: 6px;
    font-weight: bold;
}
</style>

<h1 class="text-center" style="color:white; margin-bottom:10px;">
    <i class="bi bi-cash-stack"></i> All Users Payments
</h1>

<div class="table-container">
    <div class="table-responsive">
        <table class="table-custom">
            <thead>
                <tr>
                    <th>Payment ID</th>
                    <th>Type</th>
                    <th>Method</th>
                    <th>Payment Status</th>                
                    <th>User ID</th>   <!-- NEW -->
                    <th>User</th>
                    <th>Order ID</th>
                    <th>Menu ID</th> 
                    <th>Amount</th> 
                    <th>Subtotal</th>
					<th>Discount</th>
					<th>GST (5%)</th>
					<th>Final Amount</th>
				</tr>
            </thead>

            <tbody>
                <c:forEach var="p" items="${payments}">
                    <tr>
                        <td>${p.id}</td>
                        <td>${p.paymentType}</td>
                        <td>${p.paymentMethod}</td>

                        <!-- Status with colored badges -->
                        <td>
                            <c:choose>
                                <c:when test="${fn:toLowerCase(p.paymentStatus) == 'success'}">
                                    <span class="badge-success">SUCCESS</span>
                                </c:when>
                                <c:when test="${fn:toLowerCase(p.paymentStatus) == 'pending'}">
                                    <span class="badge-pending">PENDING</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge-failed">FAILED</span>
                                </c:otherwise>
                            </c:choose>
                        </td>

                        
                        <td>${p.user.id}</td>     <!-- NEW -->
                        <td>${p.user.name}</td>
                        <td>#${p.order.id}</td>
                        <td>${p.order.menu.id}</td>

                        <td>₹ ${p.amount}</td>
						<td>₹ ${p.order.subtotal}</td>
						<%-- <td>₹ ${p.order.discountAmount}</td>
						<td>₹ ${p.order.gstAmount}</td> --%>


						<td>₹ <fmt:formatNumber value="${p.order.discountAmount}"
								type="number" minFractionDigits="2" maxFractionDigits="2" />
						</td>

						<td>₹ <fmt:formatNumber value="${p.order.gstAmount}"
								type="number" minFractionDigits="2" maxFractionDigits="2" />
						</td>

						<td>₹ ${p.order.finalAmount}</td>
					</tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>
