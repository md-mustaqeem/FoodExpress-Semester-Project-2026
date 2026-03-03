package com.jtp.service;

import java.util.List;

import com.jtp.entity.Order;
import com.jtp.entity.User;
import com.jtp.enums.OrderStatus;

public interface OrderService {
	
	public void saveOrder(Order order);

	void placeOrder(Order order, User user);
	
    List<Order> getOrdersByUserId(Long userId);
    
    List<Order> getAllOrders();
    
    Order getOrderById(Long id);
    
    void calculateOrderDetails(Order order, User user);
    
    void updateDeliveryStatus(Long deliveryId, OrderStatus status);
}
