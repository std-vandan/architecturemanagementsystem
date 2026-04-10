package com.ams.model;

public class Payment {

    private int id;
    private int projectId;
    private String clientName;
    private double amount;
    private String paymentType;
    private String fileName;   // ADD THIS
    private String paymentDate;
    private String projectName;
    private String architectName;
    private String startDate;
    private String endDate;

    public Payment(){}

    public int getId(){
        return id;
    }

    public void setId(int id){
        this.id=id;
    }

    public int getProjectId(){
        return projectId;
    }

    public void setProjectId(int projectId){
        this.projectId=projectId;
    }

    public String getClientName(){
        return clientName;
    }

    public void setClientName(String clientName){
        this.clientName=clientName;
    }

    public double getAmount(){
        return amount;
    }

    public void setAmount(double amount){
        this.amount=amount;
    }

    public String getPaymentType(){
        return paymentType;
    }

    public void setPaymentType(String paymentType){
        this.paymentType=paymentType;
    }

    // FILE NAME
    public String getFileName(){
        return fileName;
    }

    public void setFileName(String fileName){
        this.fileName=fileName;
    }
    
    public String getPaymentDate() {
        return paymentDate;
    }

    public void setPaymentDate(String paymentDate) {
        this.paymentDate = paymentDate;
    }
 // Project Name
    public String getProjectName() {
        return projectName;
    }

    public void setProjectName(String projectName) {
        this.projectName = projectName;
    }

    // Architect Name
    public String getArchitectName() {
        return architectName;
    }

    public void setArchitectName(String architectName) {
        this.architectName = architectName;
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