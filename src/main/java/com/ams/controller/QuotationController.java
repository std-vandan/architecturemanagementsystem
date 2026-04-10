package com.ams.controller;

import com.ams.dao.ProjectDAO;
import com.ams.dao.QuotationDAO;
import com.ams.model.Project;
import com.ams.model.Quotation;

import java.io.File;
import java.util.List;

import jakarta.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@Controller
public class QuotationController {

    @Autowired
    private ProjectDAO projectDAO;

    @Autowired
    private QuotationDAO quotationDAO;

    @GetMapping("/quotation")
    public String quotationPage(
            @RequestParam(value="projectId",required=false) Integer projectId,
            Model model){

        List<Project> projects = projectDAO.getAllProjects();
        model.addAttribute("projects",projects);

        if(projectId!=null){

            Project project = projectDAO.getProjectById(projectId);
            model.addAttribute("project",project);

            List<Quotation> files = quotationDAO.getFiles(projectId);
            model.addAttribute("files",files);

            model.addAttribute("selectedProjectId",projectId);
        }

        return "quotation";
    }


    @PostMapping("/uploadQuotation")
    public String uploadQuotation(
            @RequestParam("projectId") int projectId,
            @RequestParam("file") MultipartFile file,
            @RequestParam("amount") double amount,
            HttpServletRequest request){

        try{

            String uploadPath = request.getServletContext().getRealPath("/uploads/");
            File dir = new File(uploadPath);

            if(!dir.exists()){
                dir.mkdirs();
            }

            String fileName = file.getOriginalFilename();
            File saveFile = new File(uploadPath + File.separator + fileName);

            file.transferTo(saveFile);

            // 🔥 DATE + TIME ADD
            java.time.format.DateTimeFormatter formatter =
                    java.time.format.DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

            String dateTime = java.time.LocalDateTime.now().format(formatter);

            Quotation q = new Quotation();
            q.setProjectId(projectId);
            q.setFileName(fileName);
            q.setAmount(amount);
            q.setUploadDate(dateTime); // ✅ ADD THIS

            quotationDAO.saveQuotation(q);

        }catch(Exception e){
            e.printStackTrace();
        }

        return "redirect:/quotation?projectId="+projectId;
    }


    @GetMapping("/deleteQuotation")
    public String deleteQuotation(
            @RequestParam("id") int id,
            @RequestParam("projectId") int projectId){

        quotationDAO.deleteQuotation(id);

        return "redirect:/quotation?projectId="+projectId;
    }

}