package com.ams.model;

public class Quotation {

    private int id;
    private int projectId;
    private String fileName;
    private double amount;
    private String uploadDate;
    private String projectName; 
    private String client; 
    private String architectPhone;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getProjectId() {
        return projectId;
    }

    public void setProjectId(int projectId) {
        this.projectId = projectId;
    }

    public String getFileName() {
        return fileName;
    }

    public void setFileName(String fileName) {
        this.fileName = fileName;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }
    
    public String getUploadDate() {
        return uploadDate;
    }
    public void setUploadDate(String uploadDate) {
        this.uploadDate = uploadDate;
    }
 // Project Name
    public String getProjectName() {
        return projectName;
    }

    public void setProjectName(String projectName) {
        this.projectName = projectName;
    }

    // Client
    public String getClient() {
        return client;
    }

    public void setClient(String client) {
        this.client = client;
    }

    // Architect Phone
    public String getArchitectPhone() {
        return architectPhone;
    }

    public void setArchitectPhone(String architectPhone) {
        this.architectPhone = architectPhone;
    }
}