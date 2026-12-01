package com.example.ccstudent;

import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import java.sql.Connection;
import java.sql.Statement;

public class RegisterActivity extends AppCompatActivity {

    EditText name, email, phone, address, course, password;
    Button register;
    ConnectionClass connectionClass;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_register);

        name = findViewById(R.id.et_name);
        email = findViewById(R.id.et_email);
        phone = findViewById(R.id.et_phone);
        address = findViewById(R.id.et_address);
        course = findViewById(R.id.et_course);
        password = findViewById(R.id.et_password);
        register = findViewById(R.id.btn_register);

        connectionClass = new ConnectionClass();

        register.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                doRegister();
            }
        });
    }

    public void doRegister() {
        String nm = name.getText().toString();
        String em = email.getText().toString();
        String ph = phone.getText().toString();
        String addr = address.getText().toString();
        String crs = course.getText().toString();
        String pass = password.getText().toString();

        if (nm.isEmpty() || em.isEmpty() || pass.isEmpty()) {
            Toast.makeText(this, "Fields cannot be empty", Toast.LENGTH_SHORT).show();
            return;
        }

        try {
            Connection con = connectionClass.CONN();
            if (con == null) {
                Toast.makeText(this, "Check connection", Toast.LENGTH_SHORT).show();
            } else {
                String query = "INSERT INTO Students (Name, Email, Phone, Address, Course, Password) VALUES ('" + nm + "', '" + em + "', '" + ph + "', '" + addr + "', '" + crs + "', '" + pass + "')";
                Statement stmt = con.createStatement();
                stmt.executeUpdate(query);
                Toast.makeText(this, "Registration Successful", Toast.LENGTH_SHORT).show();
                finish();
            }
        } catch (Exception ex) {
            Toast.makeText(this, "Error: " + ex.getMessage(), Toast.LENGTH_SHORT).show();
        }
    }
}
