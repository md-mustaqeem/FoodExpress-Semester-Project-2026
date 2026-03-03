package com.jtp.service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.jtp.entity.Order;
import com.jtp.entity.OrderDelivery;
import com.jtp.entity.User;
import com.jtp.enums.OrderStatus;
import com.jtp.repository.OrderDeliveryRepository;
import com.jtp.repository.OrderRepository;

@Service
public class OrderServiceImpl implements OrderService {

    @Autowired
    private OrderRepository orderRepo;
    
    @Autowired
    private OrderDeliveryRepository deliveryRepo;

    // ---------------- PLACE ORDER ----------------
    @Override
    public void placeOrder(Order order, User user) {

        calculateOrderDetails(order, user);   //Always calculate first
        createDeliveryEntries(order);  
        orderRepo.save(order);                // save
    }

    // ---------------- CALCULATE BILLING ----------------
    @Override
    public void calculateOrderDetails(Order order, User user) {

        order.setUser(user);
        order.setOrderDate(LocalDateTime.now());
        order.setDeliveryTime(LocalDateTime.now().plusHours(24));
//        order.setStatus("Pending");
        order.setOrderStatus(OrderStatus.CONFIRMED);

        double basePrice = order.getMenuPrice();

        String pack = order.getPack().trim().toLowerCase();

        double multiplier = 1;
        double discountRate = 0;

        if (pack.equals("three days")) {
            multiplier = 3;
            discountRate = 0.05;  // 5%
        } 
        else if (pack.equals("seven days")) {
            multiplier = 7;
            discountRate = 0.10;  // 10%
        }

        // -------- CALCULATIONS --------
        double subtotal = basePrice * multiplier;
        double discountAmount = subtotal * discountRate;
        double afterDiscount = subtotal - discountAmount;

        // GST 5%
        double gstRate = 0.05;
        double gstAmount = afterDiscount * gstRate;

        double grandTotal = afterDiscount + gstAmount;

        // -------- SAVE --------
        order.setSubtotal(subtotal);      // ✅ NEW
        order.setGstAmount(gstAmount);
        order.setTotalPrice(subtotal);
        order.setDiscountAmount(discountAmount);
        order.setFinalAmount(grandTotal);
        
        
        System.out.println("=== CALCULATION STARTED ===");
        System.out.println("Pack: " + pack);
        System.out.println("Subtotal: " + subtotal);
        System.out.println("Discount: " + discountAmount);
        System.out.println("GrandTotal: " + grandTotal);
        
    }

    // ---------------- OTHER METHODS ----------------
    @Override
    public List<Order> getOrdersByUserId(Long userId) {
        return orderRepo.findByUserIdOrderByIdDesc(userId);
    }

    @Override
    public List<Order> getAllOrders() {
        return orderRepo.findAllByOrderByIdDesc();
    }

    @Override
    public Order getOrderById(Long id) {
        return orderRepo.findById(id).orElse(null);
    }

	@Override
	public void saveOrder(Order order) {
		 orderRepo.save(order); 
		
	}

	//deleivery update
	@Override
	public void updateDeliveryStatus(Long deliveryId, OrderStatus status) {

	    OrderDelivery delivery = deliveryRepo.findById(deliveryId).orElse(null);

	    if (delivery != null) {

	        // 1️⃣ Update delivery status
	        delivery.setStatus(status);
	        deliveryRepo.save(delivery);

	        // 2️⃣ Get parent order
	        Order order = delivery.getOrder();
	        List<OrderDelivery> deliveries = order.getDeliveries();

	        // 3️⃣ Count status types
	        long delivered = deliveries.stream()
	                .filter(d -> d.getStatus() == OrderStatus.DELIVERED)
	                .count();

	        long cancelled = deliveries.stream()
	                .filter(d -> d.getStatus() == OrderStatus.CANCELLED)
	                .count();

	        // 4️⃣ Decide overall order status
	        if (delivered == deliveries.size()) {
	            order.setOrderStatus(OrderStatus.DELIVERED);
	        }
	        else if (cancelled == deliveries.size()) {
	            order.setOrderStatus(OrderStatus.CANCELLED);
	        }
	        else if (delivered > 0) {
	            order.setOrderStatus(OrderStatus.SHIFTED); // Partial delivery
	        }
	        else {
	            order.setOrderStatus(OrderStatus.CONFIRMED);
	        }

	        // 5️⃣ Save updated order
	        orderRepo.save(order);
	    }
	}
	
	
	private void createDeliveryEntries(Order order) {

	    int days = 1;

	    String pack = order.getPack().trim().toLowerCase();

	    if(pack.equals("three days")) {
	        days = 3;
	    } 
	    else if(pack.equals("seven days")) {
	        days = 7;
	    }

	    List<OrderDelivery> deliveries = new ArrayList<>();

	    for(int i = 0; i < days; i++) {

	        LocalDate date = order.getOrderDate().toLocalDate().plusDays(i);

	        // Lunch
	        if(order.getOrderType().equalsIgnoreCase("Lunch") 
	            || order.getOrderType().equalsIgnoreCase("Both")) {

	            OrderDelivery lunch = new OrderDelivery();
	            lunch.setOrder(order);
	            lunch.setDeliveryDate(date);
	            lunch.setMealType("Lunch");
	            lunch.setStatus(OrderStatus.CONFIRMED);

	            deliveries.add(lunch);
	        }

	        // Dinner
	        if(order.getOrderType().equalsIgnoreCase("Dinner") 
	            || order.getOrderType().equalsIgnoreCase("Both")) {

	            OrderDelivery dinner = new OrderDelivery();
	            dinner.setOrder(order);
	            dinner.setDeliveryDate(date);
	            dinner.setMealType("Dinner");
	            dinner.setStatus(OrderStatus.CONFIRMED);

	            deliveries.add(dinner);
	        }
	    }

	    order.setDeliveries(deliveries);
	}
}