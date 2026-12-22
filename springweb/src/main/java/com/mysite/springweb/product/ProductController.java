package com.mysite.springweb.product;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;



@RequestMapping("/product")
@RequiredArgsConstructor
@Controller
public class ProductController {
    private final ProductService productService;

    @GetMapping("/create") // 제품 등록
    public String createGet(Model model, ProductForm productForm) {
        return "product_form";
    }
    
    @PostMapping("/create")
    public String createPost(Model model, 
        @Valid ProductForm productForm,
        BindingResult bindingResult
    ) {
        if(bindingResult.hasErrors()){
            return "product_form";
        }
        this.productService.create(
            productForm.getProductName(), 
            productForm.getCategory(), 
            productForm.getPrice(), 
            productForm.getStock());
        return "redirect:/product/list";
    }
    
    @GetMapping("/list")
    public String listGet(Model model, @RequestParam(value="searchProduct",  required=false) String searchProduct) {
        model.addAttribute("productList", this.productService.getList(searchProduct));
        model.addAttribute("searchProduct", searchProduct);
        return "product_list";
    }
    
    @GetMapping("/detail/{id}")
    public String detail(Model model, @PathVariable("id") Integer id) {
        model.addAttribute("product", this.productService.getProduct(id));
        return "product_detail";
    }

    @GetMapping("/update/{id}")
    public String updateGet(Model model, @PathVariable("id") Integer id) {
        model.addAttribute("product", this.productService.getProduct(id));
        return "product_form";
    }
    
    @PostMapping("/update/{id}")
    public String updatePost(Model model, 
        @PathVariable("id") Integer id,
        @RequestParam("productName") String productName,
        @RequestParam("category") String category,
        @RequestParam("price") Integer price,
        @RequestParam("stock") Integer stock
    ) {
        this.productService.update(id, productName, category, price, stock);
        return String.format("redirect:/product/detail/%s", id);
    }
    
}
