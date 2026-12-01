package com.example.ccstudent;

import android.content.Intent;
import android.net.Uri;
import android.os.Environment;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import android.widget.Toast;
import androidx.annotation.NonNull;
import androidx.core.content.FileProvider;
import androidx.recyclerview.widget.RecyclerView;
import java.io.File;
import java.io.FileOutputStream;
import java.util.List;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

public class StudyMaterialAdapter extends RecyclerView.Adapter<StudyMaterialAdapter.StudyViewHolder> {

    private List<StudyMaterial> materialList;
    private ConnectionClass connectionClass = new ConnectionClass();

    public StudyMaterialAdapter(List<StudyMaterial> materialList) {
        this.materialList = materialList;
    }

    @NonNull
    @Override
    public StudyViewHolder onCreateViewHolder(@NonNull ViewGroup parent, int viewType) {
        View view = LayoutInflater.from(parent.getContext()).inflate(R.layout.item_study, parent, false);
        return new StudyViewHolder(view);
    }

    @Override
    public void onBindViewHolder(@NonNull StudyViewHolder holder, int position) {
        StudyMaterial material = materialList.get(position);
        holder.tvTitle.setText(material.getTitle());
        holder.tvDesc.setText(material.getDescription());

        holder.btnPdf.setOnClickListener(v -> {
            Toast.makeText(v.getContext(), "Fetching file...", Toast.LENGTH_SHORT).show();
            
            // Run in background thread to avoid blocking UI
            new Thread(() -> {
                try {
                    Connection con = connectionClass.CONN();
                    if (con != null) {
                        String query = "SELECT FileData FROM StudyMaterials WHERE MaterialID = " + material.getId();
                        Statement stmt = con.createStatement();
                        ResultSet rs = stmt.executeQuery(query);

                        if (rs.next()) {
                            byte[] fileData = rs.getBytes("FileData");
                            
                            // Back to UI thread to handle the file
                            holder.itemView.post(() -> {
                                try {
                                    File cacheDir = v.getContext().getCacheDir();
                                    File tempFile = new File(cacheDir, material.getFileName() != null ? material.getFileName() : "temp_material.pdf");
                                    
                                    FileOutputStream fos = new FileOutputStream(tempFile);
                                    fos.write(fileData);
                                    fos.close();

                                    Uri contentUri = FileProvider.getUriForFile(v.getContext(), 
                                        v.getContext().getPackageName() + ".fileprovider", tempFile);

                                    Intent intent = new Intent(Intent.ACTION_VIEW);
                                    intent.setDataAndType(contentUri, "application/pdf");
                                    intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                                    intent.addFlags(Intent.FLAG_ACTIVITY_NO_HISTORY);
                                    
                                    v.getContext().startActivity(Intent.createChooser(intent, "Open PDF"));
                                } catch (Exception e) {
                                    Toast.makeText(v.getContext(), "Error saving file: " + e.getMessage(), Toast.LENGTH_SHORT).show();
                                }
                            });
                        } else {
                            holder.itemView.post(() -> Toast.makeText(v.getContext(), "File not found in database", Toast.LENGTH_SHORT).show());
                        }
                    } else {
                        holder.itemView.post(() -> Toast.makeText(v.getContext(), "Database connection failed", Toast.LENGTH_SHORT).show());
                    }
                } catch (Exception e) {
                    holder.itemView.post(() -> Toast.makeText(v.getContext(), "Error: " + e.getMessage(), Toast.LENGTH_SHORT).show());
                }
            }).start();
        });
    }

    @Override
    public int getItemCount() {
        return materialList.size();
    }

    public static class StudyViewHolder extends RecyclerView.ViewHolder {
        TextView tvTitle, tvDesc;
        View btnPdf;

        public StudyViewHolder(@NonNull View itemView) {
            super(itemView);
            tvTitle = itemView.findViewById(R.id.tv_study_title);
            tvDesc = itemView.findViewById(R.id.tv_study_desc);
            btnPdf = itemView.findViewById(R.id.btn_view_pdf);
        }
    }
}
