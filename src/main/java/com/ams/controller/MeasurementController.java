package com.ams.controller;

import com.ams.dao.MeasurementDAO;
import com.ams.dao.ProjectDAO;
import com.ams.model.Measurement;
import com.ams.model.Project;

import java.io.File;
import java.util.List;

import jakarta.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

@Controller
public class MeasurementController {

    @Autowired
    private ProjectDAO projectDAO;

    @Autowired
    private MeasurementDAO measurementDAO;


    @GetMapping("/measurement")
    public String measurementPage(
            @RequestParam(value="projectId", required=false) Integer projectId,
            Model model){

        List<Project> projects = projectDAO.getAllProjects();
        model.addAttribute("projects", projects);

        if(projectId != null){

            Project project = projectDAO.getProjectById(projectId);
            model.addAttribute("project", project);

            List<Measurement> files = measurementDAO.getFiles(projectId);
            model.addAttribute("files", files);

            model.addAttribute("selectedProjectId", projectId);
        }

        return "measurement";
    }


    @PostMapping("/uploadMeasurement")
    public String uploadMeasurement(
            @RequestParam("projectId") int projectId,
            @RequestParam("files") MultipartFile[] files,
            HttpServletRequest request){

        String uploadPath = request.getServletContext().getRealPath("/uploads/");

        File dir = new File(uploadPath);

        if(!dir.exists()){
            dir.mkdirs();
        }

        // 🔥 DATE TIME FORMAT
        java.time.format.DateTimeFormatter formatter =
                java.time.format.DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

        String dateTime = java.time.LocalDateTime.now().format(formatter);

        for(MultipartFile file : files){

            if(!file.isEmpty()){

                try{

                    String fileName = file.getOriginalFilename();

                    File saveFile = new File(uploadPath + File.separator + fileName);
                    file.transferTo(saveFile);

                    Measurement m = new Measurement();

                    m.setProjectId(projectId);
                    m.setFileName(fileName);
                    m.setFileType(file.getContentType());
                    m.setBatchId(1); 
                    m.setUploadDate(dateTime); 

                    measurementDAO.saveFile(m);

                }catch(Exception e){
                    e.printStackTrace();
                }
            }
        }

        return "redirect:/measurement?projectId=" + projectId;
    }


    @GetMapping("/deleteMeasurement")
    public String deleteMeasurement(
            @RequestParam("id") int id,
            @RequestParam("projectId") int projectId){

        measurementDAO.deleteFile(id);

        return "redirect:/measurement?projectId=" + projectId;
    }

}