<%@ page language="java" contentType="text/html;charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Orders</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/navbar.css" />
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet" />

<style>
body {
	background: #2c3843;
	color: #fff;
	margin: 0;
	padding-top: 60px;
}

h1 {
	color: #fff;
	margin: 30px 0 20px;
	font-weight: 600;
}

.order-card {
	background: #fff;
	border-radius: 20px;
	box-shadow: 0 4px 24px rgba(0, 0, 0, 0.15);
	padding: 25px 30px;
	margin-bottom: 35px;
	color: #000;
}

.section-title {
	font-weight: 700;
	color: #006d77;
	margin-bottom: 14px;
}

.order-info p {
	margin: 5px 0;
	font-size: 1rem;
}

/* ===== DELIVERY TIMELINE ===== */
.order-progress {
	display: flex;
	justify-content: space-between;
	align-items: center;
	position: relative;
	margin: 15px 0;
}

.order-progress::before {
	content: "";
	position: absolute;
	top: 15px;
	left: 0;
	width: 100%;
	height: 4px;
	background: #ddd;
	z-index: 1;
}

.progress-step {
	position: relative;
	text-align: center;
	width: 25%;
	z-index: 2;
}

.progress-step .circle {
	width: 30px;
	height: 30px;
	border-radius: 50%;
	background: #ccc;
	margin: 0 auto;
	line-height: 30px;
	color: white;
	font-weight: bold;
}

.progress-step.active .circle {
	background: #28a745;
}

.progress-step.cancelled .circle {
	background: #dc3545;
}

.progress-step p {
	margin-top: 8px;
	font-size: 14px;
}

@media (max-width:768px){
	.order-progress {
		flex-direction: column;
	}
	.order-progress::before {
		display:none;
	}
}
</style>
</head>

<body>

<%@ include file="navbar.jsp"%>

<div class="container">
<h1 class="text-center">Recent Orders On The Top</h1>

<c:forEach var="order" items="${orders}">
<div class="order-card">

	<!-- TOP 3 COLUMNS -->
	<div class="row">

		<div class="col-md-4 order-info">
			<h5 class="section-title">Address Details</h5>
			<p><strong>State:</strong> ${order.state}</p>
			<p><strong>City:</strong> ${order.city}</p>
			<p><strong>Pin Code:</strong> ${order.pin}</p>
			<p><strong>Landmark:</strong> ${order.landmark}</p>
			<p><strong>Area:</strong> ${order.addressArea}</p>
			<p><strong>House No:</strong> ${order.houseNo}</p>
		</div>

		<div class="col-md-4 order-info">
			<h5 class="section-title">Order Details</h5>
			<p><strong>Menu Name:</strong> ${order.menuName}</p>
			<p><strong>Menu Price:</strong> ₹${order.menuPrice}</p>
			<p><strong>Order Type:</strong> ${order.orderType}</p>
			<p><strong>Pack:</strong> ${order.pack}</p>
			<p><strong>Order Date:</strong>
				${order.orderDate != null ? order.orderDate.toLocalDate() : 'N/A'}
			</p>
			
			<p><strong>Subtotal:</strong> ₹${order.subtotal}</p>
						<p>
							<strong>GST (5%):</strong> ₹
							<fmt:formatNumber value="${order.gstAmount}"
								minFractionDigits="2" maxFractionDigits="2" />
						</p>




				<c:if test="${order.discountAmount > 0}">
							<p style="color: green;">
								<strong>Discount:</strong> -₹
								<fmt:formatNumber value="${order.discountAmount}"
									minFractionDigits="2" maxFractionDigits="2" />
							</p>

						</c:if>

			<hr>
			<p style="font-size:18px;">
				<strong>Grand Total:</strong> ₹${order.finalAmount}
			</p>
		</div>

		<div class="col-md-4">
			<c:choose>
				<c:when test="${not empty order.menuImageFileName}">
					<img src="/images/menu/${order.menuImageFileName}"
						style="width:350px; height:300px; object-fit:cover; border-radius:12px;">
				</c:when>
				<c:otherwise>
					<p>No Image</p>
				</c:otherwise>
			</c:choose>
		</div>

	</div>

	<!-- 🔥 FULL WIDTH MEAL DELIVERIES -->
	<div class="mt-4">

		<h5 class="section-title">Meal Deliveries</h5>

		<c:if test="${empty order.deliveries}">
			<p style="color:gray;">No delivery records yet.</p>
		</c:if>

		<div style="max-height:250px; overflow-y:auto;">

			<c:forEach var="delivery" items="${order.deliveries}">

				<div style="background:#f8f9fa; padding:15px; border-radius:15px; margin-bottom:15px;">

								<strong> ${delivery.deliveryDate.dayOfMonth < 10 ? '0' : ''}${delivery.deliveryDate.dayOfMonth}-
									${delivery.deliveryDate.monthValue < 10 ? '0' : ''}${delivery.deliveryDate.monthValue}-
									${delivery.deliveryDate.year} </strong> - ${delivery.mealType}

								<c:set var="level" value="${delivery.status.ordinal()}" />
								<c:set var="dstatus" value="${delivery.status}" />

								<div class="order-progress">

									<!-- CONFIRMED -->
									<div
										class="progress-step ${level >= 0 && dstatus != 'CANCELLED' ? 'active' : ''}">
										<div class="circle">✓</div>
										<p>Confirmed</p>
									</div>

									<!-- SHIFTED -->
									<div
										class="progress-step ${level >= 1 && dstatus != 'CANCELLED' ? 'active' : ''}">
										<div class="circle">✓</div>
										<p>Shifted</p>
									</div>

									<!-- DELIVERED -->
									<div
										class="progress-step ${level >= 2 && dstatus != 'CANCELLED' ? 'active' : ''}">
										<div class="circle">✓</div>
										<p>Delivered</p>
									</div>

									<!-- CANCELLED -->
									<div
										class="progress-step ${dstatus == 'CANCELLED' ? 'cancelled active' : ''}">
										<div class="circle">
											<c:choose>
												<c:when test="${dstatus == 'CANCELLED'}">✖</c:when>
												<c:otherwise>•</c:otherwise>
											</c:choose>
										</div>
										<p>Cancelled</p>
									</div>

								</div>

							</div>

			</c:forEach>

		</div>

	</div>

</div>
</c:forEach>

<c:if test="${empty orders}">
	<div class="order-card text-center">
		<h5>You have no orders yet.</h5>
	</div>
</c:if>

</div>

</body>
</html>