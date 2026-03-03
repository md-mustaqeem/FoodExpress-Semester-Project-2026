<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Today's Menu</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    
    <!-- Custom CSS -->
    <link href="${pageContext.request.contextPath}/css/menu-style.css" rel="stylesheet" />
</head>

<body>

<%@ include file="navbar.jsp" %>

<!-- ⭐ LOGIN CHECK VARIABLE -->
<c:set var="loggedIn" value="${not empty sessionScope.user}" />
<c:set var="userName" value="${loggedIn ? sessionScope.user.name : ''}" />

<h2>🍽️ Today's Menu</h2>

<c:if test="${not empty menuList}">
    <div class="menu-grid">
        <c:forEach var="m" items="${menuList}">
            <script>
                try {
                    window.comments_${m.id} = ${empty m.commentsJson ? "[]" : m.commentsJson};
                    console.log("Menu ${m.id} comments loaded:", window.comments_${m.id});
                } catch(e) {
                    console.error("Error loading comments for menu ${m.id}:", e);
                    window.comments_${m.id} = [];
                }
            </script>





<div class="menu-card ${m.status == 'INACTIVE' ? 'inactive' : ''}">

    <!-- Blur Content -->
    <div class="menu-content-blur">

        <!-- IMAGE -->
        <img
            src="${pageContext.request.contextPath}/images/menu/${m.imageFileName}"
            alt="${m.name}" />

        <h4 class="menu-title">${m.name}</h4>

        <p class="menu-desc">${m.description}</p>

        <p class="rating-stars">
            ⭐
            <fmt:formatNumber value="${m.rating}" maxFractionDigits="3" />
            / 5 (${m.ratingCount} ratings)
        </p>

        <p class="menu-qty">
            Quantity : ${m.quantity} gm
        </p>

        <p class="menu-price">
            ₹${m.price}
        </p>

        <!-- ACTIONS -->
        <div class="menu-actions">

            <c:if test="${m.status == 'ACTIVE'}">

                <button class="action-btn ration-btn"
                        onclick="handleRating(${m.id})">
                    Rating
                </button>

                <button class="action-btn comment-btn"
                        onclick="handleComment(${m.id})">
                    Comment
                </button>

                <a href="${pageContext.request.contextPath}/order?menuId=${m.id}"
                   class="action-btn order-btn"
                   style="text-decoration:none;">
                    Order Now
                </a>

            </c:if>

        </div>

    </div>

    <!-- OUT OF STOCK (Outside Blur) -->
    <c:if test="${m.status == 'INACTIVE'}">
        <div class="out-stock-box">
            OUT OF STOCK
        </div>
    </c:if>

</div>






			</c:forEach>
    </div>
</c:if>




<c:if test="${empty menuList}">
    <div style="text-align:center;padding:50px;">
        <h3>📭 No menu items available right now!</h3>
    </div>
</c:if>

<!-- ===================== RATING POPUP ===================== -->
<div id="ratingPopup" class="popup-overlay">
    <div class="popup-box">
        <span class="popup-close" onclick="closeRatingPopup()">×</span>
        <h4>Give Rating</h4>
        <div id="stars">☆☆☆☆☆</div>

        <form id="ratingForm" method="post">
            <input type="hidden" id="ratingMenuId" name="menuId">
            <input type="hidden" id="ratingValue" name="rating">
            <button type="submit" class="btn-glow">Submit</button>
        </form>
    </div>
</div>

<!-- ===================== COMMENT POPUP ===================== -->
<div id="commentPopup" class="popup-overlay">
    <div class="popup-box">
        <span class="popup-close" onclick="closePopup()">×</span>
        <h4>Comments</h4>
        <div id="popupComments" class="popup-old-comments">
            <!-- Comments will be loaded here -->
        </div>

        <form id="commentForm" method="post">
            <input type="hidden" id="popupMenuId" name="menuId" />
            <textarea id="commentText" name="commentText" class="form-control"
                      placeholder="Write your comment..." required></textarea>
            <button type="submit" class="btn-glow">Send</button>
        </form>
    </div>
</div>


<!-- ===================== FOOTER ===================== -->
<footer class="footer-menu">
    <p>© 2025 FoodExpress. All rights reserved.</p>
    <div class="socials">
        <a href="#" class="text-white mx-2">Facebook</a>
        <a href="#" class="text-white mx-2">Instagram</a>
        <a href="#" class="text-white mx-2">Twitter</a>
    </div>
</footer>

<!-- ===================== JAVASCRIPT ===================== -->
<script src="${pageContext.request.contextPath}/javascript/menu-script.js"></script>

<script>
    // Initialize JavaScript with JSP variables
    document.addEventListener("DOMContentLoaded", function() {
        initMenuScript({
            contextPath: "${pageContext.request.contextPath}",
            currentUserName: "${userName}",
            isLoggedIn: ${loggedIn},
            allComments: {}
        });
    });
</script>

</body>
</html>