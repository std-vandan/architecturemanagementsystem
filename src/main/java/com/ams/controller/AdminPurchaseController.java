package com.ams.controller;

import com.ams.dao.ProjectDAO;
import com.ams.dao.PurchaseDAO;
import com.ams.model.Project;
import com.ams.model.Purchase;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@Controller
public class AdminPurchaseController {

    @Autowired
    private ProjectDAO projectDAO;

    @Autowired
    private PurchaseDAO purchaseDAO;

    // SHOW PAGE
    @GetMapping("/admin/purchase")
    public String getPurchase(Model model){

        List<Project> projects = projectDAO.getAllProjects();

        List<Purchase> allPurchases = new ArrayList<>();

        // 🔥 collect all purchase files
        for(Project p : projects){
            List<Purchase> files = purchaseDAO.getFiles(p.getId());

            for(Purchase pur : files){
                pur.setProjectName(p.getProjectName());
                pur.setClient(p.getClient());
                pur.setArchitectPhone(p.getArchitectPhone());
                pur.setAssignedTo(p.getManager());
                pur.setStartDate(p.getStartDate());
                pur.setEndDate(p.getEndDate());

                allPurchases.add(pur);
            }
        }

        model.addAttribute("purchases", allPurchases);

        return "admin/purchase";
    }

    // DELETE
    @GetMapping("/admin/deletePurchase")
    public String deletePurchase(@RequestParam("id") int id,
    		@RequestParam("projectId") int projectId){

        purchaseDAO.deleteFile(id);

        return "redirect:/admin/purchase";
    }
}