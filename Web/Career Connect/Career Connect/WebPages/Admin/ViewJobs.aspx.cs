using System;
using System.Web.UI.WebControls;
using Career_Connect.Code;

namespace Career_Connect.WebPages.Admin
{
    public partial class ViewJobs : System.Web.UI.Page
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
            string query = "SELECT j.*, o.Name, c.CategoryName FROM Jobs j " +
                          "JOIN Organizations o ON j.OrgID = o.OrgID " +
                          "JOIN Categories c ON j.CategoryID = c.CategoryID";
            gvJobs.DataSource = Database.executeselect(query);
            gvJobs.DataBind();
        }

        protected void gvJobs_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvJobs.DataKeys[e.RowIndex].Value);
            Database.executeQuery($"DELETE FROM Jobs WHERE JobID={id}");
            BindGrid();
        }
    }
}
