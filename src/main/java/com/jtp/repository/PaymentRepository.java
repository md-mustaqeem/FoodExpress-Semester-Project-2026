package com.jtp.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.jtp.entity.Payment;

public interface PaymentRepository extends JpaRepository<Payment, Long> {


    List<Payment> findByUserId(Long userId);

    Payment findByOrderId(Long orderId);
    
    List<Payment> findAllByOrderByIdDesc();
}
