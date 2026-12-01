using System;
using System.Web.UI.WebControls;
using Career_Connect.Code;

namespace Career_Connect.WebPages.Admin
{
    public partial class ViewStudyMaterials : System.Web.UI.Page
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
            string query = "SELECT * FROM StudyMaterials ORDER BY UploadDate DESC";
            gvMaterials.DataSource = Database.executeselect(query);
            gvMaterials.DataBind();
        }

        protected void gvMaterials_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvMaterials.DataKeys[e.RowIndex].Value);
            Database.executeQuery($"DELETE FROM StudyMaterials WHERE MaterialID={id}");
            BindGrid();
        }
    }
}
