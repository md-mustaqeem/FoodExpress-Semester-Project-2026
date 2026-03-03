<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/navbar.css">

<nav class="navbar navbar-expand-lg navbar-dark hexa-navbar fixed-top">
    <div class="container-fluid">

        <a class="navbar-brand fw-bold text-white" href="${pageContext.request.contextPath}/home">
            <i class="bi bi-house-door-fill"></i> FoodExpress
        </a>

        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse" data-bs-target="#navbarContent">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarContent">

            <ul class="navbar-nav mb-2 mb-lg-0 ms-2">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/home">Home</a></li>

				<li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/adminMenu/menu"> Food Menu </a></li>
   
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/kitchen">Our Kitchen</a></li>
  <%--               <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/order">Order</a></li> --%>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/contact">Contact-Us</a></li>
            </ul>

            <div class="ms-auto d-flex align-items-center">
                <c:choose>
                    <c:when test="${sessionScope.user != null}">
                        <div class="dropdown">
                            <a class="text-white dropdown-toggle d-flex align-items-center gap-1"
                               data-bs-toggle="dropdown" style="cursor:pointer;">
                                <i class="bi bi-person-circle" style="font-size:1.2rem;"></i>
                                Welcome, ${sessionScope.user.name}
                            </a>

                            <ul class="dropdown-menu dropdown-menu-end">
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/myOrders">My Orders</a></li>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item logout-item" href="${pageContext.request.contextPath}/logout">Logout</a></li>
                            </ul>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/login" class="btn btn-primary me-2">Login</a>
                        <a href="${pageContext.request.contextPath}/register" class="btn btn-success">Register</a>
                    </c:otherwise>
                </c:choose>
            </div>

        </div>
    </div>
</nav>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<!-- ACTIVE TAB JS (Guaranteed Working) -->
<script>
    document.addEventListener("DOMContentLoaded", () => {
        const links = document.querySelectorAll(".nav-link");
        const currentURL = window.location.pathname;

        links.forEach(link => {
            const linkURL = link.getAttribute("href");

            // Match without context path
            if (currentURL.endsWith(linkURL.split('/').pop())) {
                link.classList.add("active-tab");
            }

            // Click highlight
            link.addEventListener("click", function () {
                links.forEach(l => l.classList.remove("active-tab"));
                this.classList.add("active-tab");
            });
        });
    });
</script>
