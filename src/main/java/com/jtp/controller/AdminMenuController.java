package com.jtp.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.jtp.entity.AdminMenu;
import com.jtp.entity.Comment;
import com.jtp.entity.User;
import com.jtp.enums.MenuStatus;
import com.jtp.service.AdminMenuService;
import com.jtp.service.CommentService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/adminMenu")
public class AdminMenuController {

    @Autowired
    private AdminMenuService service;

    @Autowired
    private CommentService commentService;

    
    //menu add karne ke lye
    @PostMapping("/add")
    public String addMenu(@RequestParam("name") String name,
                          @RequestParam("description") String description,
                          @RequestParam("quantity") int quantity,
                          @RequestParam("price") double price,
                          @RequestParam("imageFile") MultipartFile file,
                          RedirectAttributes redirectAttributes) {

        try {
            String uploadDir = new File("src/main/webapp/images/menu/").getAbsolutePath();
            File folder = new File(uploadDir);
            if (!folder.exists()) folder.mkdirs();

            String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();
            Path path = Paths.get(uploadDir, fileName);
            Files.write(path, file.getBytes());

            AdminMenu menu = new AdminMenu();
            menu.setName(name);
            menu.setDescription(description);
            menu.setQuantity(quantity);
            menu.setPrice(price);
            menu.setImageFileName(fileName);

            service.addMenu(menu);

            redirectAttributes.addFlashAttribute("success", "Menu added successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Something went wrong!");
        }

        return "redirect:/admin-dashbord?view=products";
    }

    static class JsonComment {
        public String userName;
        public String comment;

        public JsonComment(String userName, String comment) {
            this.userName = userName;
            this.comment = comment;
        }
    }

    //menu delete karne ke liye
    @PostMapping("/delete/{id}")
    public String deleteMenu(@PathVariable Long id,
                             RedirectAttributes redirectAttributes) {

        try {
            service.deleteById(id);
            redirectAttributes.addFlashAttribute("success", "Menu deleted successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to delete menu!");
        }

        return "redirect:/adminMenu/view";   
    }
    
    
    //menu show and not show
    @PostMapping("/updateStatus")
    public String updateMenuStatus(@RequestParam Long id,
                                   @RequestParam MenuStatus status,
                                   RedirectAttributes ra) {

        AdminMenu menu = service.getMenuById(id);

        if (menu != null) {
            menu.setStatus(status);
            service.addMenu(menu);   // save
            ra.addFlashAttribute("success", "Status updated successfully!");
        } else {
            ra.addFlashAttribute("error", "Menu not found!");
        }

        return "redirect:/adminMenu/view";
    }
    
    
    
    //old menu details form me fetch karna 
    @GetMapping("/edit")
    public String editMenu(@RequestParam("id") Long id, Model model) {

        AdminMenu menu = service.getMenuById(id);

        if (menu == null) {
            model.addAttribute("error", "Menu not found!");
            return "redirect:/admin-dashbord?view=menu";
        }

        model.addAttribute("menu", menu);
        model.addAttribute("view", "admineditmenu");

        return "admin-dashbord";
    }
    
  //menu update ke liye
    @PostMapping("/update")
    public String updateMenu(
            @RequestParam Long id,
            @RequestParam String name,
            @RequestParam String description,
            @RequestParam int quantity,
            @RequestParam double price,
            @RequestParam(required = false) MultipartFile imageFile,
            RedirectAttributes ra) {

        AdminMenu menu = service.getMenuById(id);

        if (menu == null) {
            ra.addFlashAttribute("error", "Menu not found!");
            return "redirect:/admin-dashbord?view=viewproducts";
        }

        menu.setName(name);
        menu.setDescription(description);
        menu.setQuantity(quantity);
        menu.setPrice(price);

        try {
            // New Image Upload (optional)
            if (imageFile != null && !imageFile.isEmpty()) {

                String uploadDir = new File("src/main/webapp/images/menu/").getAbsolutePath();
                File folder = new File(uploadDir);
                if (!folder.exists()) folder.mkdirs();

                String fileName = System.currentTimeMillis() + "_" + imageFile.getOriginalFilename();
                Path path = Paths.get(uploadDir, fileName);
                Files.write(path, imageFile.getBytes());

                menu.setImageFileName(fileName);
            }

            service.addMenu(menu); 
            ra.addFlashAttribute("success", "Menu updated successfully!");

        } catch (Exception e) {
            ra.addFlashAttribute("error", "Update failed!");
        }

        return "redirect:/adminMenu/view";
    }
    
    
    //menu view karne ke liye
    @GetMapping("/view")
    public String viewAllAdmin(RedirectAttributes redirectAttributes) {

        List<AdminMenu> list = service.getAll();
        redirectAttributes.addFlashAttribute("menuList", list);

        return "redirect:/admin-dashbord?view=viewproducts";
    }
    
