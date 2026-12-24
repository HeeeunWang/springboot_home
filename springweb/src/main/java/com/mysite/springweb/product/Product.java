package com.mysite.springweb.product;

import java.time.LocalDateTime;
import java.util.List;

import com.mysite.springweb.review.Review;
import com.mysite.springweb.user.SiteUser;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
public class Product {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    // 제품 이름
    @Column(length = 300)
    private String productName;

    // 제품 카테고리
    @Column(length = 100)
    private String category;

    // 가격
    private Integer price;

    // 재고
    private Integer stock;

    // 작성일
    private LocalDateTime createDate;

    // 수정일
    private LocalDateTime modifyDate;

    // 리뷰 목록
    @OneToMany(mappedBy = "product", cascade = CascadeType.REMOVE)
    private List<Review> reviewList;

    @ManyToOne
    private SiteUser author;
}
