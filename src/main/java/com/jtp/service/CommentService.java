package com.jtp.service;

import com.jtp.entity.AdminMenu;
import com.jtp.entity.Comment;
import com.jtp.entity.User;

import java.util.List;

public interface CommentService {
	
	 void saveComment(Long menuId, User user, String text);
    
    List<Comment> getCommentsByMenuId(Long menuId);
    
    void fillCommentsJson(AdminMenu menu);
    
    
    void deleteCommentsByMenuId(Long menuId);
}
