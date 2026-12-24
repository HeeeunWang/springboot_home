package com.mysite.springweb.review;

import java.time.LocalDateTime;

import com.mysite.springweb.product.Product;
import com.mysite.springweb.user.SiteUser;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.ManyToOne;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
public class Review {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    // 리뷰 내용
    @Column(length = 500)
    private String content;

    // 작성일
    private LocalDateTime createDate;
    
    // foreign key - product id
    // 리뷰를 올린 제품 참조
    @ManyToOne
    private Product product;

    @ManyToOne
    private SiteUser author;
}
