package com.jtp.controller;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class AdminKitchenController {

    // Kitchen image folder
    private final String uploadDir = new File("src/main/webapp/images/kitchen/").getAbsolutePath();

    //UPLOAD Kitchen Image
    @PostMapping("/admin/uploadKitchenImage")
    public String uploadKitchenImage(@RequestParam("image") MultipartFile file,
                                     RedirectAttributes redirectAttributes) {

        if (file.isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "Please select an image to upload!");
            return "redirect:/admin-dashbord?view=kitchen";
        }
        String contentType = file.getContentType();
        if (!(contentType.equals("image/jpeg") ||
              contentType.equals("image/png") ||
              contentType.equals("image/webp"))) {

            redirectAttributes.addFlashAttribute("error", "Only JPG, PNG, or WEBP images allowed!");
            return "redirect:/admin-dashbord?view=kitchen";
        }

        // File size limit (2MB)
        if (file.getSize() > 2 * 1024 * 1024) {
            redirectAttributes.addFlashAttribute("error", "File size must be less than 2MB!");
            return "redirect:/admin-dashbord?view=kitchen";
        }

        // Upload logic
        try {
            File folder = new File(uploadDir);
            if (!folder.exists()) folder.mkdirs();

            String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();
            Path path = Paths.get(uploadDir, fileName);

            Files.write(path, file.getBytes());
            redirectAttributes.addFlashAttribute("success", "Image uploaded successfully!");

        } catch (IOException e) {
            redirectAttributes.addFlashAttribute("error", "Upload failed: " + e.getMessage());
        }

        return "redirect:/admin-dashbord?view=kitchen";
    }



    //DELETE Kitchen Image
    @PostMapping("/admin/deleteKitchenImage")
    public String deleteKitchenImage(@RequestParam("imageName") String imageName,
                                     RedirectAttributes redirectAttributes) {

        try {
            File file = new File(uploadDir, imageName);

            if (file.exists() && file.delete()) {
                redirectAttributes.addFlashAttribute("success", "Image deleted successfully!");
            } else {
                redirectAttributes.addFlashAttribute("error", "File not found or delete failed!");
            }

        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Deletion error: " + e.getMessage());
        }

        return "redirect:/admin-dashbord?view=kitchen";
    }
    
    //view image 
    @RequestMapping("/kitchen")
    public String kitchen(Model model) {

        String uploadDir = "src/main/webapp/images/kitchen/";
        File folder = new File(uploadDir);

        if (!folder.exists()) folder.mkdirs();

        model.addAttribute("kitchenImages", folder.list());

        return "kitchen"; 
    }
    
    
}



