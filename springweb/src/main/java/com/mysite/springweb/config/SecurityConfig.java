package com.mysite.springweb.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.servlet.util.matcher.PathPatternRequestMatcher;

@Configuration // 스프링의 설정 파일임
@EnableWebSecurity // 모든 요청 URL이 스프링 시큐리티의 제어를 받도록
@EnableMethodSecurity(prePostEnabled = true)
public class SecurityConfig {
    @Bean
    SecurityFilterChain filterChain(HttpSecurity http) throws Exception{
        // 요청 URL별 접근 규칙
        http.authorizeHttpRequests(
            (authorizeHttpRequests) -> authorizeHttpRequests.requestMatchers("/**").permitAll()
            // 로그인 하지 않아도 모든 페이지 접근 가능
        ).formLogin(
            (formLogin) -> formLogin.loginPage("/user/login").defaultSuccessUrl("/")
            // .usernameParameter("userName") 
            // 로그인 폼의 아이디 입력 input name = "username"이 기본값(username)이 아니면 지정해야 함
        ).logout(
            (logout) -> logout.logoutRequestMatcher(PathPatternRequestMatcher.withDefaults()
            .matcher("/user/logout")).logoutSuccessUrl("/").invalidateHttpSession(true)
        ); 
        return http.build(); 
    }

    @Bean
    PasswordEncoder passwordEncoder(){
        return new BCryptPasswordEncoder();
    }

    @Bean
    AuthenticationManager authenticationManager(AuthenticationConfiguration authenticationConfiguration) throws Exception{
        return authenticationConfiguration.getAuthenticationManager();
    }
}
