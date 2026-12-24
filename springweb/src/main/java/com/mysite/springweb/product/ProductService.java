package com.mysite.springweb.product;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import com.mysite.springweb.common.DataNotFoundException;
import com.mysite.springweb.user.SiteUser;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
public class ProductService {
    private final ProductRepository productRepository;

    public void create(String productName, String category, Integer price, Integer stock, SiteUser siteUser){
        Product product = new Product();
        product.setProductName(productName);
        product.setCategory(category);
        product.setPrice(price);
        product.setStock(stock);
        product.setAuthor(siteUser);
        product.setCreateDate(LocalDateTime.now());
        this.productRepository.save(product);
    }

    public void modify(Product product, String productName, String category, Integer price, Integer stock){
        product.setProductName(productName);
        product.setCategory(category);
        product.setPrice(price);
        product.setStock(stock);
        product.setModifyDate(LocalDateTime.now());
        this.productRepository.save(product);
    }

    public Page<Product> getList(int page, String searchProduct){
        List<Sort.Order> sorts = new ArrayList<>();
        sorts.add(Sort.Order.desc("createDate"));
        Pageable pageable = PageRequest.of(page, 10, Sort.by(sorts));
        if(searchProduct==null || searchProduct==""){
            return this.productRepository.findAll(pageable);
        }
        return this.productRepository.findByProductNameContaining(pageable, searchProduct.trim());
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
