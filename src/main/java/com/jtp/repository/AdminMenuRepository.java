package com.jtp.repository;

import com.jtp.entity.AdminMenu;
import com.jtp.enums.MenuStatus;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

public interface AdminMenuRepository extends JpaRepository<AdminMenu, Long> {

	List<AdminMenu> findAllByOrderByIdDesc();
	
	List<AdminMenu> findByStatus(MenuStatus status);
}
