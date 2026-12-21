package com.mysite.springweb.product;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.mysite.springweb.common.DataNotFoundException;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
public class ProductService {
    private final ProductRepository productRepository;

    public void create(String productName, String category, Integer price, Integer stock){
        Product product = new Product();
        product.setProductName(productName);
        product.setCategory(category);
        product.setPrice(price);
        product.setStock(stock);
        product.setCreateDate(LocalDateTime.now());
        product.setModifyDate(LocalDateTime.now());
        this.productRepository.save(product);
    }

    public void update(Integer id, String productName, String category, Integer price, Integer stock){
        Optional<Product> op = this.productRepository.findById(id);
        if(op.isPresent()){
            Product product = op.get();
            product.setProductName(productName);
            product.setCategory(category);
            product.setPrice(price);
            product.setStock(stock);
            product.setModifyDate(LocalDateTime.now());
        this.productRepository.save(product);
        }else{
            throw new DataNotFoundException("Product not found");
        }
    }

    public List<Product> getList(String searchProduct){
        if(searchProduct==null || searchProduct==""){
            return this.productRepository.findAll();
        }
        return this.productRepository.findByProductNameContaining(searchProduct.trim());
    }

    public Product getProduct(Integer id){
        Optional<Product> op = this.productRepository.findById(id);
        if(op.isPresent()){
            return op.get();
        }else{
            throw new DataNotFoundException("Product not found");
        }
    }
}
