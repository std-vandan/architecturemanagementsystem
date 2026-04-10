package com.ams.controller;

import com.ams.dao.ProjectDAO;
import com.ams.model.Project;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
public class DashboardController {

    @Autowired
    private ProjectDAO projectDAO;

    @GetMapping("/dashboard")
    public String showDashboard(Model model) {

        List<Project> projects = projectDAO.getAllProjects();

        model.addAttribute("projects", projects);

        return "dashboard";
    }
}