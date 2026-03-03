<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Payment Page</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background: #2c3843;
    font-family: 'Segoe UI', sans-serif;
    padding: 15px;
    color: white;
}

.payment-container {
    background: #ffffff;
    color: #000;
    max-width: 500px;
    margin: auto;
    padding: 22px 20px;
    border-radius: 14px;
    box-shadow: 0px 4px 16px rgba(0,0,0,0.4);
}

h2 { font-size: 1.6rem; font-weight: 700; color: #1f4aa5; }

.order-summary {
    background: #eef2ff;
    border-left: 4px solid #1f4aa5;
    padding: 12px;
    border-radius: 10px;
}

.order-summary p { margin-bottom: 6px; font-size: 0.96rem; }

.form-check-input:checked {
    background-color: #1f4aa5;
    border-color: #1f4aa5;
}

.btn-success {
    width: 100%;
    padding: 10px;
    font-size: 1.05rem;
    border-radius: 10px;
}

.hidden { display: none; }
</style>
</head>

<body>

<div class="payment-container">
    <h2 class="text-center mb-3">Complete Payment</h2>

    <!-- Order Summary -->
    <div class="order-summary mb-3">
        <h5 class="fw-semibold mb-2">Order Summary</h5>
        <p><strong>Order Type:</strong> ${order.orderType}</p>
        <p><strong>Pack:</strong> ${order.pack}</p>
        <p><strong>Final Amount:</strong> ₹${order.finalAmount}</p>
    </div>

    <form action="${pageContext.request.contextPath}/processPayment" method="post" id="paymentForm">

        <h5 class="fw-bold mb-2">Choose Payment Option:</h5>

        <!-- Payment Type -->
        <div class="mb-2">
            <div class="form-check">
                <input class="form-check-input" type="radio" name="paymentType" id="onlinePayment" value="online" required>
                <label class="form-check-label">Online Payment</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio" name="paymentType" id="codPayment" value="cod">
                <label class="form-check-label">Cash on Delivery</label>
            </div>
        </div>

        <!-- Online Options -->
        <div id="onlineOptions" class="hidden mt-3 border rounded p-2">
            <h6 class="fw-bold mb-2">Select Online Payment Method:</h6>

            <div class="form-check">
                <input class="form-check-input" type="radio" name="paymentMethod" value="Debit Card">
                <label class="form-check-label">Debit Card</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio" name="paymentMethod" value="Credit Card">
                <label class="form-check-label">Credit Card</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio" name="paymentMethod" value="UPI">
                <label class="form-check-label">UPI</label>
            </div>
        </div>

        <button type="submit" class="btn btn-success mt-3">Proceed to Pay</button>
    </form>
</div>

<script>
const onlineRadio = document.getElementById("onlinePayment");
const codRadio = document.getElementById("codPayment");
const onlineOptions = document.getElementById("onlineOptions");
const paymentForm = document.getElementById("paymentForm");

onlineRadio.addEventListener("change", () => {
    onlineOptions.classList.remove("hidden");
});

codRadio.addEventListener("change", () => {
    onlineOptions.classList.add("hidden");
});

paymentForm.addEventListener("submit", (e) => {

    if (onlineRadio.checked) {
        const selectedMethod = document.querySelector('input[name="paymentMethod"]:checked');
        if (!selectedMethod) {
            e.preventDefault();
            alert("Please select an online payment method!");
        }
    }
});
</script>

</body>
</html>