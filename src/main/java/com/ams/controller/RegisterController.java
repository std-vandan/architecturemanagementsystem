package com.ams.controller;

import com.ams.dao.UserDAO;
import com.ams.model.User;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

@Controller
public class RegisterController {

    @Autowired
    private UserDAO userDAO;

    @GetMapping("/Register")
    public String showRegister(){

        return "register";
    }

    @PostMapping("/Register")
    public String registerUser(@RequestParam("name") String name,
                               @RequestParam("email") String email,
                               @RequestParam("password") String password){

        User user=new User();

        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);

        userDAO.register(user);

        return "login";
    }
}