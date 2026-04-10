package com.ams.controller;

import com.ams.dao.ProjectDAO;
import com.ams.model.Project;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
public class AdminDashboardController {

    @Autowired
    private ProjectDAO projectDAO;

    @GetMapping("AdminDashboard")
    public String dashboard(HttpSession session, Model model) {

        if (session != null && session.getAttribute("admin") != null) {

            // ✅ FETCH DATA FROM DATABASE
            List<Project> projects = projectDAO.getAllProjects();

            // ✅ SEND DATA TO JSP
            model.addAttribute("projects", projects);

            return "admin/admin-dashboard";

        } else {
            return "redirect:/jsp/admin/admin-login.jsp";
        }
    }
}