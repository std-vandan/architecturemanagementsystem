package com.ams.controller;

import com.ams.dao.UserDAO;
import com.ams.model.User;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpSession;




@Controller
public class LoginController {

    @Autowired
    private UserDAO userDAO;


    @GetMapping("/login")
    public String showLogin(){
        return "login";
    }
    

    


    @PostMapping("/login")
    public String loginUser(@RequestParam("email") String email,
                            @RequestParam("password") String password,
                            HttpSession session,
                            Model model){

        User user = userDAO.login(email,password);

        if(user != null){

            session.setAttribute("user",user);

            return "redirect:/dashboard";
        }

        model.addAttribute("error","Invalid Credentials");

        return "login";
    }
}