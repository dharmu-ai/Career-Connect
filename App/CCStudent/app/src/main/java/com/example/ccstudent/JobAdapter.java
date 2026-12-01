package com.example.ccstudent;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import android.widget.Button;
import androidx.appcompat.app.AlertDialog;
import com.example.ccstudent.Job;
import com.example.ccstudent.R;
import androidx.annotation.NonNull;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.dialog.MaterialAlertDialogBuilder;
import java.util.List;

public class JobAdapter extends RecyclerView.Adapter<JobAdapter.JobViewHolder> {

    private List<Job> jobList;

    public JobAdapter(List<Job> jobList) {
        this.jobList = jobList;
    }

    @NonNull
    @Override
    public JobViewHolder onCreateViewHolder(@NonNull ViewGroup parent, int viewType) {
        View view = LayoutInflater.from(parent.getContext()).inflate(R.layout.item_job, parent, false);
        return new JobViewHolder(view);
    }

    @Override
    public void onBindViewHolder(@NonNull JobViewHolder holder, int position) {
        Job job = jobList.get(position);
        holder.tvTitle.setText(job.getTitle());
        holder.tvOrg.setText(job.getOrganization());
        holder.tvDesc.setText(job.getDescription());
        holder.tvCategory.setText(job.getCategory());
        holder.tvJobType.setText(job.getJobType());

        holder.btnInfo.setOnClickListener(v -> {
            View dialogView = LayoutInflater.from(v.getContext()).inflate(R.layout.dialog_job_details, null);
            
            TextView tvTitle = dialogView.findViewById(R.id.detail_job_title);
            TextView tvOrg = dialogView.findViewById(R.id.detail_org_name);
            TextView tvCat = dialogView.findViewById(R.id.detail_category);
            TextView tvJobType = dialogView.findViewById(R.id.detail_job_type);
            TextView tvDesc = dialogView.findViewById(R.id.detail_description);
            TextView tvOrgDesc = dialogView.findViewById(R.id.detail_org_description);
            TextView tvOrgAddress = dialogView.findViewById(R.id.detail_org_address);
            TextView tvOrgContact = dialogView.findViewById(R.id.detail_org_contact);
            View orgSection = dialogView.findViewById(R.id.org_section);
            Button btnClose = dialogView.findViewById(R.id.btn_close);

            tvTitle.setText(job.getTitle());
            tvOrg.setText(job.getOrganization());
            tvCat.setText(job.getCategory());
            tvJobType.setText(job.getJobType());
            tvDesc.setText(job.getDescription());
            
            if (job.getOrgDescription() != null && !job.getOrgDescription().isEmpty()) {
                tvOrgDesc.setText(job.getOrgDescription());
            } else {
                tvOrgDesc.setVisibility(View.GONE);
                dialogView.findViewById(R.id.tv_about_label).setVisibility(View.GONE);
            }
            
            tvOrgAddress.setText(job.getOrgAddress());
            tvOrgContact.setText("Email: " + job.getOrgEmail() + "\nPhone: " + job.getOrgPhone());

            AlertDialog dialog = new MaterialAlertDialogBuilder(v.getContext())
                .setView(dialogView)
                .create();
            
            btnClose.setOnClickListener(v1 -> dialog.dismiss());
            dialog.show();
        });

    }

    @Override
    public int getItemCount() {
        return jobList.size();
    }

    public static class JobViewHolder extends RecyclerView.ViewHolder {
        TextView tvTitle, tvOrg, tvDesc, tvCategory, tvJobType;
        View btnInfo;

        public JobViewHolder(@NonNull View itemView) {
            super(itemView);
            tvTitle = itemView.findViewById(R.id.tv_job_title);
            tvOrg = itemView.findViewById(R.id.tv_organization);
            tvDesc = itemView.findViewById(R.id.tv_description);
            tvCategory = itemView.findViewById(R.id.tv_category);
            tvJobType = itemView.findViewById(R.id.tv_job_type);
            btnInfo = itemView.findViewById(R.id.btn_job_details);
        }
    }
}

