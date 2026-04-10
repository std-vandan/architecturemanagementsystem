package com.ams.controller;

import com.ams.dao.ProjectDAO;
import com.ams.dao.InstallationDAO;
import com.ams.model.Project;
import com.ams.model.Installation;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;



import java.util.List;


@Controller
public class AdminInstallationController {

    @Autowired
    private ProjectDAO projectDAO;

    @Autowired
    private InstallationDAO installationDAO;

    // 🔥 LOAD PAGE
    @GetMapping("/admin/installation")
    public String loadPage(Model model){

        List<Project> projects = projectDAO.getAllProjects();

        // 🔥 map project → files
        for(Project p : projects){
            List<Installation> files = installationDAO.getByProjectId(p.getId());
            p.setFiles(files); // important
        }

        model.addAttribute("projects", projects);

        return "admin/installation";
    }
    // 🔥 DELETE PROJECT + FILES
    @GetMapping("/admin/deleteInstallation")
    public String deleteInstallation(@RequestParam("id") int id,
                                    @RequestParam("projectId") int projectId){

        installationDAO.deleteById(id); // delete file only

        return "redirect:/admin/installation"; // reload fresh data
    }


}