package com.ams.controller;

import com.ams.dao.QuotationDAO;
import com.ams.dao.ProjectDAO;
import com.ams.model.Quotation;
import com.ams.model.Project;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.HashMap;

@Controller
public class AdminQuotationController {

    @Autowired
    private QuotationDAO quotationDAO;

    @Autowired
    private ProjectDAO projectDAO;

    // SHOW ALL
    @GetMapping("/admin/quotations")
    public String getAllQuotations(Model model){

        List<Quotation> quotations = quotationDAO.getAllQuotations();
        List<Project> projects = projectDAO.getAllProjects();

        // Map projectId → Project
        Map<Integer, Project> projectMap = new HashMap<>();

        for(Project p : projects){
            projectMap.put(p.getId(), p);
        }

        // Attach project data into quotation
        for(Quotation q : quotations){

            Project p = projectMap.get(q.getProjectId());

            if(p != null){
                q.setProjectName(p.getProjectName());
                q.setClient(p.getClient());
                q.setArchitectPhone(p.getArchitectPhone());
            }
        }

        model.addAttribute("quotations", quotations);

        return "admin/quotation";
    }

    // DELETE
    @GetMapping("/admin/deleteQuotation")
    public String deleteQuotation(@RequestParam("id") int id,
                                  @RequestParam("projectId") int projectId){

        quotationDAO.deleteQuotation(id);

        return "redirect:/admin/quotations";
    }
}