package com.example.ccstudent;

public class Job {
    private String title;
    private String organization;
    private String description;
    private String category;
    private String jobType;
    private String salary;
    private String location;
    private String orgDescription;
    private String orgAddress;
    private String orgEmail;
    private String orgPhone;

    public Job(String title, String organization, String description, String category, 
               String jobType, String salary, String location, String orgDescription, 
               String orgAddress, String orgEmail, String orgPhone) {
        this.title = title;
        this.organization = organization;
        this.description = description;
        this.category = category;
        this.jobType = jobType;
        this.salary = salary;
        this.location = location;
        this.orgDescription = orgDescription;
        this.orgAddress = orgAddress;
        this.orgEmail = orgEmail;
        this.orgPhone = orgPhone;
    }

    public String getTitle() { return title; }
    public String getOrganization() { return organization; }
    public String getDescription() { return description; }
    public String getCategory() { return category; }
    public String getJobType() { return jobType; }
    public String getSalary() { return salary; }
    public String getLocation() { return location; }
    public String getOrgDescription() { return orgDescription; }
    public String getOrgAddress() { return orgAddress; }
    public String getOrgEmail() { return orgEmail; }
    public String getOrgPhone() { return orgPhone; }
}

