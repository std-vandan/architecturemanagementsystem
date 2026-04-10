package com.ams.controller;

import com.ams.dao.InstallationDAO;
import com.ams.dao.ProjectDAO;
import com.ams.model.Installation;
import com.ams.model.Project;
import com.ams.service.EmailService;

import jakarta.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.util.List;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@Controller
public class InstallationController {

    @Autowired
    private ProjectDAO projectDAO;

    @Autowired
    private InstallationDAO installationDAO;
    
    @Autowired
    private EmailService emailService;

    @GetMapping("/installation")
    public String installationPage(
            @RequestParam(value="projectId",required=false) Integer projectId,
            Model model){

        List<Project> projects = projectDAO.getAllProjects();
        model.addAttribute("projects",projects);

        if(projectId!=null){

            Project project = projectDAO.getProjectById(projectId);
            model.addAttribute("project",project);

            List<Installation> files = installationDAO.getFiles(projectId);
            model.addAttribute("files",files);

            model.addAttribute("selectedProjectId",projectId);
        }

        return "installation";
    }

    @PostMapping("/saveInstallation")
    public String saveInstallation(

            @RequestParam("projectId") int projectId,
            @RequestParam("startDate") String startDate,
            @RequestParam("endDate") String endDate,
            @RequestParam("projectStatus") String projectStatus,          // ✅ NEW
            @RequestParam("installationStatus") String installationStatus,// ✅ NEW
            @RequestParam("notes") String notes,
            @RequestParam("files") MultipartFile[] files,

            HttpServletRequest request){

        String uploadPath = request.getServletContext().getRealPath("/uploads/");
        File dir = new File(uploadPath);

        if(!dir.exists()){
            dir.mkdirs();
        }

        int batchId = (int)(System.currentTimeMillis()/1000);

        DateTimeFormatter formatter =
                DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

        for(MultipartFile file:files){

            if(!file.isEmpty()){

                try{

                    String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();

                    File saveFile = new File(uploadPath + File.separator + fileName);
                    file.transferTo(saveFile);

                    String dateTime = LocalDateTime.now().format(formatter);

                    Installation i = new Installation();

                    i.setProjectId(projectId);
                    i.setStartDate(startDate);
                    i.setEndDate(endDate);
                    i.setStatus(installationStatus); // ✅ use installation status
                    i.setNotes(notes);
                    i.setFileName(fileName);
                    i.setBatchId(batchId);
                    i.setUploadDate(dateTime);

                    installationDAO.saveInstallation(i);

                }catch(Exception e){
                    e.printStackTrace();
                }
            }
        }

        // 🔥 MAIN LOGIC (IMPORTANT)
        projectDAO.updateInstallationStatus(projectId, installationStatus);
        projectDAO.updateProjectStatus(projectId, projectStatus);
        
        Project project = projectDAO.getProjectById(projectId);

        if (project != null && project.getClientEmail() != null && !project.getClientEmail().trim().isEmpty()) {

            if ("Completed".equalsIgnoreCase(installationStatus) || 
                "Completed".equalsIgnoreCase(projectStatus)) {

                emailService.sendInstallationCompleteEmail(project.getClientEmail(), project);
            }
        }

        return "redirect:/installation?projectId=" + projectId;
    }
    
    @GetMapping("/deleteInstallation")
    public String deleteInstallation(
            @RequestParam("id") int id,
            @RequestParam("projectId") int projectId){

        installationDAO.deleteById(id);

        return "redirect:/installation?projectId=" + projectId;
    }
}