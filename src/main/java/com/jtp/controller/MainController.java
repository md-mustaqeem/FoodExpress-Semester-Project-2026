package com.jtp.controller;

import java.io.File;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.jtp.service.OrderService;

@Controller
public class MainController {


    @RequestMapping("/")
    public String index() {
        return "redirect:/home";
    }
    

    @RequestMapping("/home")
    public String home() {
        return "home";
    }

    @RequestMapping("/contact")
    public String contact() {
        return "contact";
    }

    @RequestMapping("/login")
    public String login() {
        return "login";
    }

    @RequestMapping("/register")
    public String register() {
        return "register";
    }

    @RequestMapping("/order")
    public String order() {
        return "order";
    }

    @RequestMapping("/menu")
    public String menu() {
        return "menu";
    }

//    @RequestMapping("/kitchen")
//    public String kitchen(Model model) {
//
//        String uploadDir = "src/main/webapp/images/kitchen/";
//        File folder = new File(uploadDir);
//
//        if (!folder.exists()) folder.mkdirs();
//
//        model.addAttribute("kitchenImages", folder.list());
//
//        return "kitchen"; 
//    }

    
    @RequestMapping("/myOrders")
    public String myOrders() {
        return "myOrders";
    }

    @RequestMapping("/orderHistory")
    public String orderHistory() {
        return "orderHistory";
    }

    @RequestMapping("/payment")
    public String payment() {
        return "payment";
    }
    
    
    @RequestMapping("/admineditmenu")
    public String admineditmenu() {
        return "admineditmenu";
    }


}
