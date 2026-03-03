package com.jtp.service;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.jtp.entity.AdminMenu;
import com.jtp.entity.Comment;
import com.jtp.entity.User;
import com.jtp.repository.AdminMenuRepository;
import com.jtp.repository.CommentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class CommentServiceImpl implements CommentService {

    @Autowired
    private CommentRepository commentRepo;

    @Autowired
    private AdminMenuRepository menuRepo;

    @Autowired
    private ObjectMapper objectMapper;

    
    @Override
    public void deleteCommentsByMenuId(Long menuId) {
        commentRepo.deleteByMenuId(menuId);
    }
    
    @Override
    public void saveComment(Long menuId, User user, String text) {

        AdminMenu menu = menuRepo.findById(menuId).orElse(null);

        if (menu != null) {

            Comment c = new Comment();
            c.setCommentText(text);
            c.setUser(user);
            c.setUserName(user.getName());
            c.setMenu(menu);
            c.setCreatedAt(LocalDateTime.now());

            commentRepo.save(c);

            fillCommentsJson(menu);   
        }
    }

    @Override
    public List<Comment> getCommentsByMenuId(Long menuId) {

        return commentRepo.findByMenu_IdOrderByCreatedAtDesc(menuId);
    }

    
    @Override
    public void fillCommentsJson(AdminMenu menu) {

        List<Comment> comments =
                commentRepo.findByMenu_IdOrderByCreatedAtDesc(menu.getId());

        List<Map<String, String>> dtoList = comments.stream()
                .map(c -> {
                    Map<String, String> m = new HashMap<>();
                    m.put("userName", c.getUserName());
                    m.put("comment", c.getCommentText());
                    return m;
                })
                .toList();

        try {
            String json = objectMapper.writeValueAsString(dtoList);
            menu.setCommentsJson(json);
        } catch (JsonProcessingException e) {
            // log if needed
        }
    }
}
