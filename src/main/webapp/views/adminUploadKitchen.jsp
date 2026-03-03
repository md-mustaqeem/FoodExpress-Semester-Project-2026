<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>


<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login");
        return;
    }
%>


<style>
   .main-content {
    margin-top: 60px;   /* navbar ke niche safe space */
    }
</style>


<h2 class="text-center mb-4 text-white">Upload Kitchen Image</h2>

<!-- Success/Error messages -->
<c:if test="${not empty success}">
    <div class="alert alert-success text-center">${success}</div>
</c:if>

<c:if test="${not empty error}">
    <div class="alert alert-danger text-center">${error}</div>
</c:if>

<!-- Upload form -->
<form action="${pageContext.request.contextPath}/admin/uploadKitchenImage"
      method="post" enctype="multipart/form-data" class="text-center">

    <input type="file" name="image" class="form-control mb-3 w-50 mx-auto" required>
    <button type="submit" class="btn btn-success">Upload</button>
</form>

<hr style="border-color:#fff;">

<h4 class="text-center mb-4 text-white">Uploaded Images</h4>

<div class="row">
    <c:forEach var="img" items="${kitchenImages}">
        <div class="col-md-4 col-sm-6 mb-4">
            <div class="card" style="border-radius:14px; overflow:hidden;">
                <img src="${pageContext.request.contextPath}/images/kitchen/${img}"
                     style="width:100%; height:220px; object-fit:cover;">

                <form action="${pageContext.request.contextPath}/admin/deleteKitchenImage" method="post">
                    <input type="hidden" name="imageName" value="${img}">
                    <button type="submit" class="btn btn-danger btn-sm"
                            style="position:absolute; top:10px; right:10px;">
                        <i class="bi bi-trash"></i>
                    </button>
                </form>
            </div>
        </div>
    </c:forEach>
</div>
