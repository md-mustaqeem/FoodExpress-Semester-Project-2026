package com.jtp.repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.jtp.entity.Order;

public interface OrderRepository extends JpaRepository<Order, Long> {

    // ⭐ USER ORDERS — Latest First
    List<Order> findByUserIdOrderByIdDesc(Long userId);

    // ⭐ ADMIN ORDERS — Latest First
    List<Order> findAllByOrderByIdDesc();
}
