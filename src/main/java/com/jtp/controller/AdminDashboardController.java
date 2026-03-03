package com.jtp.controller;

import java.io.File;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.jtp.service.OrderService;
import com.jtp.service.PaymentService;

@Controller
public class AdminDashboardController {

    @Autowired
    private OrderService orderService;

    @Autowired
    private PaymentService paymentService;

    @GetMapping("/admin-dashbord")
    public String loadDashboard(@RequestParam(required = false) String view, Model model) {

        // ORDERS
        if ("orders".equals(view)) {
            model.addAttribute("orders", orderService.getAllOrders());
        }

        // PAYMENTS
        if ("paymentuser".equals(view)) {
            model.addAttribute("payments", paymentService.getAllPayments());
        }

        // KITCHEN IMAGES 
        if ("kitchen".equals(view)) {
            File folder = new File("src/main/webapp/images/kitchen/");
            String[] images = folder.list();
            model.addAttribute("kitchenImages", images);
        }

        // USERS
        if ("users".equals(view)) {}

        // PRODUCTS
        if ("products".equals(view)) {}

        model.addAttribute("view", view);
        return "admin-dashbord";
    }
}
