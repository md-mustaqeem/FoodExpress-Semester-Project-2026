package com.jtp.entity;

import jakarta.persistence.*;
import java.time.LocalDate;
import java.util.List;

import com.jtp.enums.MenuStatus;

@Entity
public class AdminMenu {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;
    private String description;
    private int quantity;
    private double price;
    private String imageFileName;
    private LocalDate dateOfUpload;

    private double rating = 0.0;

    private int ratingCount = 0;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private MenuStatus status = MenuStatus.ACTIVE;
    
    @Transient
    private String formattedDate;

    @OneToMany(mappedBy = "menu", cascade = CascadeType.ALL)
    private List<Order> order;
    

	@OneToMany(mappedBy = "menu", cascade = CascadeType.ALL)
    private List<Comment> comments;

    @Transient
    private String commentsJson;

    @PrePersist
    public void onCreate() {
        this.dateOfUpload = LocalDate.now();
    }

     
    public MenuStatus getStatus() {
		return this.status;
	}


	public void setStatus(MenuStatus status) {
		this.status = status;
	}

	public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getImageFileName() {
        return imageFileName;
    }

    public void setImageFileName(String imageFileName) {
        this.imageFileName = imageFileName;
    }

    public LocalDate getDateOfUpload() {
        return dateOfUpload;
    }

    public void setDateOfUpload(LocalDate dateOfUpload) {
        this.dateOfUpload = dateOfUpload;
    }

    public double getRating() {
        return rating;
    }

    public void setRating(double rating) {
        this.rating = rating;
    }

    public int getRatingCount() {
        return ratingCount;
    }

    public void setRatingCount(int ratingCount) {
        this.ratingCount = ratingCount;
    }

    public String getFormattedDate() {
        return formattedDate;
    }

    public void setFormattedDate(String formattedDate) {
        this.formattedDate = formattedDate;
    }

    public List<Comment> getComments() {
        return comments;
    }

    public void setComments(List<Comment> comments) {
        this.comments = comments;
    }

    public String getCommentsJson() {
        return commentsJson;
    }

    public void setCommentsJson(String commentsJson) {
        this.commentsJson = commentsJson;
    }
    
    
    public List<Order> getOrder() {
		return this.order;
	}

	public void setOrder(List<Order> order) {
		this.order = order;
	}
    
    @PostLoad
    public void loadFormatted() {
        if (dateOfUpload != null) {
            this.formattedDate = dateOfUpload.format(
                java.time.format.DateTimeFormatter.ofPattern("dd-MM-yyyy")
            );
        }
    }

}
    

