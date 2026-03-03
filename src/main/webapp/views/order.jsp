<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Order Now</title>  

    <!-- CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/navbar.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/order.css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background: #2c3843;
            color: white;
            margin: 0;
            padding-top: 50px;
        }
    </style>
</head>

<body>

    <%@ include file="navbar.jsp" %>

    <div class="container d-flex justify-content-center align-items-center min-vh-100">
        <div class="order-container w-100" style="background: #e6f0ff !important; border-radius: 16px; padding: 30px;">

            <!-- Success message -->
            <c:if test="${not empty success}">
                <div style="color: green; font-weight: bold; font-size: 22px; text-align: center; margin: 15px 0;">
                    ${success}
                </div>
            </c:if>

            <!-- Error message -->
            <c:if test="${not empty error}">
                <div style="color: red; font-weight: bold; font-size: 22px; text-align: center; margin: 15px 0;">
                    ${error}
                </div>
            </c:if>

            <h2 class="mb-4 text-center fw-bold" style="color:#2057b4;">Order Now</h2>

            <form action="${pageContext.request.contextPath}/submitOrder" method="post">

                <!-- ⭐ Selected Menu Details -->
                <input type="hidden" name="menuId" value="${menu.id}" />

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="form-label">Food Item</label>
                        <input type="text" class="form-control fw-bold" value="${menu.name}" readonly />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Base Price (₹)</label>
                        <input type="text" id="basePrice" class="form-control fw-bold" value="${menu.price}" readonly />
                    </div>
                </div>

                <!-- Row 1 -->
                <div class="row mb-3">
                    <div class="col-md-6 mb-3 mb-md-0">
                        <label class="form-label">State</label>
                        <select class="form-select" name="state" required>
                            <option value="Telangana">Telangana</option>
                            <option value="New Delhi">New Delhi</option>
                            <option value="Bangalore">Bangalore</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">City / Area</label>
                        <select class="form-select" name="city" required>
                            <option value="Hyderabad">Hyderabad</option>
                            <option value="Banjara Hills">Banjara Hills</option>
                            <option value="Jubilee Hills">Jubilee Hills</option>
                            <option value="HITEC City">HITEC City</option>
                            <option value="Madhapur">Madhapur</option>
                            <option value="Manikonda">Manikonda</option>
                            <option value="Gachibowli">Gachibowli</option>
                        </select>
                    </div>
                </div>

                <!-- Row 2 -->
                <div class="row mb-3">
                    <div class="col-md-6 mb-3 mb-md-0">
                        <label class="form-label">Pin Code</label>
                        <select class="form-select" name="pin" required>
                            <option value="500001">500001</option>
                            <option value="500002">500002</option>
                            <option value="500003">500003</option>
                            <option value="500004">500004</option>
                            <option value="500032">500032</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Order Type</label>
                        <select class="form-select" name="orderType" required>
                            <option value="Lunch">Lunch</option>
                            <option value="Dinner">Dinner</option>
                            <option value="Both">Lunch & Dinner</option>
                        </select>
                    </div>
                </div>

                <!-- Row 3 -->
                <div class="row mb-3">
                    <div class="col-md-6 mb-3 mb-md-0">
                        <label class="form-label">No of Pack</label>
                        <select class="form-select" name="pack" required>
                            <option value="One Day">One Day</option>
                            <option value="Three Days">Three Days</option>
                            <option value="Seven Days">Seven Days</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Landmark</label>
                        <input type="text" class="form-control" name="landmark" placeholder="Enter Landmark" />
                    </div>
                </div>

                <!-- Row 4 -->
                <div class="row mb-3">
                    <div class="col-md-6 mb-3 mb-md-0">
                        <label class="form-label">Enter Address</label>
                        <input type="text" class="form-control" name="addressArea" placeholder="Address/Area" required />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">House No</label>
                        <input type="text" class="form-control" name="houseNo" placeholder="Enter" required />
                    </div>
                </div>

                <!-- Total Price -->
                <div class="row mb-4">
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Total Price (₹)</label>
                        <input type="text" id="totalPrice" name="totalPrice" 
                               class="form-control fw-bold" 
                               style="color: green; font-size: 1.1rem;" readonly />
                    </div>
                </div>

                <div class="mt-4 d-flex justify-content-center">
                    <button type="submit" class="btn btn-primary px-4 py-2">Submit Order</button>
                </div>

            </form>
        </div>
    </div>

    <!-- Price Calculation Script -->
    <script>
        const basePrice = parseInt(document.getElementById("basePrice").value);
        const packSelect = document.querySelector('select[name="pack"]');
        const orderTypeSelect = document.querySelector('select[name="orderType"]');
        const totalPriceInput = document.getElementById('totalPrice');

        function calculateTotal() {
            let packValue = packSelect.value;
            let orderType = orderTypeSelect.value;

            let packMultiplier = 1;
            if (packValue === "Three Days") packMultiplier = 3;
            else if (packValue === "Seven Days") packMultiplier = 7;

            let orderMultiplier = (orderType === "Both") ? 2 : 1;

            totalPriceInput.value = basePrice * packMultiplier * orderMultiplier;
        }

        document.addEventListener('DOMContentLoaded', calculateTotal);
        packSelect.addEventListener('change', calculateTotal);
        orderTypeSelect.addEventListener('change', calculateTotal);
    </script>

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
