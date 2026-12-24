package com.mysite.springweb.user;

import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;

// 스프링시큐리티는POST 요청마다CSRF 토큰을검사

@RequestMapping("/user")
@RequiredArgsConstructor
@Controller
public class SiteUserController {
    private final SiteUserService siteUserService;

    @GetMapping("/signup")
    public String signup(SiteUserCreateForm siteUserCreateForm) {
        return "signup_form";
    }
    
    @PostMapping("/signup")
    public String signup(Model model,
        @Valid SiteUserCreateForm siteUserCreateForm,
        BindingResult bindingResult        
    ) {
        if(bindingResult.hasErrors()){
            model.addAttribute("siteUserCreateForm", siteUserCreateForm);
            return "signup_form";
        }
        if(!siteUserCreateForm.getPassword1().equals(siteUserCreateForm.getPassword2())){
            bindingResult.rejectValue("password2", "passwordInCorrect",
                "비밀번호와 일치하지 않습니다."
            );
            return "signup_form";
        }
        try {
            this.siteUserService.create(
                siteUserCreateForm.getUsername(), 
                siteUserCreateForm.getEmail(),
                siteUserCreateForm.getPassword1());
        } catch(DataIntegrityViolationException e) {
            e.printStackTrace();
            bindingResult.reject("signupFailed", "이미 등록된 사용자입니다.");
            return "signup_form";
        } catch (Exception e) {
            e.printStackTrace();
            bindingResult.reject("signupFailed", e.getMessage());
            return "signup_form";
        }

        return "redirect:/";
    }
    
    @GetMapping("/login")
    public String login(Model model) {
        return "login_form";
    }
    // PostMapping("/login") : SecurityConfig.java에서 스프링 시큐리티가 대신 처리, 구현 불필요

}
