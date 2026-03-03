package com.jtp.service;

import com.jtp.entity.AdminMenu;
import com.jtp.enums.MenuStatus;

import java.util.List;

public interface AdminMenuService {

    void addMenu(AdminMenu menu);
    
    void deleteById(Long id);

    List<AdminMenu> getAll();
    
    AdminMenu getMenuById(Long id);   
    
    List<AdminMenu> getAllMenuWithComments();
    
    void addRating(Long menuId, int rating);
    
    List<AdminMenu> getMenuByStatus(MenuStatus status);
    
}
