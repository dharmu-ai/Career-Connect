using System;
using System.Web.UI.WebControls;
using Career_Connect.Code;

namespace Career_Connect.WebPages.Organization
{
    public partial class ManageStudyMaterials : System.Web.UI.Page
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
            gvMaterials.DataSource = Database.executeselect($"SELECT * FROM StudyMaterials WHERE UploaderID={orgId} AND UploaderType='Organization' ORDER BY UploadDate DESC");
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
