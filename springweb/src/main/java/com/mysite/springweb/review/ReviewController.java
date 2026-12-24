package com.mysite.springweb.review;

import java.security.Principal;

import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.mysite.springweb.product.Product;
import com.mysite.springweb.product.ProductService;
import com.mysite.springweb.user.SiteUser;
import com.mysite.springweb.user.SiteUserService;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;

// 스프링시큐리티는POST 요청마다CSRF 토큰을검사

@RequestMapping("/review")
@RequiredArgsConstructor
@Controller
public class ReviewController {
    private final ProductService productService;
    private final ReviewService reviewService;
    private final SiteUserService siteUserService;

    @PreAuthorize("isAuthenticated()")
    @PostMapping("/create/{id}")
    public String create(Model model, 
        @PathVariable("id") Integer id,
        @Valid ReviewForm reviewForm,
        BindingResult bindingResult,
        Principal principal
    ) {
        Product product = this.productService.getProduct(id);
        SiteUser siteUser = this.siteUserService.getUser(principal.getName());
        if(bindingResult.hasErrors()){
            model.addAttribute("product", product);
            return "product_detail";
        }
        reviewService.create(product, reviewForm.getContent(), siteUser);
        return String.format("redirect:/product/detail/%s", id);
    }

    @PreAuthorize("isAuthenticated()")
    @PostMapping("/delete/{id}")
    public String delete(Model model, @PathVariable("id") Integer id) {
        Review review = this.reviewService.getReview(id);
        Product product = review.getProduct();
        reviewService.delete(id);
        return String.format("redirect:/product/detail/%s", product.getId());
    }
    
}
