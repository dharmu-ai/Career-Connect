package com.example.ccstudent;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;
import com.google.android.material.card.MaterialCardView;
import androidx.appcompat.app.AppCompatActivity;

public class MainActivity extends AppCompatActivity {

    TextView welcome;
    MaterialCardView viewJobs, viewMaterials, profile, logout;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        welcome = findViewById(R.id.tv_welcome);
        viewJobs = findViewById(R.id.btn_view_jobs);
        viewMaterials = findViewById(R.id.btn_view_materials);
        profile = findViewById(R.id.btn_profile);
        logout = findViewById(R.id.btn_logout);

        String name = getSharedPreferences("UserPrefs", MODE_PRIVATE).getString("Name", "Student");
        welcome.setText("Welcome, " + name);

        viewJobs.setOnClickListener(v -> startActivity(new Intent(MainActivity.this, JobActivity.class)));
        viewMaterials.setOnClickListener(v -> startActivity(new Intent(MainActivity.this, StudyMaterialActivity.class)));
        profile.setOnClickListener(v -> startActivity(new Intent(MainActivity.this, ProfileActivity.class)));
        
        logout.setOnClickListener(v -> {
            getSharedPreferences("UserPrefs", MODE_PRIVATE).edit().clear().apply();
            startActivity(new Intent(MainActivity.this, LoginActivity.class));
            finish();
        });
    }
}