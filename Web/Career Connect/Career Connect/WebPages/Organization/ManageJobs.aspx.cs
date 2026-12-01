using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Career_Connect.Code;

namespace Career_Connect.WebPages.Organization
{
    public partial class ManageJobs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["OrgID"] == null) Response.Redirect("../Login.aspx");
            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        private void BindGrid()
        {
            int orgId = Convert.ToInt32(Session["OrgID"]);
            gvJobs.DataSource = Database.executeselect($"SELECT j.*, c.CategoryName FROM Jobs j JOIN Categories c ON j.CategoryID = c.CategoryID WHERE j.OrgID={orgId}");
            gvJobs.DataBind();
        }

        protected void gvJobs_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "MoreInfo")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                ShowDetails(id);
            }
        }

        private void ShowDetails(int id)
        {
            var dt = Database.executeselect($"SELECT j.*, c.CategoryName FROM Jobs j JOIN Categories c ON j.CategoryID = c.CategoryID WHERE j.JobID={id}");
            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                lblJobID.Text = row["JobID"].ToString();
                lblJobTitle.Text = row["JobTitle"].ToString();
                lblCategory.Text = row["CategoryName"].ToString();
                lblDescription.Text = row["Description"].ToString().Replace("\n", "<br/>");
                lblRequirements.Text = row["Requirements"].ToString().Replace("\n", "<br/>");
                lblPostDate.Text = Convert.ToDateTime(row["PostDate"]).ToShortDateString();
                hfSelectedJobID.Value = id.ToString();
                
                pnlDetails.Visible = true;
            }
        }

        protected void btnDetailsDelete_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfSelectedJobID.Value);
            Database.executeQuery($"DELETE FROM Jobs WHERE JobID={id}");
            pnlDetails.Visible = false;
            BindGrid();
        }

        protected void btnCloseDetails_Click(object sender, EventArgs e)
        {
            pnlDetails.Visible = false;
        }

        protected void gvJobs_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvJobs.DataKeys[e.RowIndex].Value);
            Database.executeQuery($"DELETE FROM Jobs WHERE JobID={id}");
            if (pnlDetails.Visible && hfSelectedJobID.Value == id.ToString()) pnlDetails.Visible = false;
            BindGrid();
        }
    }
}
