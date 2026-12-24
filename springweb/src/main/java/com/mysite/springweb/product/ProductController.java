package com.mysite.springweb.product;

import java.security.Principal;

import org.aspectj.weaver.patterns.TypePatternQuestions.Question;
import org.springframework.data.domain.Page;
import org.springframework.http.HttpStatus;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.mysite.springweb.review.ReviewForm;
import com.mysite.springweb.user.SiteUser;
import com.mysite.springweb.user.SiteUserService;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;

// 스프링시큐리티는POST 요청마다CSRF 토큰을검사

@RequestMapping("/product")
@RequiredArgsConstructor
@Controller
public class ProductController {    
    private final ProductService productService;
    private final SiteUserService siteUserService;

    @PreAuthorize("isAuthenticated()")
    @GetMapping("/create") // 제품 등록
    public String createGet(Model model, ProductForm productForm) {
        return "product_form";
    }
    
    @PreAuthorize("isAuthenticated()")
    @PostMapping("/create")
    public String createPost(Model model, 
        @Valid ProductForm productForm,
        BindingResult bindingResult,
        Principal principal
    ) {
        if(bindingResult.hasErrors()){
            return "product_form";
        }
        SiteUser siteUser = this.siteUserService.getUser(principal.getName());
        this.productService.create(
            productForm.getProductName(), 
            productForm.getCategory(), 
            productForm.getPrice(), 
            productForm.getStock(),
            siteUser
        );
        return "redirect:/";
    }

    //@PreAuthorize("isQuthenticated()")
    // 제품 삭제
    
    @GetMapping("/list")
    public String listGet(Model model, 
        @RequestParam(value="searchProduct",  required=false) String searchProduct,
        @RequestParam(value="page", defaultValue = "0") int page
    ) {
        Page<Product> paging = this.productService.getList(page, searchProduct);
        model.addAttribute("paging", paging);
        model.addAttribute("searchProduct", searchProduct);
        return "product_list";
    }
    
    @GetMapping("/detail/{id}")
    public String detail(
        Model model, 
        @PathVariable("id") Integer id,
        ReviewForm reviewForm
    ) {
        model.addAttribute("product", this.productService.getProduct(id));
        return "product_detail";
    }

    @PreAuthorize("isAuthenticated()")
    @GetMapping("/modify/{id}")
    public String modifyGet(Model model,
        ProductForm productForm,
        @PathVariable("id") Integer id,
        RedirectAttributes redirectAttributes,
        Principal principal
    ) {
        Product product = this.productService.getProduct(id);
        
        if(!product.getAuthor().getUsername().equals(principal.getName())){
            // throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "수정권한이 없습니다.");
            redirectAttributes.addFlashAttribute("alertMessage", "수정권한이 없습니다.");
            return String.format("redirect:/product/detail/%s", id);
        }
        model.addAttribute("product", this.productService.getProduct(id));
        return "product_form";
    }
    
    @PreAuthorize("isAuthenticated()")
    @PostMapping("/modify/{id}")
    public String modifyPost(Model model, 
        @Valid ProductForm productForm,
        BindingResult bindingResult,
        @PathVariable("id") Integer id,
        RedirectAttributes redirectAttributes,
        Principal principal
    ) {
        if(bindingResult.hasErrors()){
            return "question_form";
        }
        Product product = this.productService.getProduct(id);
        if(!product.getAuthor().getUsername().equals(principal.getName())){
            // throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "수정권한이 없습니다.");
            redirectAttributes.addFlashAttribute("alertMessage", "수정권한이 없습니다.");
            return String.format("redirect:/product/detail/%s", id);
        }
        this.productService.modify(
            product, 
            productForm.getProductName(), 
            productForm.getCategory(), 
            productForm.getPrice(), 
            productForm.getStock()
        );
        return String.format("redirect:/product/detail/%s", id);
    }
    
}
