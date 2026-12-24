package com.mysite.springweb.user;

import java.util.Optional;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import com.mysite.springweb.common.DataNotFoundException;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
public class SiteUserService {
    private final SiteUserRepository siteUserRepository;
    private final PasswordEncoder passwordEncoder;

    public SiteUser create(String username, String email, String password){
        SiteUser user = new SiteUser();
        user.setUsername(username);
        user.setEmail(email);
        user.setPassword(this.passwordEncoder.encode(password));
        this.siteUserRepository.save(user);
        return user;
    }

    public SiteUser getUser(String username){
        Optional<SiteUser> _siteUser = this.siteUserRepository.findByUsername(username);
        if(_siteUser.isPresent()){
            return _siteUser.get();
        }else{
            throw new DataNotFoundException("siteuser not found");
        }
    }
}
