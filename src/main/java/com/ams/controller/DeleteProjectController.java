package com.ams.controller;

import com.ams.dao.ProjectDAO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class DeleteProjectController {

    @Autowired
    private ProjectDAO projectDAO;

    @GetMapping("/execute-delete-project")
    public String deleteProject(@RequestParam("id") int id,
                               @RequestParam(value="from", required=false) String from) {

        // ✅ DELETE FROM DATABASE
        projectDAO.deleteProject(id);

        // ✅ REDIRECT BASED ON SOURCE
        if("admin".equals(from)){
            return "redirect:/admin-dashboard";
        } else {
            return "redirect:/dashboard";
        }
    }
}