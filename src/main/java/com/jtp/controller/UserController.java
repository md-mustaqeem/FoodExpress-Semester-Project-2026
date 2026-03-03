package com.jtp.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.jtp.entity.User;
import com.jtp.service.UserService;
import com.jtp.service.AdminMenuService;   // ⭐ NEW

import jakarta.servlet.http.HttpSession;

@Controller
public class UserController {

    @Autowired
    private UserService userService;

    @Autowired
    private AdminMenuService adminMenuService;   // ⭐ NEW
    

    // ====================== REGISTER ======================
    @PostMapping("/register")
    public String register(User user, Model model) {

        boolean status = userService.register(user);

        if(status) {
            model.addAttribute("success", "Registered Successfully! You can now login.");
        } else {
            model.addAttribute("error", "Email already registered! Try another email.");
        }

        return "register";
    }

    // ====================== LOGIN ======================
    @PostMapping("/login")
    public String login(@RequestParam String email,
                        @RequestParam String password,                    
                        HttpSession session,
                        RedirectAttributes redirectAttributes) {

        // Admin Login
        if(email.equals("admin@gmail.com") && password.equals("12345")) {
            session.setAttribute("admin", "admin");
            redirectAttributes.addFlashAttribute("success", "Admin Login Successful!");
            return "redirect:/admin-dashbord";
        }

        // Normal User Login
        User user = userService.login(email, password);
        if(user != null){
            session.setAttribute("user", user);
            redirectAttributes.addFlashAttribute("success", "Login Successful! Welcome " + user.getName());
            return "redirect:/home";
        }

        // Invalid credentials
        redirectAttributes.addFlashAttribute("error", "Invalid email or password!");
        return "redirect:/login";
    }


    // ====================== USER LOGOUT ======================
    @GetMapping("/logout")
    public String logout(HttpSession session){
        session.invalidate();
        return "redirect:/login";
    }

    // ====================== ADMIN LOGOUT ======================
    @GetMapping("/admin-logout")
    public String adminLogout(HttpSession session, RedirectAttributes redirectAttributes) {
        session.removeAttribute("admin");
        redirectAttributes.addFlashAttribute("success", "Admin logged out successfully!");
        return "redirect:/login";
    }


    // ====================== USER MENU PAGE (FINAL) ======================
    @GetMapping("/menu")
    public String showUserMenu(Model model) {

        // ⭐ Admin added menu items fetch
    	 model.addAttribute("menuList", adminMenuService.getAll());

        return "menu";  // menu.jsp (user side)
    }

}
