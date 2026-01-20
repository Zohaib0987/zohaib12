package com.food.backend.products.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.food.backend.products.model.Product;

public interface ProductRepository extends JpaRepository<Product, Long> {
}
