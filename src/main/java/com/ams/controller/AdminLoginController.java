package com.ams.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class AdminLoginController {

    @PostMapping("/admin/login")
    public String login(@RequestParam("email") String email,
                        @RequestParam("password") String password,
                        HttpSession session) {

        if ("admin@ams.com".equals(email) && "admin123".equals(password)) {
            session.setAttribute("admin", email);
            return "redirect:/AdminDashboard";
        } else {
            return "redirect:/jsp/admin/admin-login.jsp?error=1";
        }
    }
}