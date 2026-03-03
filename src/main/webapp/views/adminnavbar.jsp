<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>


<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login");
        return;
    }
%>


<nav class=" fixed-top navbar navbar-expand-lg hexa-navbar">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold text-white" href="admin-dashbord">
            <i class="bi bi-house-door-fill"></i> Admin Dashboard
        </a>

        <div class="collapse navbar-collapse" id="navbarContent">
            <ul class="navbar-nav ms-auto">
                <c:if test="${not empty sessionScope.admin}">
                    <li class="nav-item">
                        <a class="nav-link text-white" href="#">
                            <i class="bi bi-person-circle"></i> Admin
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="admin-logout">
                            <i class="bi bi-box-arrow-right"></i> Logout
                        </a>
                    </li>
                </c:if>
            </ul>
        </div>
    </div>
</nav>
