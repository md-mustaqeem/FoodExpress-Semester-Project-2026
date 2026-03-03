package com.jtp.service;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.jtp.entity.AdminMenu;
import com.jtp.entity.Comment;
import com.jtp.enums.MenuStatus;
import com.jtp.repository.AdminMenuRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AdminMenuServiceImpl implements AdminMenuService {

    @Autowired
    private AdminMenuRepository repo;

    @Autowired
    private CommentService commentService;

    @Override
    public void addMenu(AdminMenu menu) {
        repo.save(menu);
    }
    
    @Override
    public void deleteById(Long id) {

        // STEP 1: Delete comments first
        commentService.deleteCommentsByMenuId(id);

        // STEP 2: Delete the menu
        repo.deleteById(id);
    }
    
    @Override
    public List<AdminMenu> getAll() {
        return repo.findAllByOrderByIdDesc();
    }
    
    
    @Override
    public AdminMenu getMenuById(Long id) {
        return repo.findById(id).orElse(null);
    }

    @Override
    public void addRating(Long menuId, int rating) {
        AdminMenu menu = repo.findById(menuId)
                .orElseThrow(() -> new RuntimeException("Menu not found"));

        double oldRating = menu.getRating();
        int oldCount = menu.getRatingCount();

        double newAverage = ((oldRating * oldCount) + rating) / (oldCount + 1);

        menu.setRating(newAverage);
        menu.setRatingCount(oldCount + 1);

        repo.save(menu);
    }

    static class JsonComment {
        public String userName;
        public String comment;

        public JsonComment(String userName, String comment) {
            this.userName = userName;
            this.comment = comment;
        }
    }
    
    @Override
    public List<AdminMenu> getAllMenuWithComments() {
        List<AdminMenu> menus = repo.findAll();
        ObjectMapper mapper = new ObjectMapper();

        for (AdminMenu m : menus) {
            List<Comment> comments = commentService.getCommentsByMenuId(m.getId());
            m.setComments(comments);

            try {
                List<JsonComment> jsonList = comments.stream()
                        .map(c -> new JsonComment(c.getUserName(), c.getCommentText()))
                        .toList();

                m.setCommentsJson(mapper.writeValueAsString(jsonList));

            } catch (Exception e) {
                m.setCommentsJson("[]");
            }
        }
        return menus;
    }
    
    
    //menu show and not show
	@Override
	public List<AdminMenu> getMenuByStatus(MenuStatus status) {
		 return repo.findByStatus(status);
	}
  
}
