using System;
using System.Data;
using Career_Connect.Code;

namespace Career_Connect.WebPages.Organization
{
    public partial class PostJob : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
            }
        }

        private void LoadCategories()
        {
            DataTable dt = Database.executeselect("SELECT * FROM Categories WHERE Type='Job'");
            ddlCategory.DataSource = dt;
            ddlCategory.DataTextField = "CategoryName";
            ddlCategory.DataValueField = "CategoryID";
            ddlCategory.DataBind();
        }

        protected void btnPost_Click(object sender, EventArgs e)
        {
            string title = txtTitle.Text;
            int catId = Convert.ToInt32(ddlCategory.SelectedValue);
            string desc = txtDescription.Text;
            string req = txtRequirements.Text;
            int orgId = Convert.ToInt32(Session["OrgID"]);

            string query = $"INSERT INTO Jobs (OrgID, JobTitle, CategoryID, Description, Requirements) VALUES ({orgId}, '{title}', {catId}, '{desc}', '{req}')";
            Database.executeQuery(query);
            
            lblMsg.Text = "Job posted successfully!";
            txtTitle.Text = "";
            txtDescription.Text = "";
            txtRequirements.Text = "";
        }
    }
}
