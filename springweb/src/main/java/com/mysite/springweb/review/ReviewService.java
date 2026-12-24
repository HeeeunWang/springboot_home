package com.mysite.springweb.review;

import java.time.LocalDateTime;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.mysite.springweb.common.DataNotFoundException;
import com.mysite.springweb.product.Product;
import com.mysite.springweb.user.SiteUser;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
public class ReviewService {
    private final ReviewRepository reviewRepository;
    
    public void create(Product product, String content, SiteUser siteUser){
        Review review = new Review();
        review.setContent(content);
        review.setCreateDate(LocalDateTime.now());
        review.setProduct(product);
        review.setAuthor(siteUser);
        this.reviewRepository.save(review);
    }

    public void delete(Integer id){
        Optional<Review> or = this.reviewRepository.findById(id);
        if(or.isPresent()){
            Review review = or.get();
            this.reviewRepository.delete(review);
        } // else처리가 필요할지?
    }

    public Review getReview(Integer id){
        Optional<Review> or = this.reviewRepository.findById(id);
        if(or.isPresent()){
            return or.get();
        }else{
            throw new DataNotFoundException("Review not found");
        }
    }
}
