package com.ams.controller;

import com.ams.dao.ProjectDAO;
import com.ams.dao.DispatchDAO;
import com.ams.model.Project;
import com.ams.model.Dispatch;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@Controller
public class AdminDispatchController {

    @Autowired
    private ProjectDAO projectDAO;

    @Autowired
    private DispatchDAO dispatchDAO;

    @GetMapping("/admin/dispatch")
    public String getAllDispatch(Model model){

        List<Project> projects = projectDAO.getAllProjects();

        List<Dispatch> finalList = new ArrayList<>();

        for(Project p : projects){

            List<Dispatch> dispatchList = dispatchDAO.getFiles(p.getId());

            if(dispatchList != null){

                for(Dispatch d : dispatchList){

                    // attach project data
                    d.setProjectName(p.getProjectName());
                    d.setClient(p.getClient());
                    d.setArchitectPhone(p.getArchitectPhone());
                    d.setArchitectName(p.getArchitectName());
                    d.setAssignedTo(p.getManager());
                    d.setStartDate(p.getStartDate());
                    d.setEndDate(p.getEndDate());

                    finalList.add(d);
                }
            }
        }

        System.out.println("TOTAL DISPATCH: " + finalList.size()); // DEBUG

        model.addAttribute("dispatchList", finalList);

        return "admin/dispatch";
    }

    // DELETE
    @GetMapping("/admin/deleteDispatch")
    public String deleteDispatch(@RequestParam("id") int id){

        dispatchDAO.deleteDispatch(id);

        return "redirect:/admin/dispatch";
    }
}