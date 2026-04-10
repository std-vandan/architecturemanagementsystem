package com.ams.service;

import com.ams.model.Project;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

@Service
public class EmailServiceImpl implements EmailService {

    @Autowired
    private JavaMailSender mailSender;

    // ✅ PROJECT CREATED EMAIL
    @Override
    public void sendProjectEmail(String to, Project project) {

        try {
            SimpleMailMessage message = new SimpleMailMessage();

            message.setTo(to);
            message.setSubject("Project Created Successfully");

            message.setText(
                "Hello,\n\n" +
                "Your project has been successfully created in our system. Below are the details:\n\n" +

                "--------------------------------------\n" +
                "Project Name : " + project.getProjectName() + "\n" +
                "Manager      : " + project.getManager() + "\n" +
                "Client Name  : " + project.getClient() + "\n" +
                "Start Date   : " + project.getStartDate() + "\n" +
                "End Date     : " + project.getEndDate() + "\n" +
                "Status       : " + project.getStatus() + "\n\n" +

                "Architect Name : " + project.getArchitectName() + "\n" +
                "Architect Email: " + project.getArchitectEmail() + "\n\n" +

                "Installer Name : " + project.getInstallerName() + "\n" +
                "Installer Email: " + project.getInstallerEmail() + "\n\n" +

                "Regards,\nAMS Team"
            );

            message.setFrom("YOUR_EMAIL@gmail.com");

            mailSender.send(message);

            System.out.println("✅ Project Email Sent");

        } catch (Exception e) {
            System.out.println("❌ Email Error: " + e.getMessage());
        }
    }

    // ✅ INSTALLATION COMPLETE EMAIL
    @Override
    public void sendInstallationCompleteEmail(String to, Project project) {

        try {
            SimpleMailMessage message = new SimpleMailMessage();

            message.setTo(to);
            message.setSubject("Project Installation Completed");

            message.setText(
                "Hello,\n\n" +
                "We are happy to inform you that your project installation has been successfully completed.\n\n" +

                "--------------------------------------\n" +
                "Project Name : " + project.getProjectName() + "\n" +
                "Manager      : " + project.getManager() + "\n" +
                "Client Name  : " + project.getClient() + "\n\n" +

                "--------------------------------------\n" +
                "Installation Status : " + project.getInstallationStatus() + "\n" +
                "Start Date          : " + project.getInstallationStartDate() + "\n" +
                "End Date            : " + project.getInstallationEndDate() + "\n\n" +

                "Installer Name : " + project.getInstallerName() + "\n" +
                "Company        : " + project.getInstallerCompany() + "\n\n" +

                "🎉 Your project has been completed successfully.\n\n" +

                "Thank you for choosing us!\n\n" +
                "Regards,\nAMS Team"
            );

            message.setFrom("vandanbhimani@gmail.com");

            mailSender.send(message);

            System.out.println("✅ Installation Email Sent");

        } catch (Exception e) {
            System.out.println("❌ Email Error: " + e.getMessage());
        }
    }
}