package com.jtp.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.jtp.entity.OrderDelivery;

public interface OrderDeliveryRepository extends JpaRepository<OrderDelivery, Long> {
}
