package com.ams.controller;

import com.ams.dao.ProjectDAO;
import com.ams.dao.MeasurementDAO;
import com.ams.model.Project;
import com.ams.model.Measurement;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@Controller
public class AdminMeasurementController {

    @Autowired
    private ProjectDAO projectDAO;

    @Autowired
    private MeasurementDAO measurementDAO;

    @GetMapping("/admin/Measurements")
    public String getAllMeasurements(Model model){

        List<Project> projects = projectDAO.getAllProjects();
        List<Measurement> allList = new ArrayList<>();

        for(Project p : projects){

            List<Measurement> files = measurementDAO.getFiles(p.getId());

            for(Measurement m : files){

                // 🔥 attach project data
                m.setProjectName(p.getProjectName());
                m.setClient(p.getClient());
                m.setArchitectPhone(p.getArchitectPhone());
                m.setArchitectName(p.getArchitectName());
                m.setStartDate(p.getStartDate());
                m.setEndDate(p.getEndDate());

                allList.add(m);
            }
        }

        model.addAttribute("measurements", allList);

        return "admin/measurement";
    }

    // DELETE
    @GetMapping("/admin/deleteMeasurement")
    public String deleteMeasurement(@RequestParam("id") int id,
    		@RequestParam("projectId") int projectId){

        measurementDAO.deleteFile(id);

        return "redirect:/admin/measurement";
    }
}