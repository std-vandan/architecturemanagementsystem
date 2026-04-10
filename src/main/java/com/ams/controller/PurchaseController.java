package com.ams.controller;

import com.ams.dao.ProjectDAO;
import com.ams.dao.PurchaseDAO;
import com.ams.model.Project;
import com.ams.model.Purchase;

import java.io.File;
import java.util.List;

import jakarta.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

@Controller
public class PurchaseController {

    @Autowired
    private ProjectDAO projectDAO;

    @Autowired
    private PurchaseDAO purchaseDAO;

    // ✅ LOAD PAGE
    @GetMapping("/purchase")
    public String purchasePage(
            @RequestParam(value = "projectId", required = false) Integer projectId,
            Model model) {

        List<Project> projects = projectDAO.getAllProjects();
        model.addAttribute("projects", projects);

        if (projectId != null) {

            System.out.println("SELECTED PROJECT ID = " + projectId); // DEBUG

            Project project = projectDAO.getProjectById(projectId);
            model.addAttribute("project", project);

            List<Purchase> files = purchaseDAO.getFiles(projectId);

            System.out.println("FILES SIZE = " + (files != null ? files.size() : 0)); // DEBUG

            model.addAttribute("files", files);
            model.addAttribute("selectedProjectId", projectId);
        }

        return "purchase";
    }

    // ✅ UPLOAD FILE
    @PostMapping("/uploadPurchase")
    public String uploadPurchase(
            @RequestParam(value = "projectId", required = false) Integer projectId,
            @RequestParam("file") MultipartFile file,
            HttpServletRequest request) {

        try {

            // 🔥 VALIDATION
            if (projectId == null || file.isEmpty()) {
                return "redirect:/purchase?error=SelectProject";
            }

            String uploadPath = request.getServletContext().getRealPath("/uploads/");
            File dir = new File(uploadPath);

            if (!dir.exists()) {
                dir.mkdirs();
            }

            String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();

            File saveFile = new File(uploadPath + File.separator + fileName);
            file.transferTo(saveFile);

            String dateTime = java.time.LocalDateTime.now()
                    .format(java.time.format.DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));

            Purchase p = new Purchase();
            p.setProjectId(projectId);
            p.setFileName(fileName);
            p.setUploadDate(dateTime);

            purchaseDAO.savePurchase(p);

        } catch (Exception e) {
            e.printStackTrace();
        }

        return "redirect:/purchase?projectId=" + projectId;
    }

    // ✅ DELETE
    @GetMapping("/deletePurchase")
    public String deletePurchase(
            @RequestParam("id") int id,
            @RequestParam("projectId") int projectId) {

        purchaseDAO.deleteFile(id);
        return "redirect:/purchase?projectId=" + projectId;
    }
}