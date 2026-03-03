package com.jtp.entity;

import java.util.List;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;

@Entity
@Table(name="users")
public class User {

	    @Id
	    @GeneratedValue(strategy = GenerationType.IDENTITY)
	    private Long id;

	    private String name;
	    private String phone;
	    private String email;
	    private String password;

	    
	    public User() {}
	    
	    
	    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL)
	    private List<Order> order;
	    
	    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL)
	    private List<Comment> comment;
	    
	    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL)
	    private List<Payment> payment;

		public List<Payment> getPayment() {
			return this.payment;
		}

		public void setPayment(List<Payment> payment) {
			this.payment = payment;
		}

		public List<Comment> getComment() {
			return this.comment;
		}

		public void setComment(List<Comment> comment) {
			this.comment = comment;
		}

		public List<Order> getOrder() {
			return this.order;
		}

		public void setOrder(List<Order> order) {
			this.order = order;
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

		public String getPhone() {
			return phone;
		}

		public void setPhone(String phone) {
			this.phone = phone;
		}

		public String getEmail() {
			return email;
		}

		public void setEmail(String email) {
			this.email = email;
		}

		public String getPassword() {
			return password;
		}

		public void setPassword(String password) {
			this.password = password;
		}   
}
