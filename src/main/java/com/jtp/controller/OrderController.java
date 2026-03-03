package com.jtp.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.jtp.entity.AdminMenu;
import com.jtp.entity.Order;
import com.jtp.entity.Payment;
import com.jtp.entity.User;
import com.jtp.enums.MenuStatus;
import com.jtp.enums.OrderStatus;
import com.jtp.service.AdminMenuService;
import com.jtp.service.OrderService;
import com.jtp.service.PaymentService;

import jakarta.servlet.http.HttpSession;

@Controller
public class OrderController {

    @Autowired
    private OrderService orderService;

    @Autowired
    private PaymentService paymentService;

    @Autowired
    private AdminMenuService menuService;

    
    // Load Order Page with Menu Details
    @GetMapping("/order")
    public String openOrderPage(@RequestParam Long menuId, Model model) {

        AdminMenu menu = menuService.getMenuById(menuId);
        model.addAttribute("menu", menu);

        return "order";
    }

    
    // Submit Order
    @PostMapping("/submitOrder")
    public String submitOrder(
            Order order,
            @RequestParam Long menuId,
            HttpSession session,
            Model model,
            RedirectAttributes ra) {

        User user = (User) session.getAttribute("user");
        if (user == null) {
            ra.addFlashAttribute("error", "Please login first!");
            return "redirect:/login";
        }

        try {
            AdminMenu menu = menuService.getMenuById(menuId);
            
            
            if (menu == null ||
            	    menu.getStatus() == MenuStatus.INACTIVE ||
            	    menu.getQuantity() <= 0) {

            	    ra.addFlashAttribute("error", "Item is out of stock!");
            	    return "redirect:/adminMenu/menu";
            }

            order.setMenu(menu);
            order.setMenuId(menu.getId());
            order.setMenuName(menu.getName());
            order.setMenuPrice(menu.getPrice());
            order.setMenuImageFileName(menu.getImageFileName());
            order.setUser(user);

            // Save order
            orderService.placeOrder(order, user);

            session.setAttribute("pendingOrder", order);
            model.addAttribute("order", order);

            return "payment";

        } catch (Exception e) {
            ra.addFlashAttribute("error", "Failed to place order!");
            return "redirect:/order?menuId=" + menuId;
        }
    }

    // Process Payment
    @PostMapping("/processPayment")
    public String processPayment(
            @RequestParam("paymentType") String paymentType,
            @RequestParam(value = "paymentMethod", required = false) String paymentMethod,
            HttpSession session,
            RedirectAttributes ra) {

        User user = (User) session.getAttribute("user");
        Order order = (Order) session.getAttribute("pendingOrder");

        if (user == null || order == null) {
            ra.addFlashAttribute("error", "Session expired!");
            return "redirect:/order";
        }

        try {
//            order.setStatus("CONFIRMED");
        	 order.setOrderStatus(OrderStatus.CONFIRMED);  
            orderService.saveOrder(order);

            Payment payment = new Payment();
            payment.setUser(user);
            payment.setOrder(order);
            payment.setAmount(order.getFinalAmount());
            payment.setPaymentType(paymentType);
            payment.setPaymentMethod(paymentMethod != null ? paymentMethod : "Cash on Delivery");
            payment.setPaymentStatus(paymentType.equalsIgnoreCase("online") ? "SUCCESS" : "PENDING");

            paymentService.savePayment(payment);

            session.removeAttribute("pendingOrder");

            ra.addFlashAttribute("success", "Payment Successful!");
            return "redirect:/myOrders";

        } catch (Exception e) {
            ra.addFlashAttribute("error", "Payment failed!");
            return "redirect:/payment";
        }
    }

    // USER Recent Orders First
    @GetMapping("/myOrders")
    public String myOrders(HttpSession session, Model model) {

        User user = (User) session.getAttribute("user");
        if (user == null)
            return "redirect:/login";

        List<Order> orders = orderService.getOrdersByUserId(user.getId());

        model.addAttribute("orders", orders);
        return "myOrders";
    }
    
    // ADMIN Recent Orders First
    @GetMapping("/allOrders")
    public String allOrders(HttpSession session, Model model) {

        if (session.getAttribute("admin") == null)
            return "redirect:/login";


        List<Order> orders = orderService.getAllOrders();

        model.addAttribute("orders", orders);
        return "allOrders";
    }
    
    
    @PostMapping("/admin/updateDeliveryStatus")
    public String updateDeliveryStatus(@RequestParam Long deliveryId,
                                       @RequestParam OrderStatus status,
                                       HttpSession session,
                                       RedirectAttributes ra) {

        if (session.getAttribute("admin") == null) {
            return "redirect:/login";
        }

        try {
            orderService.updateDeliveryStatus(deliveryId, status);
            ra.addFlashAttribute("success", "Delivery status updated!");
        } catch (Exception e) {
            ra.addFlashAttribute("error", "Failed to update delivery status!");
        }

        return "redirect:/admin-dashbord?view=orders";
    }
    
}





