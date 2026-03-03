<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>


<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login");
        return;
    }
%>


<style>
.order-title {
	color: white;
	margin-bottom: 20px;
	font-size: 26px;
	font-weight: 700;
	display: flex;
	align-items: center;
	gap: 10px;
	justify-content: center;
}

/* Card box */
.table-container {
	background: #ffffff;
	padding: 20px;
	border-radius: 14px;
	box-shadow: 0 4px 12px rgb(0 0 0/ 15%);
}

/* Column width fix */
table.table th, table.table td {
	vertical-align: middle;
	padding: 8px 12px;
	font-size: 14px;
}

/* Status styles */
.badge-status {
	padding: 5px 10px;
	border-radius: 8px;
	font-size: 12px;
	font-weight: 600;
}

.badge-delivered {
	background: #1cb14a;
	color: white;
}

.badge-pending {
	background: #ffc107;
	color: #222;
}

.badge-processing {
	background: #0dcaf0;
	color: #fff;
}

.table-container table.table tbody tr:hover {
	background-color: #0d6efd !important;
	color: white;
	transition: 0.2s ease-in-out;
}
</style>

<h1 class="order-title">
	<i class="bi bi-receipt-cutoff"></i> All Users Orders
</h1>

<div class="table-container">

	<c:if test="${empty orders}">
		<div class="alert alert-warning text-center">No orders found!</div>
	</c:if>

	<c:if test="${not empty orders}">
		<div class="table-responsive">
			<table class="table table-bordered table-striped">

				<thead class="table-dark text-center">
					<tr>
						<th style="width: 20px;" class="text-center">Order ID</th>
						<th style="width: 180px;" class="text-center">User</th>
						<th style="width: 280px;"  class="text-center">Address</th>
						<th  class="text-center">Order Details</th>
						<th style="width: 380px;"  class="text-center">Action</th>
					</tr>
				</thead>

				<tbody>
					<c:forEach var="order" items="${orders}">

						<tr>

							<!-- ORDER ID -->
							<td class="text-center fw-semibold">${order.id}</td>

							<!-- USER -->
							<td><b>ID:</b> ${order.user.id}<br> 
							<b>Name:</b>
							${order.user.name} <br>
							<b>Mobile:</b>
							${order.user.phone}
							
							<b>Email:</b>
							${order.user.email}
							
							</td>

							<!-- ADDRESS -->
							<td><b>${order.state}</b><br> ${order.city},
								${order.pin}<br> ${order.houseNo}, ${order.addressArea},
								${order.landmark}</td>

							<!-- MENU -->
							<td><b>Name:</b> ${order.menuName}<br> 
							<b>Price:</b>₹${order.menuPrice}<br> 
							<b>Order Type:</b> ${order.orderType}<br>
                            <b>Pack:</b> ${order.pack}<br>
								
								<c:if
									test="${not empty order.menu.imageFileName}">
									<img
										src="${pageContext.request.contextPath}/images/menu/${order.menu.imageFileName}"
										style="width: 270px; height: 230px; border-radius: 10px; margin-top: 8px; object-fit: cover;">
								</c:if></td>

							<!-- ACTION COLUMN -->
							<td class="text-center"><b style="font-size: 16px;">Meal
									Deliveries:</b>

								<div
									style="max-height: 250px; overflow-y: auto; margin-top: 8px;">

									<c:forEach var="delivery" items="${order.deliveries}">

										<div
											style="background: #f8f9fa; padding: 2px; border-radius: 8px; margin-bottom: 6px; display: flex; justify-content: space-between; align-items: center;">
											<!-- LEFT -->
											<div style="font-size: 16px;">
												<%-- <strong> 
												${delivery.deliveryDate.dayOfMonth < 10 ? '0' : ''}${delivery.deliveryDate.dayOfMonth}-
													${delivery.deliveryDate.monthValue < 10 ? '0' : ''}${delivery.deliveryDate.monthValue}-
													${delivery.deliveryDate.year} 
													</strong> - ${delivery.mealType} -
												${delivery.mealType} --%>


												<strong> ${delivery.deliveryDate.dayOfMonth < 10 ? '0' : ''}${delivery.deliveryDate.dayOfMonth}-
													${delivery.deliveryDate.monthValue < 10 ? '0' : ''}${delivery.deliveryDate.monthValue}-
													${delivery.deliveryDate.year} </strong>

												<c:choose>
													<c:when test="${order.orderType == 'Both'}">
                                                           - ${delivery.mealType}
                                                    </c:when>
													<c:otherwise>
                                                          - ${order.orderType}
                                                            </c:otherwise>
												</c:choose>


											</div>

											<!-- RIGHT -->
											<div>
												<form
													action="${pageContext.request.contextPath}/admin/updateDeliveryStatus"
													method="post"
													style="display: flex; gap: 2px; align-items: center;">

													<input type="hidden" name="deliveryId"
														value="${delivery.id}" /> <select name="status"
														class="form-select form-select-sm" style="width: 130px;">
														<option value="CONFIRMED"
															${delivery.status == 'CONFIRMED' ? 'selected' : ''}>CONFIRMED</option>
														<option value="SHIFTED"
															${delivery.status == 'SHIFTED' ? 'selected' : ''}>SHIFTED</option>
														<option value="DELIVERED"
															${delivery.status == 'DELIVERED' ? 'selected' : ''}>DELIVERED</option>
														<option value="CANCELLED"
															${delivery.status == 'CANCELLED' ? 'selected' : ''}>CANCELLED</option>
													</select>

													<button type="submit" class="btn btn-sm btn-success">✓</button>
												</form>
											</div>

										</div>

									</c:forEach>

								</div></td>

						</tr>

					</c:forEach>
				</tbody>

			</table>
		</div>
	</c:if>

</div>
