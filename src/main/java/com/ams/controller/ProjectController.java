package com.ams.controller;

import com.ams.dao.ProjectDAO;
import com.ams.model.Project;
import com.ams.service.EmailService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;



@Controller
public class ProjectController {

    @Autowired
    private ProjectDAO projectDAO;
    
    @Autowired
    private EmailService emailService;
    
    

    // ADD PAGE
    @GetMapping("/addproject")
    public String openAddProjectPage() {
        return "addproject";
    }

    // SAVE PROJECT
    @PostMapping("/addproject")
    public String addProject(Project project) {

        // SAVE DATA
        projectDAO.addProject(project);

        // ✅ EMAIL SEND TO CLIENT
        if (project.getClientEmail() != null && !project.getClientEmail().isEmpty()) {
            emailService.sendProjectEmail(project.getClientEmail(), project);
        }

        return "redirect:/dashboard";
    }

    
    

    // EDIT PAGE
    @GetMapping("/editproject")
    public String editProject(@RequestParam("id") int id, Model model) {

        Project project = projectDAO.getProjectById(id);

        model.addAttribute("project", project);

        return "editproject";
    }

    // UPDATE PROJECT
    @PostMapping("/updateproject")
    public String updateProject(Project project){

        projectDAO.updateProject(project);

        return "redirect:/dashboard";
    }

    // DELETE PROJECT
    @GetMapping("/deleteproject")
    public String deleteProject(@RequestParam("id") int id) {

        projectDAO.deleteProject(id);

        return "redirect:/dashboard";
    }
}