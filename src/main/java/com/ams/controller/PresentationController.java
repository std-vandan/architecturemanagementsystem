package com.ams.controller;

import com.ams.dao.ProjectDAO;
import com.ams.dao.PresentationDAO;
import com.ams.model.Project;
import com.ams.model.Dispatch;
import com.ams.model.Presentation;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import jakarta.servlet.ServletContext;
import java.io.File;

import java.util.List;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@Controller
public class PresentationController {

    @Autowired
    private ProjectDAO projectDAO;

    @Autowired
    private PresentationDAO presentationDAO;

    @Autowired
    private ServletContext context;


    @GetMapping("/presentation")
    public String presentationPage(
            @RequestParam(value="projectId",required=false) Integer projectId,
            Model model){

        List<Project> projects = projectDAO.getAllProjects();
        model.addAttribute("projects",projects);

        if(projectId!=null){

            Project project = projectDAO.getProjectById(projectId);
            model.addAttribute("project",project);

            List<Presentation> files = presentationDAO.getPresentation(projectId);
            model.addAttribute("files",files);

            model.addAttribute("selectedProjectId",projectId);
        }

        return "presentation";
    }
    
    @PostMapping("/uploadPresentation")
    public String uploadPresentation(
            @RequestParam("projectId") int projectId,
            @RequestParam("file") MultipartFile file) {

        try {

            String fileName = file.getOriginalFilename();

            String uploadPath = context.getRealPath("/uploads");

            File dir = new File(uploadPath);

            if(!dir.exists()){
                dir.mkdir();
            }

            File dest = new File(uploadPath + "/" + fileName);

            file.transferTo(dest);

            // 🔥 IMPORTANT PART (DATE + TIME)
            java.time.format.DateTimeFormatter formatter =
                    java.time.format.DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

            String dateTime = java.time.LocalDateTime.now().format(formatter);

            // Save to object
            Presentation p = new Presentation();

            p.setProjectId(projectId);
            p.setFileName(fileName);
            p.setUploadDate(dateTime); // ✅ DATE + TIME store

            presentationDAO.uploadPresentation(p);

        } catch (Exception e) {
            e.printStackTrace();
        }

        return "redirect:/presentation?projectId=" + projectId;
    }
    
    @GetMapping("/deletePresentation")
    public String deletePresentation(
            @RequestParam("id") int id,
            @RequestParam("projectId") int projectId) {

        presentationDAO.deletePresentation(id);

        return "redirect:/presentation?projectId=" + projectId;
    }



}