package com.example.ccstudent;

import android.os.Bundle;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Spinner;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.LinearLayoutManager;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class JobActivity extends AppCompatActivity {

    RecyclerView jobRecyclerView;
    JobAdapter jobAdapter;
    ConnectionClass connectionClass;
    List<Job> jobList = new ArrayList<>();
    Spinner spinnerCategory;
    List<String> categoryNames = new ArrayList<>();
    List<Integer> categoryIds = new ArrayList<>();

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_job);

        jobRecyclerView = findViewById(R.id.rv_jobs);
        jobRecyclerView.setLayoutManager(new LinearLayoutManager(this));
        spinnerCategory = findViewById(R.id.spinner_category);
        
        connectionClass = new ConnectionClass();

        loadCategories();
        
        spinnerCategory.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            @Override
            public void onItemSelected(AdapterView<?> parent, View view, int position, long id) {
                int selectedCatId = categoryIds.get(position);
                loadJobs(selectedCatId);
            }

            @Override
            public void onNothingSelected(AdapterView<?> parent) {}
        });
    }

    private void loadCategories() {
        try {
            Connection con = connectionClass.CONN();
            if (con != null) {
                String query = "SELECT CategoryID, CategoryName FROM Categories WHERE Type='Job' ORDER BY CategoryName";
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery(query);

                categoryNames.clear();
                categoryIds.clear();
                
                categoryNames.add("All Categories");
                categoryIds.add(0);

                while (rs.next()) {
                    categoryNames.add(rs.getString("CategoryName"));
                    categoryIds.add(rs.getInt("CategoryID"));
                }

                ArrayAdapter<String> adapter = new ArrayAdapter<>(this, android.R.layout.simple_spinner_item, categoryNames);
                adapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
                spinnerCategory.setAdapter(adapter);
            }
        } catch (Exception ex) {
            Toast.makeText(this, "Error loading categories: " + ex.getMessage(), Toast.LENGTH_SHORT).show();
        }
    }

    private void loadJobs(int categoryId) {
        try {
            Connection con = connectionClass.CONN();
            if (con == null) {
                Toast.makeText(this, "Connection failed", Toast.LENGTH_SHORT).show();
            } else {
                // Corrected query based on provided schema
                String query = "SELECT j.JobTitle, j.Description, j.Requirements, " +
                             "o.Name as OrgName, o.Address as OrgAddress, " +
                             "o.Email as OrgEmail, o.Phone as OrgPhone, " +
                             "c.CategoryName FROM Jobs j " +
                             "JOIN Organizations o ON j.OrgID = o.OrgID " +
                             "LEFT JOIN Categories c ON j.CategoryID = c.CategoryID " +
                             "WHERE 1=1";
                
                if (categoryId > 0) {
                    query += " AND j.CategoryID = " + categoryId;
                }
                
                query += " ORDER BY j.PostDate DESC";
                
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery(query);

                jobList.clear();
                while (rs.next()) {
                    String title = rs.getString("JobTitle");
                    String orgName = rs.getString("OrgName");
                    String category = rs.getString("CategoryName") != null ? rs.getString("CategoryName") : "Uncategorized";
                    
                    // User said: "job type is coming on job description"
                    // So we map j.Description to jobType and j.Requirements to the description field
                    String jobType = rs.getString("Description"); 
                    String description = rs.getString("Requirements");
                    
                    String orgAddress = rs.getString("OrgAddress");
                    String orgEmail = rs.getString("OrgEmail");
                    String orgPhone = rs.getString("OrgPhone");

                    // Passing values according to the Job constructor
                    // Job(title, organization, description, category, jobType, ...)
                    Job job = new Job(
                        title, 
                        orgName, 
                        description != null ? description : "", 
                        category,
                        jobType != null ? jobType : "Not specified",
                        "", // Salary not in schema
                        "", // Location not in schema
                        "", // Org Description not in schema
                        orgAddress != null ? orgAddress : "",
                        orgEmail != null ? orgEmail : "",
                        orgPhone != null ? orgPhone : ""
                    );
                    jobList.add(job);
                }

                jobAdapter = new JobAdapter(jobList);
                jobRecyclerView.setAdapter(jobAdapter);
            }
        } catch (Exception ex) {
            Toast.makeText(this, "Error: " + ex.getMessage(), Toast.LENGTH_SHORT).show();
        }
    }


    // Helper method to safely get string from result set
    private String getSafeString(ResultSet rs, String columnName) {
        try {
            String val = rs.getString(columnName);
            return val != null ? val : "";
        } catch (Exception e) {
            return "";
        }
    }
}

