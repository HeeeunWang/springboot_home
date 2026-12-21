package com.mysite.springweb.product;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;


public interface ProductRepository extends JpaRepository<Product, Integer>{
    
    List<Product> findByProductNameLike(String productName);

    List<Product> findByProductNameContaining(String productName);
}
