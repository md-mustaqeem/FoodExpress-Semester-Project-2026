package com.jtp.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "comments")  
public class Comment {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String commentText;

    private String userName;  

    private LocalDateTime createdAt;

    @ManyToOne
    @JoinColumn(name = "menu_id")
    private AdminMenu menu;
    
    @ManyToOne
    @JoinColumn(name="user_id")
    private User user;

    public User getUser() {
		return this.user;
	}

	public void setUser(User user) {
		this.user = user;
	}

	public Comment() {}

    public Comment(String commentText, String userName, AdminMenu menu) {
        this.commentText = commentText;
        this.userName = userName;   // ⭐ set user name
        this.menu = menu;
        this.createdAt = LocalDateTime.now();
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getCommentText() { return commentText; }
    public void setCommentText(String commentText) { this.commentText = commentText; }

    public String getUserName() { return userName; }        // ⭐ getter
    public void setUserName(String userName) { this.userName = userName; } // ⭐ setter

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public AdminMenu getMenu() { return menu; }
    public void setMenu(AdminMenu menu) { this.menu = menu; }
}
