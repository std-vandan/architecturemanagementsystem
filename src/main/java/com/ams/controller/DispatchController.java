package com.ams.controller;

import com.ams.dao.DispatchDAO;
import com.ams.dao.ProjectDAO;
import com.ams.model.Dispatch;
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
public class DispatchController {

    @Autowired
    private ProjectDAO projectDAO;

    @Autowired
    private DispatchDAO dispatchDAO;

    @GetMapping("/dispatch")
    public String dispatchPage(
            @RequestParam(value="projectId",required=false) Integer projectId,
            Model model){

        List<Project> projects = projectDAO.getAllProjects();
        model.addAttribute("projects",projects);

        if(projectId!=null){

            Project project = projectDAO.getProjectById(projectId);
            model.addAttribute("project",project);

            List<Dispatch> files = dispatchDAO.getFiles(projectId);
            model.addAttribute("files",files);

            model.addAttribute("selectedProjectId",projectId);
        }

        return "dispatch";
    }


    @PostMapping("/uploadDispatch")
    public String uploadDispatch(
            @RequestParam("projectId") int projectId,
            @RequestParam("files") MultipartFile[] files,
            @RequestParam("freight") double freight,
            HttpServletRequest request){

        try{

            String uploadPath = request.getServletContext().getRealPath("/uploads/");
            File dir = new File(uploadPath);

            if(!dir.exists()){
                dir.mkdirs();
            }

            // ✅ DateTime formatter
            java.time.format.DateTimeFormatter formatter =
                    java.time.format.DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

            for(MultipartFile file : files){

                if(!file.isEmpty()){

                    String originalName = file.getOriginalFilename();
                    String fileName = System.currentTimeMillis() + "_" + originalName;

                    File saveFile = new File(uploadPath + File.separator + fileName);
                    file.transferTo(saveFile);

                    // ✅ Date + Time generate
                    String dateTime = java.time.LocalDateTime.now().format(formatter);

                    Dispatch d = new Dispatch();

                    d.setProjectId(projectId);
                    d.setFileName(fileName);
                    d.setFreight(freight);
                    d.setUploadDate(dateTime); // 🔥 MAIN LINE

                    dispatchDAO.saveDispatch(d);
                }
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return "redirect:/dispatch?projectId=" + projectId;
    }


    @GetMapping("/deleteDispatch")
    public String deleteDispatch(
            @RequestParam("id") int id,
            @RequestParam("projectId") int projectId) {

    	dispatchDAO.deleteDispatch(id);

        return "redirect:/dispatch?projectId=" + projectId;
    }
}