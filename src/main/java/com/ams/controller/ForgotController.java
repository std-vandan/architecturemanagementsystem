package com.ams.controller;

import com.ams.dao.UserDAO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class ForgotController {

    @Autowired
    private UserDAO userDAO;

    // Open Forgot Password Page
    @GetMapping("/forgot")
    public String forgotPage() {

        return "forgot"; // open jsp/forgot.jsp
    }


    // Update Password
    @PostMapping("/updatePassword")
    public String updatePassword(
            @RequestParam("email") String email,
            @RequestParam("newPassword") String newPassword,
            @RequestParam("confirmPassword") String confirmPassword) {

        // Check password match
        if (!newPassword.equals(confirmPassword)) {

            return "forgot";
        }

        // Update password in database
        userDAO.updatePassword(email, newPassword);

        return "login";
    }

}