<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us</title>

<!-- CSS -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/navbar.css" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/order.css" />
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />

<style>
    body {
        background: #2c3843;
        color: white;
        margin: 0;
        font-family: Arial, sans-serif;
        padding-top: 50px; 
    }
    .contact-container {
        max-width: 900px;
        margin: 60px auto;
        padding: 30px;
        background-color: #1f2a36;
        border-radius: 15px;
        box-shadow: 0 6px 20px rgba(0,0,0,0.5);
    }
    .contact-card {
        background-color: #2c3843;
        border: 1px solid #444;
        border-radius: 10px;
        padding: 20px;
        margin-bottom: 20px;
    }
    .contact-card h4 {
        color: #16d39a;
    }
    a {
        color: #16d39a;
        text-decoration: none;
    }
    a:hover {
        text-decoration: underline;
    }
    .about-company {
        margin-bottom: 30px;
        padding: 20px;
        background-color: #24303c;
        border-radius: 10px;
        line-height: 1.6;
    }
</style>
</head>

<body>
    <%@ include file="navbar.jsp"%>

    <div class="contact-container">
        <h1 class="mb-4 text-center">Contact Us</h1>

        <!-- About Company Section -->
        <div class="about-company">
            <h4>About ABC Pvt. Ltd.</h4>
            <p>
                ABC Pvt. Ltd. is a leading company in [industry/sector] dedicated to providing
                high-quality products and services to our customers. Established in [Year], our
                mission is to deliver innovative solutions while maintaining excellence and
                integrity in all aspects of our business. Our team of professionals is committed
                to customer satisfaction and continuous growth.
            </p>
        </div>

        <!-- Contact Cards -->
        <div class="contact-card">
            <h4>Head Office</h4>
            <p>ABC Pvt. Ltd., 123 Example St., New Delhi — 110001</p>
        </div>

        <div class="contact-card">
            <h4>Customer Support</h4>
            <p>Phone: <a href="tel:+911234567890">+91 12345 67890</a> (Mon–Sat 9:30–18:30)</p>
            <p>Email: <a href="mailto:support@abc.com">support@abc.com</a></p>
        </div>

        <div class="contact-card">
            <h4>Sales</h4>
            <p>Email: <a href="mailto:sales@abc.com">sales@abc.com</a></p>
            <p>Phone: <a href="tel:+919876543210">+91 98765 43210</a></p>
        </div>

        <div class="contact-card">
            <h4>Media / PR</h4>
            <p>Email: <a href="mailto:pr@abc.com">pr@abc.com</a></p>
        </div>
    </div>
    
    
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
