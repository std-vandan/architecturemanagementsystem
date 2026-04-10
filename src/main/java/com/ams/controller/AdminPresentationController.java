package com.ams.controller;

import com.ams.dao.ProjectDAO;
import com.ams.dao.PresentationDAO;
import com.ams.model.Project;
import com.ams.model.Presentation;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
public class AdminPresentationController {

    @Autowired
    private ProjectDAO projectDAO;

    @Autowired
    private PresentationDAO presentationDAO;

    @GetMapping("/admin/presentation")
    public String showPresentation(@RequestParam(value="projectId", required=false) Integer projectId,
                                   Model model) {

        // 🔥 ALL PROJECTS
        List<Project> projects = projectDAO.getAllProjects();
        model.addAttribute("projects", projects);

        if(projectId != null){

            // 🔥 SELECTED PROJECT
            Project project = projectDAO.getProjectById(projectId);
            model.addAttribute("project", project);

            // 🔥 FILES
            List<Presentation> files = presentationDAO.getPresentation(projectId);
            model.addAttribute("files", files);

            model.addAttribute("selectedProjectId", projectId);
        }

        return "admin/presentation"; // JSP path
    }
    
    @GetMapping("/admin/deletePresentation")
    public String deletePresentation(@RequestParam("id") int id,
                                     @RequestParam("projectId") int projectId) {

        // 🔥 DELETE FROM DB
        presentationDAO.deletePresentation(id);

        // 🔥 REDIRECT BACK TO SAME PAGE
        return "redirect:/admin/presentation?projectId=" + projectId;
    }
}