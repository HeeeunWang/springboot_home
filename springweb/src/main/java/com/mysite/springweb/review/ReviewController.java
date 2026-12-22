package com.mysite.springweb.review;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.mysite.springweb.product.Product;
import com.mysite.springweb.product.ProductService;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;

@RequestMapping("/review")
@RequiredArgsConstructor
@Controller
public class ReviewController {
    private final ProductService productService;
    private final ReviewService reviewService;

    @PostMapping("/create/{id}")
    public String create(Model model, 
        @PathVariable("id") Integer id,
        @Valid ReviewForm reviewForm,
        BindingResult bindingResult
    ) {
        Product product = this.productService.getProduct(id);
        if(bindingResult.hasErrors()){
            model.addAttribute("product", product);
            return "product_detail";
        }
        reviewService.create(product, reviewForm.getContent());
        return String.format("redirect:/product/detail/%s", id);
    }

    @PostMapping("/delete/{id}")
    public String delete(Model model, @PathVariable("id") Integer id) {
        Review review = this.reviewService.getReview(id);
        Product product = review.getProduct();
        reviewService.delete(id);
        return String.format("redirect:/product/detail/%s", product.getId());
    }
    
}
