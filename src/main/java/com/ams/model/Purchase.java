package com.ams.model;

public class Purchase {

    private int id;
    private int projectId;
    private String fileName;
    private int batchId;
    private String uploadDate;
    private String projectName;
    private String client;
    private String architectPhone;
    private String assignedTo;
    private String startDate;
    private String endDate;

    public Purchase(){}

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

    public int getBatchId() {
        return batchId;
    }

    public void setBatchId(int batchId) {
        this.batchId = batchId;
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

    // Assigned To
    public String getAssignedTo() {
        return assignedTo;
    }

    public void setAssignedTo(String assignedTo) {
        this.assignedTo = assignedTo;
    }

    // Start Date
    public String getStartDate() {
        return startDate;
    }

    public void setStartDate(String startDate) {
        this.startDate = startDate;
    }

    // End Date
    public String getEndDate() {
        return endDate;
    }

    public void setEndDate(String endDate) {
        this.endDate = endDate;
    }
}