package com.mysite.springweb.user;

import lombok.Getter;

@Getter
public enum SiteUserRole {
    ADMIN("ROLE_ADMIN"), // 부여 권한: ROLE_ADMIN
    USER("ROLE_USER"); // 부여 권한: ROLE_USER

    SiteUserRole(String value){
        this.value = value;
    }

    private String value;
}
