package com.example.demo;

import lombok.Getter;
import lombok.RequiredArgsConstructor;
import lombok.Setter;

@Setter
@Getter
@RequiredArgsConstructor
public class HelloLombok {
    private final String hello;
    private final int lombok;
    private String nothello;

    public static void main(String[] args) {
        HelloLombok helloLombok = new HelloLombok("헬로", 5);
        helloLombok.setNothello("낫헬로");

        System.out.println(helloLombok.getHello());
        System.out.println(helloLombok.getLombok());
        System.out.println(helloLombok.getNothello());
    }
}

