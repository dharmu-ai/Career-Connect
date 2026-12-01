package com.example.ccstudent;

import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

public class ProfileActivity extends AppCompatActivity {

    EditText name, email, phone, address, course, password;
    Button update;
    ConnectionClass connectionClass;
    int studentId;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_profile);

        name = findViewById(R.id.et_profile_name);
        email = findViewById(R.id.et_profile_email);
        phone = findViewById(R.id.et_profile_phone);
        address = findViewById(R.id.et_profile_address);
        course = findViewById(R.id.et_profile_course);
        password = findViewById(R.id.et_profile_password);
        update = findViewById(R.id.btn_update);

        connectionClass = new ConnectionClass();
        
        SharedPreferences prefs = getSharedPreferences("UserPrefs", MODE_PRIVATE);
        studentId = prefs.getInt("StudentID", 0);

        loadProfile();

        update.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                updateProfile();
            }
        });
    }

    private void loadProfile() {
        try {
            Connection con = connectionClass.CONN();
            if (con != null) {
                String query = "SELECT * FROM Students WHERE StudentID=" + studentId;
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery(query);
                if (rs.next()) {
                    name.setText(rs.getString("Name"));
                    email.setText(rs.getString("Email"));
                    phone.setText(rs.getString("Phone"));
                    address.setText(rs.getString("Address"));
                    course.setText(rs.getString("Course"));
                    password.setText(rs.getString("Password"));
                }
            }
        } catch (Exception ex) {
            Toast.makeText(this, "Error loading profile: " + ex.getMessage(), Toast.LENGTH_SHORT).show();
        }
    }

    private void updateProfile() {
        String nm = name.getText().toString();
        String ph = phone.getText().toString();
        String addr = address.getText().toString();
        String crs = course.getText().toString();
        String pass = password.getText().toString();
        
        if (pass.isEmpty()) {
            Toast.makeText(this, "Password cannot be empty!", Toast.LENGTH_SHORT).show();
            return;
        }

        try {
            Connection con = connectionClass.CONN();
            if (con != null) {
                String query = "UPDATE Students SET Name='" + nm + "', Phone='" + ph + "', Address='" + addr + "', Course='" + crs + "', Password='" + pass + "' WHERE StudentID=" + studentId;
                Statement stmt = con.createStatement();
                stmt.executeUpdate(query);
                Toast.makeText(this, "Profile updated successfully", Toast.LENGTH_SHORT).show();
                
                // Update cached name in preferences if changed
                SharedPreferences.Editor editor = getSharedPreferences("UserPrefs", MODE_PRIVATE).edit();
                editor.putString("Name", nm);
                editor.apply();
            }
        } catch (Exception ex) {
            Toast.makeText(this, "Error updating profile: " + ex.getMessage(), Toast.LENGTH_SHORT).show();
        }
    }
}
