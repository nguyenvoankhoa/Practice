package com.auth.demo;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class UserController {
    @GetMapping("/health")
    public String getHealthCheck() {
        return "200";
    }
}
