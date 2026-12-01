package com.example.ccstudent;

public class StudyMaterial {
    private int id;
    private String title;
    private String description;
    private String fileName;

    public StudyMaterial(int id, String title, String description, String fileName) {
        this.id = id;
        this.title = title;
        this.description = description;
        this.fileName = fileName;
    }

    public int getId() { return id; }
    public String getTitle() { return title; }
    public String getDescription() { return description; }
    public String getFileName() { return fileName; }
}
