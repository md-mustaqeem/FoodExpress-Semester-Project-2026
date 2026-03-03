<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>FoodExpress - Home</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/navbar.css" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/home.css" />
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />

</head>

<body style="background: #2c3843; color: white; padding-top: 90px;">

    <%@ include file="navbar.jsp"%>

    <!-- ⭐ FIXED Promo Banner -->
    <div class="promo-banner text-center py-3 mb-4" style="padding-top: 150px;">
        🔥 Today’s Special: Get 10% off on this recipe! 🔥
    </div>

    <!-- ⭐ MAIN ROW -->
    <div class="main-row">

        <div class="left-content">

            <!-- HEADER IMAGE + TEXT -->
            <div class="recipe-header">

                <img id="recipeImage" src="${pageContext.request.contextPath}/images/v1.jpg" alt="Monday Dish" />

                <div class="header-info">

                    <h1 class="title">One bite, and you’re hooked! 😍</h1>

                    <!-- Badges -->
                    <div class="badges-row">
                        <span class="badge">
                            <a class="nav-link text-white" href="menu">Main dish</a>
                        </span>
                        <span class="badge badge-gray">350kcal</span>
                        <span class="badge badge-gray">45min</span>
                        <span class="badge badge-orange">Medium</span>
                        <span class="author">@alicewood</span>
                        <button class="follow-btn">Follow</button>
                    </div>

                    <!-- Try Button -->
                    <button class="cta-btn">Try This Recipe 🍴</button>

                    <!-- Rating -->
                    <div class="rating">⭐⭐⭐⭐☆ (4.2 / 5 based on 120 reviews)</div>

                    <!-- Description -->
                    <div class="desc-row">
                        <div class="desc-text">
                            <span class="desc-label">Description:</span>
                            <span class="desc-content">
                                Enjoy our authentic Indian recipes, crafted with fresh spices, 
                                traditional flavors, and love…
                            </span>
                            <span class="read-more">Read more</span>
                        </div>

                        <div class="tags">
                            <span>#ComfortFood</span>
                            <span>#HealthyEats</span>
                            <span>#QuickRecipes</span>
                            <span>#ShrimpLover</span>
                            <span>#WholeGrainDelights</span>
                        </div>
                    </div>

                    <!-- Nutrition -->
                    <div class="nutrition-row">
                        <span class="nutrient"><span class="nut-val">45g</span> Carbs</span>
                        <span class="nutrient"><span class="nut-val">8g</span> Protein</span>
                        <span class="nutrient"><span class="nut-val">10g</span> Fat</span>
                        <span class="nutrient"><span class="nut-val">7g</span> Fiber</span>
                    </div>

                </div>
            </div>

            <!-- Steps Section -->
            <div class="step-section">
                <span class="prep-title">Step-by-step preparation instruction:</span>

                <div class="prep-steps">

                    <div class="step">
                        <img src="${pageContext.request.contextPath}/images/img7.jpeg" alt="Monday Dish" />
                        <span class="step-desc">
                            Step 1 of 5<br>Cook rice as per instructions under boiling water.
                        </span>
                    </div>

                    <div class="step">
                        <img src="${pageContext.request.contextPath}/images/img7.jpeg" alt="Monday Dish" />
                        <span class="step-desc">
                            Step 2 of 5<br>Prepare shrimp & veggies while rice cooks.
                        </span>
                    </div>

                    <div class="step">
                        <img src="${pageContext.request.contextPath}/images/img7.jpeg" alt="Monday Dish" />
                        <span class="step-desc">
                            Step 3 of 5<br>Sauté shrimp with spices.
                        </span>
                    </div>

                    <div class="step">
                        <img src="${pageContext.request.contextPath}/images/img7.jpeg" alt="Monday Dish" />
                        <span class="step-desc">
                            Step 4 of 5<br>Stir-fry vegetables for flavor.
                        </span>
                    </div>

                </div>
            </div>

        </div>
    </div>

    <!-- FOOTER -->
    <footer class="bg-dark text-white text-center py-4 mt-5">
        <p>© 2025 FoodExpress. All rights reserved.</p>
        <div class="socials mt-2">
            <a href="#" class="text-white mx-2">Facebook</a>
            <a href="#" class="text-white mx-2">Instagram</a>
            <a href="#" class="text-white mx-2">Twitter</a>
        </div>
    </footer>

    
    <!-- Image Auto Slider -->
    <script>
    document.addEventListener("DOMContentLoaded", function () {

        const images = [
            "${pageContext.request.contextPath}/images/v1.jpg",
            "${pageContext.request.contextPath}/images/k2.jpg",
            "${pageContext.request.contextPath}/images/k3.png",
            "${pageContext.request.contextPath}/images/img5.jpg"
        ];

        let index = 0;
        const img = document.getElementById("recipeImage");

        function changeImage() {
            img.classList.add("fade-out");

            setTimeout(() => {
                index = (index + 1) % images.length;
                img.src = images[index];
                img.classList.remove("fade-out");
            }, 800);
        }

        setInterval(changeImage, 7000);
    });
    </script>

</body>
</html>
