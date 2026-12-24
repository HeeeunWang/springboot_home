package com.mysite.springweb.product;

import java.util.List;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;


public interface ProductRepository extends JpaRepository<Product, Integer>{
    
    List<Product> findByProductNameLike(String productName);

    Page<Product> findByProductNameContaining(Pageable pageable, String productName);

    Page<Product> findAll(Pageable pageable);
}
