package com.example.ccstudent;

public class JobModel {
    public int id;
    public String title;
    public String org;
    public String desc;
    public String req;

    public JobModel(int id, String title, String org, String desc, String req) {
        this.id = id;
        this.title = title;
        this.org = org;
        this.desc = desc;
        this.req = req;
    }
}
