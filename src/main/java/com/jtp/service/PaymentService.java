package com.jtp.service;

import java.util.List;
import com.jtp.entity.Payment;

public interface PaymentService {

    void savePayment(Payment payment);

    List<Payment> getAllPayments();

    List<Payment> getPaymentsByUser(Long userId);

    Payment getPaymentByOrder(Long orderId);
}
