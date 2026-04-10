package com.ams.controller;

import com.ams.dao.PaymentDAO;
import com.ams.dao.ProjectDAO;
import com.ams.model.Payment;
import com.ams.model.Project;

import jakarta.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.util.List;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@Controller
public class PaymentController {

    @Autowired
    private ProjectDAO projectDAO;

    @Autowired
    private PaymentDAO paymentDAO;


    @GetMapping("/payment")
    public String paymentPage(
            @RequestParam(value="projectId",required=false) Integer projectId,
            Model model){

        List<Project> projects = projectDAO.getAllProjects();
        model.addAttribute("projects",projects);

        if(projectId!=null){

            Project project = projectDAO.getProjectById(projectId);
            model.addAttribute("project",project);

            List<Payment> payments = paymentDAO.getPayments(projectId);
            model.addAttribute("payments",payments);

            model.addAttribute("selectedProjectId",projectId);
        }

        return "payment";
    }


    @PostMapping("/saveCashPayment")
    public String saveCashPayment(
            @RequestParam("projectId") int projectId,
            @RequestParam("clientName") String clientName,
            @RequestParam("amount") double amount) {

        // ✅ datetime
        java.time.format.DateTimeFormatter formatter =
                java.time.format.DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

        String dateTime = java.time.LocalDateTime.now().format(formatter);

        Payment p = new Payment();

        p.setProjectId(projectId);
        p.setClientName(clientName);
        p.setAmount(amount);
        p.setPaymentType("cash");
        p.setPaymentDate(dateTime); // 🔥

        paymentDAO.savePayment(p);

        return "redirect:/payment?projectId=" + projectId + "&tab=cash";
    }

    @PostMapping("/uploadPaymentProof")
    public String uploadPaymentProof(
            @RequestParam("projectId") int projectId,
            @RequestParam("paymentType") String paymentType,
            @RequestParam(value="clientName", required=false) String clientName,
            @RequestParam("files") MultipartFile[] files,
            HttpServletRequest request){

        String uploadPath = request.getServletContext().getRealPath("/uploads/");
        File dir = new File(uploadPath);

        if(!dir.exists()){
            dir.mkdirs();
        }

        java.time.format.DateTimeFormatter formatter =
                java.time.format.DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

        for(MultipartFile file : files){

            if(!file.isEmpty()){

                try{

                    String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();

                    File saveFile = new File(uploadPath + File.separator + fileName);
                    file.transferTo(saveFile);

                    String dateTime = java.time.LocalDateTime.now().format(formatter);

                    Payment p = new Payment();

                    p.setProjectId(projectId);
                    p.setClientName(clientName);
                    p.setFileName(fileName);
                    p.setPaymentType(paymentType);
                    p.setPaymentDate(dateTime); // 🔥

                    paymentDAO.savePaymentProof(p);

                }catch(Exception e){
                    e.printStackTrace();
                }
            }
        }

        return "redirect:/payment?projectId=" + projectId + "&tab=" + paymentType;
    }


    @GetMapping("/deletePayment")
    public String deletePayment(
            @RequestParam("id") int id,
            @RequestParam("projectId") int projectId){

        paymentDAO.deletePayment(id);

        return "redirect:/payment?projectId=" + projectId + "&tab=" + projectId;
    }

}