    //comment show karne ke liye 
    
//    @GetMapping("/menu")
//    public String userMenu(Model model) throws Exception {
//
//        // Sirf ACTIVE menu la rahe hain
//        List<AdminMenu> list =
//                service.getMenuByStatus(MenuStatus.ACTIVE);
//
//        ObjectMapper mapper = new ObjectMapper();
//
//        for (AdminMenu m : list) {
//
//            List<Comment> comments =
//                    commentService.getCommentsByMenuId(m.getId());
//
//            List<JsonComment> finalJson =
//                    comments.stream()
//                            .map(c -> new JsonComment(
//                                    c.getUserName(),
//                                    c.getCommentText()))
//                            .collect(Collectors.toList());
//
//            m.setCommentsJson(
//                    mapper.writeValueAsString(finalJson));
//        }
//
//        model.addAttribute("menuList", list);
//        return "menu";
//    }
    
    
    
    @GetMapping("/menu")
    public String userMenu(Model model) throws Exception {

        // ALL menus fetch karo (ACTIVE + INACTIVE)
        List<AdminMenu> list = service.getAll();

        ObjectMapper mapper = new ObjectMapper();

        for (AdminMenu m : list) {

            List<Comment> comments =
                    commentService.getCommentsByMenuId(m.getId());

            List<JsonComment> finalJson =
                    comments.stream()
                            .map(c -> new JsonComment(
                                    c.getUserName(),
                                    c.getCommentText()))
                            .collect(Collectors.toList());

            m.setCommentsJson(
                    mapper.writeValueAsString(finalJson));
        }

        model.addAttribute("menuList", list);
        return "menu";
    }
    
    
    
    //comment add karne ke liye
    @PostMapping("/add-comment")
    @ResponseBody
    public String addComment(@RequestParam Long menuId,
                             @RequestParam String commentText,
                             HttpSession session) {

        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "NOT_LOGGED_IN";
        }

        commentService.saveComment(menuId, user, commentText);

        return "SUCCESS";
    }

    //rating add karne ke lye
//    @PostMapping("/add-rating")
//    public String addRating(@RequestParam("menuId") Long menuId,
//                            @RequestParam("rating") int rating,
//                            HttpSession session) {
//
//        User user = (User) session.getAttribute("user");
//        if (user == null) {
//            return "redirect:/login";
//        }
//
//        service.addRating(menuId, rating);
//
//        return "redirect:/adminMenu/menu";
//    }
    
    @PostMapping("/add-rating")
    public String addRating(@RequestParam("menuId") Long menuId,
                            @RequestParam("rating") int rating,
                            HttpSession session,
                            RedirectAttributes ra) {

        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        AdminMenu menu = service.getMenuById(menuId);

        if (menu == null) {
            ra.addFlashAttribute("error", "Menu not found!");
            return "redirect:/adminMenu/menu";
        }

        if (menu.getStatus() == MenuStatus.INACTIVE ||
            menu.getQuantity() <= 0) {

            ra.addFlashAttribute("error", "Rating disabled for this item!");
            return "redirect:/adminMenu/menu";
        }

        service.addRating(menuId, rating);

        return "redirect:/adminMenu/menu";
    }


   
}












