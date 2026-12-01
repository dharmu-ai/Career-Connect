using System;
using System.Web.UI.WebControls;
using Career_Connect.Code;
using System.Web.UI;

namespace Career_Connect.WebPages.Admin
{
    public partial class ManageOrganizations : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        private void BindGrid()
        {
            gvOrgs.DataSource = Database.executeselect("SELECT * FROM Organizations");
            gvOrgs.DataBind();
        }

        protected void gvOrgs_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Approve")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                Database.executeQuery($"UPDATE Organizations SET Status='Approved' WHERE OrgID={id}");
                BindGrid();
                if (pnlDetails.Visible && hfSelectedOrgID.Value == id.ToString()) ShowDetails(id);
            }
            else if (e.CommandName == "Reject")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                Database.executeQuery($"UPDATE Organizations SET Status='Rejected' WHERE OrgID={id}");
                BindGrid();
                if (pnlDetails.Visible && hfSelectedOrgID.Value == id.ToString()) ShowDetails(id);
            }
            else if (e.CommandName == "MoreInfo")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                ShowDetails(id);
            }
        }

        private void ShowDetails(int id)
        {
            var dt = Database.executeselect($"SELECT * FROM Organizations WHERE OrgID={id}");
            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                lblOrgID.Text = row["OrgID"].ToString();
                lblOrgName.Text = row["Name"].ToString();
                lblOrgEmail.Text = row["Email"].ToString();
                lblOrgPhone.Text = row["Phone"].ToString();
                lblOrgAddress.Text = row["Address"].ToString();
                lblOrgStatus.Text = row["Status"].ToString();
                hfSelectedOrgID.Value = id.ToString();

                string status = row["Status"].ToString();
                btnDetailsApprove.Visible = (status != "Approved");
                btnDetailsReject.Visible = (status != "Rejected");
                
                pnlDetails.Visible = true;
            }
        }

        protected void gvOrgs_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                string status = DataBinder.Eval(e.Row.DataItem, "Status").ToString();
                LinkButton btnApprove = (LinkButton)e.Row.FindControl("btnApprove");
                LinkButton btnReject = (LinkButton)e.Row.FindControl("btnReject");

                btnApprove.Visible = (status != "Approved");
                btnReject.Visible = (status != "Rejected");
            }
        }

        protected void btnDetailsApprove_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfSelectedOrgID.Value);
            Database.executeQuery($"UPDATE Organizations SET Status='Approved' WHERE OrgID={id}");
            BindGrid();
            ShowDetails(id);
        }

        protected void btnDetailsReject_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfSelectedOrgID.Value);
            Database.executeQuery($"UPDATE Organizations SET Status='Rejected' WHERE OrgID={id}");
            BindGrid();
            ShowDetails(id);
        }

        protected void btnDetailsDelete_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfSelectedOrgID.Value);
            Database.executeQuery($"DELETE FROM Organizations WHERE OrgID={id}");
            pnlDetails.Visible = false;
            BindGrid();
        }

        protected void btnCloseDetails_Click(object sender, EventArgs e)
        {
            pnlDetails.Visible = false;
        }

        protected void gvOrgs_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvOrgs.DataKeys[e.RowIndex].Value);
            Database.executeQuery($"DELETE FROM Organizations WHERE OrgID={id}");
            if (pnlDetails.Visible && hfSelectedOrgID.Value == id.ToString()) pnlDetails.Visible = false;
            BindGrid();
        }
    }
}
