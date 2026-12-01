package com.example.ccstudent;

import android.os.Bundle;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.LinearLayoutManager;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class StudyMaterialActivity extends AppCompatActivity {

    RecyclerView materialRecyclerView;
    StudyMaterialAdapter materialAdapter;
    ConnectionClass connectionClass;
    List<StudyMaterial> studyMaterialList = new ArrayList<>();

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_study_material);

        materialRecyclerView = findViewById(R.id.rv_materials);
        materialRecyclerView.setLayoutManager(new LinearLayoutManager(this));
        connectionClass = new ConnectionClass();

        loadMaterials();
    }

    private void loadMaterials() {
        try {
            Connection con = connectionClass.CONN();
            if (con == null) {
                Toast.makeText(this, "Connection failed", Toast.LENGTH_SHORT).show();
            } else {
                String query = "SELECT MaterialID, Title, Description, FileName FROM StudyMaterials ORDER BY UploadDate DESC";
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery(query);

                studyMaterialList.clear();
                while (rs.next()) {
                    StudyMaterial material = new StudyMaterial(
                        rs.getInt("MaterialID"),
                        rs.getString("Title"),
                        rs.getString("Description"),
                        rs.getString("FileName")
                    );
                    studyMaterialList.add(material);
                }

                materialAdapter = new StudyMaterialAdapter(studyMaterialList);
                materialRecyclerView.setAdapter(materialAdapter);
            }
        } catch (Exception ex) {
            Toast.makeText(this, "Error: " + ex.getMessage(), Toast.LENGTH_SHORT).show();
        }
    }
}
