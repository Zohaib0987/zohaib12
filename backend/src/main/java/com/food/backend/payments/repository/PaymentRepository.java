package com.food.backend.payments.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.food.backend.payments.model.Payment;

public interface PaymentRepository extends JpaRepository<Payment, Long> {
    Payment findByOrderId(Long orderId); // must exist
}
