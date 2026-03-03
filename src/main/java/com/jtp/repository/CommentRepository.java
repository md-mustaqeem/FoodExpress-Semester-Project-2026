package com.jtp.repository;

import com.jtp.entity.Comment;

import jakarta.transaction.Transactional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface CommentRepository extends JpaRepository<Comment, Long> {
	
	
	//add new this time
	    @Modifying
	    @Transactional
	    @Query("DELETE FROM Comment c WHERE c.menu.id = :menuId")
	    void deleteByMenuId(Long menuId);

	
	List<Comment> findByMenu_IdOrderByCreatedAtDesc(Long menuId);
}
