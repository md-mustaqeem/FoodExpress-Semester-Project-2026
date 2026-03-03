

// Global variables
let allComments = {};
let contextPath = "";
let currentUserName = "";
let isLoggedIn = false;

// INIT FUNCTION
function initMenuScript(params) {
    allComments = params.allComments || {};
    contextPath = params.contextPath || "";
    currentUserName = params.currentUserName || "";
    isLoggedIn = params.isLoggedIn || false;

    console.log("Menu script initialized:", { contextPath, currentUserName, isLoggedIn });
}


// RATING BUTTON CLICK

function handleRating(menuId) {
    if (!isLoggedIn) {
        window.location.href = contextPath + "/login";
        return;
    }
    openRatingPopup(menuId);
}


// COMMENT BUTTON CLICK

function handleComment(menuId) {
    if (!isLoggedIn) {
        window.location.href = contextPath + "/login";
        return;
    }
    openCommentPopup(menuId);
}


// OPEN RATING POPUP

function openRatingPopup(menuId) {
    document.getElementById("ratingMenuId").value = menuId;

    const starsDiv = document.getElementById("stars");
    starsDiv.innerHTML = "";

    let selected = 0;

    for (let i = 1; i <= 5; i++) {
        let star = document.createElement("span");
        star.classList.add("star");
        star.innerHTML = "★";
        star.dataset.val = i;

        star.addEventListener("click", function () {
            selected = this.dataset.val;
            document.getElementById("ratingValue").value = selected;
            updateStars(selected);
        });

        starsDiv.appendChild(star);
    }

    updateStars(0);
    document.getElementById("ratingPopup").style.display = "flex";
}

function updateStars(count) {
    document.querySelectorAll("#stars .star").forEach(star => {
        star.style.color = (star.dataset.val <= count) ? "yellow" : "white";
    });
}

function closeRatingPopup() {
    document.getElementById("ratingPopup").style.display = "none";
}


// OPEN COMMENT POPUP

function openCommentPopup(menuId) {
    document.getElementById("popupMenuId").value = menuId;

    const windowVarName = "comments_" + menuId;
    allComments[menuId] = window[windowVarName] || [];

    const box = document.getElementById("popupComments");
    let commentsList = allComments[menuId];

    if (commentsList.length === 0) {
        box.innerHTML = "<p>No comments yet. Be the first to comment!</p>";
    } else {
        let html = "";
        commentsList.forEach(c => {
            const name = c.userName || "Anonymous";
            const text = c.comment || "";
            html += `<p><span class="comment-user">${name}:</span> <span class="comment-text">${text}</span></p>`;
        });
        box.innerHTML = html;
    }

    document.getElementById("commentPopup").style.display = "flex";
    document.getElementById("commentText").value = "";
}

function closePopup() {
    document.getElementById("commentPopup").style.display = "none";
}


// EVENT LISTENERS

function setupEventListeners() {

    // RATING SUBMIT
    const ratingForm = document.getElementById("ratingForm");
    if (ratingForm) {
        ratingForm.addEventListener("submit", function (e) {
            const ratingValue = document.getElementById("ratingValue").value;
            if (ratingValue == 0) {
                e.preventDefault();
                alert("Please select a rating!");
                return;
            }
            this.action = contextPath + "/adminMenu/add-rating";
        });
    }

   
    // COMMENT SUBMIT — FIXED
    const commentForm = document.getElementById("commentForm");
    if (commentForm) {
        commentForm.addEventListener("submit", function (e) {
            e.preventDefault();

            const menuId = document.getElementById("popupMenuId").value;
            const commentText = document.getElementById("commentText").value.trim();

            if (!commentText) {
                alert("Please write something!");
                return;
            }

            const formData = new FormData(this);

            fetch(contextPath + "/adminMenu/add-comment", {
                method: "POST",
                body: formData
            })
                .then(res => res.text())
                .then(data => {

                    if (data.trim() === "SUCCESS") {

                        const newComment = {
                            userName: currentUserName || "You",
                            comment: commentText
                        };

                        // Store only once
                        if (!allComments[menuId]) allComments[menuId] = [];
                        allComments[menuId].unshift(newComment);

                        const box = document.getElementById("popupComments");

                        // FIX: remove "No comments yet..." message
                        if (box.innerHTML.includes("No comments yet")) {
                            box.innerHTML = "";
                        }

                        // Add new comment at top
                        box.innerHTML =
                            `<p><span class="comment-user">${newComment.userName}:</span> 
                            <span class="comment-text">${newComment.comment}</span></p>`
                            + box.innerHTML;

                        document.getElementById("commentText").value = "";
                    } else {
                        alert("Error adding comment.");
                    }
                })
                .catch(err => {
                    console.error("Comment error:", err);
                    alert("Network error.");
                });
        });
    }

    // Close popups when clicking background
    document.getElementById("ratingPopup")?.addEventListener("click", e => {
        if (e.target === e.currentTarget) closeRatingPopup();
    });

    document.getElementById("commentPopup")?.addEventListener("click", e => {
        if (e.target === e.currentTarget) closePopup();
    });
}


// DOM READY

document.addEventListener("DOMContentLoaded", function () {
    setupEventListeners();
});

// Make functions global
window.handleRating = handleRating;
window.handleComment = handleComment;
window.openCommentPopup = openCommentPopup;
window.openRatingPopup = openRatingPopup;
window.closeRatingPopup = closeRatingPopup;
window.closePopup = closePopup;
window.initMenuScript = initMenuScript;
