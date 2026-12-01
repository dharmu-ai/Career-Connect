using System;
using System.Data;
using Career_Connect.Code;

namespace Career_Connect.WebPages.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStats();
            }
        }

        private void LoadStats()
        {
            litOrgs.Text = Database.executeselect("SELECT COUNT(*) FROM Organizations").Rows[0][0].ToString();
            litStudents.Text = Database.executeselect("SELECT COUNT(*) FROM Students").Rows[0][0].ToString();
            litJobs.Text = Database.executeselect("SELECT COUNT(*) FROM Jobs").Rows[0][0].ToString();
            litMaterials.Text = Database.executeselect("SELECT COUNT(*) FROM StudyMaterials").Rows[0][0].ToString();
        }
    }
}
