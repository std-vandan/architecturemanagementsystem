package com.ams.controller;

import com.ams.dao.ProjectDAO;
import com.ams.dao.PaymentDAO;
import com.ams.model.Project;
import com.ams.model.Payment;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@Controller
public class AdminPaymentController {

    @Autowired
    private ProjectDAO projectDAO;

    @Autowired
    private PaymentDAO paymentDAO;

    @GetMapping("/admin/payment")
    public String getAllPayments(Model model){

        List<Project> projects = projectDAO.getAllProjects();
        List<Payment> finalList = new ArrayList<>();

        for(Project p : projects){

            List<Payment> payments = paymentDAO.getPayments(p.getId());

            for(Payment pay : payments){

                // 🔥 attach project data
                pay.setProjectName(p.getProjectName());
                pay.setClientName(p.getClient());
                pay.setArchitectName(p.getArchitectName());
                pay.setStartDate(p.getStartDate());
                pay.setEndDate(p.getEndDate());

                finalList.add(pay);
            }
        }

        model.addAttribute("paymentList", finalList);

        return "admin/payment";
    }

    // DELETE
    @GetMapping("/admin/deletePayment")
    public String deletePayment(@RequestParam("id") int id,
    		@RequestParam("projectId") int projectId){

        paymentDAO.deletePayment(id);

        return "redirect:/admin/payment";
    }
}