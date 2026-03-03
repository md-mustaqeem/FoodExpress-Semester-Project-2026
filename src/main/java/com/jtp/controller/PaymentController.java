package com.jtp.controller;

import com.jtp.entity.Order;
import com.jtp.entity.Payment;
import com.jtp.entity.User;
import com.jtp.enums.OrderStatus;
import com.jtp.service.PaymentService;
import com.jtp.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;

@Controller
public class PaymentController {

    @Autowired
    private PaymentService paymentService;

    @Autowired
    private OrderService orderService;

    // User side payment page
    @GetMapping("/payment")
    public String showPaymentPage(HttpSession session, Model model) {
        Order order = (Order) session.getAttribute("pendingOrder");
        if (order == null) {
            return "redirect:/order";
        }
        model.addAttribute("order", order);
        return "payment";
    }

    // Process payment
    @PostMapping("/payment/process")
    public String processPayment(
            @RequestParam("paymentType") String paymentType,
            @RequestParam(value = "paymentMethod", required = false) String paymentMethod,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        User user = (User) session.getAttribute("user");
        Order order = (Order) session.getAttribute("pendingOrder");

        if (user == null || order == null) {
            redirectAttributes.addFlashAttribute("error", "Session expired. Please order again!");
            return "redirect:/order";
        }

        // -------- ORDER STATUS --------
//        order.setStatus("CONFIRMED");
        
        order.setOrderStatus(OrderStatus.CONFIRMED);
        orderService.saveOrder(order);

        // -------- PAYMENT --------
        Payment payment = new Payment();
        payment.setUser(user);
        payment.setOrder(order);
        payment.setAmount(order.getFinalAmount());
        payment.setPaymentType(paymentType);

        // ✅ CLEAN LOGIC START
        if (paymentType.equalsIgnoreCase("cod")) {

            payment.setPaymentMethod("Cash on Delivery");
            payment.setPaymentStatus("PENDING");

        } else { // ONLINE

            payment.setPaymentMethod(paymentMethod);
            payment.setPaymentStatus("SUCCESS");
        }
        // ✅ CLEAN LOGIC END

        paymentService.savePayment(payment);

        session.removeAttribute("pendingOrder");

        redirectAttributes.addFlashAttribute("success", "Payment completed successfully!");
        return "redirect:/myOrders";
    }
    
}
