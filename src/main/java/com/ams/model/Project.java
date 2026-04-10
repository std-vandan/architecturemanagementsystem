package com.ams.model;
import java.util.List;


public class Project {

    private int id;
    private String projectName;
    private String manager;
    private String client;
    private String startDate;
    private String endDate;
    private String status;

    // Architect Fields
    private String architectName;
    private String companyName;
    private String architectPhone;
    private String architectEmail;

    // Installation Fields
    private String installationStartDate;
    private String installationEndDate;
    private String installationStatus;

    // Installer Fields
    private String installerName;
    private String installerCompany;
    private String installerPhone;
    private String installerEmail;
    private List<Installation> files;
    private String clientEmail;
    
    

    public Project() {
    }

    public Project(int id, String projectName, String manager,
                   String client, String startDate, String endDate,
                   String status, String architectName,
                   String companyName, String architectPhone,
                   String architectEmail,
                   String installationStartDate,
                   String installationEndDate,
                   String installationStatus,
                   String installerName,
                   String installerCompany,
                   String installerPhone,
                   String installerEmail,
                   String clientEmail) {

        this.id = id;
        this.projectName = projectName;
        this.manager = manager;
        this.client = client;
        this.startDate = startDate;
        this.endDate = endDate;
        this.status = status;
        this.architectName = architectName;
        this.companyName = companyName;
        this.architectPhone = architectPhone;
        this.architectEmail = architectEmail;

        this.installationStartDate = installationStartDate;
        this.installationEndDate = installationEndDate;
        this.installationStatus = installationStatus;

        this.installerName = installerName;
        this.installerCompany = installerCompany;
        this.installerPhone = installerPhone;
        this.installerEmail = installerEmail;
        this.clientEmail=clientEmail;
    }

    // ID
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    // Project Name
    public String getProjectName() {
        return projectName;
    }

    public void setProjectName(String projectName) {
        this.projectName = projectName;
    }

    // Manager
    public String getManager() {
        return manager;
    }

    public void setManager(String manager) {
        this.manager = manager;
    }

    // Client
    public String getClient() {
        return client;
    }

    public void setClient(String client) {
        this.client = client;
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

    // Status
    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    // Architect Name
    public String getArchitectName() {
        return architectName;
    }

    public void setArchitectName(String architectName) {
        this.architectName = architectName;
    }

    // Company Name
    public String getCompanyName() {
        return companyName;
    }

    public void setCompanyName(String companyName) {
        this.companyName = companyName;
    }

    // Architect Phone
    public String getArchitectPhone() {
        return architectPhone;
    }

    public void setArchitectPhone(String architectPhone) {
        this.architectPhone = architectPhone;
    }

    // Architect Email
    public String getArchitectEmail() {
        return architectEmail;
    }

    public void setArchitectEmail(String architectEmail) {
        this.architectEmail = architectEmail;
    }

    // Installation Start Date
    public String getInstallationStartDate() {
        return installationStartDate;
    }

    public void setInstallationStartDate(String installationStartDate) {
        this.installationStartDate = installationStartDate;
    }

    // Installation End Date
    public String getInstallationEndDate() {
        return installationEndDate;
    }

    public void setInstallationEndDate(String installationEndDate) {
        this.installationEndDate = installationEndDate;
    }

    // Installation Status
    public String getInstallationStatus() {
        return installationStatus;
    }

    public void setInstallationStatus(String installationStatus) {
        this.installationStatus = installationStatus;
    }

    // Installer Name
    public String getInstallerName() {
        return installerName;
    }

    public void setInstallerName(String installerName) {
        this.installerName = installerName;
    }

    // Installer Company
    public String getInstallerCompany() {
        return installerCompany;
    }

    public void setInstallerCompany(String installerCompany) {
        this.installerCompany = installerCompany;
    }

    // Installer Phone
    public String getInstallerPhone() {
        return installerPhone;
    }

    public void setInstallerPhone(String installerPhone) {
        this.installerPhone = installerPhone;
    }

    // Installer Email
    public String getInstallerEmail() {
        return installerEmail;
    }

    public void setInstallerEmail(String installerEmail) {
        this.installerEmail = installerEmail;
    }
    public List<Installation> getFiles() {
        return files;
    }

    public void setFiles(List<Installation> files) {
        this.files = files;
    }
    public String getClientEmail() {
        return clientEmail;
    }

    public void setClientEmail(String clientEmail) {
        this.clientEmail = clientEmail;
    }
    


}