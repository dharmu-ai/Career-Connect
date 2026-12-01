using System;
using System.Web.UI.WebControls;
using Career_Connect.Code;

namespace Career_Connect.WebPages.Admin
{
    public partial class Categories : System.Web.UI.Page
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
            gvCategories.DataSource = Database.executeselect("SELECT * FROM Categories");
            gvCategories.DataBind();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(txtCategoryName.Text))
            {
                string name = txtCategoryName.Text;
                string type = ddlType.SelectedValue;
                Database.executeQuery($"INSERT INTO Categories (CategoryName, Type) VALUES ('{name}', '{type}')");
                txtCategoryName.Text = "";
                BindGrid();
            }
        }

        protected void gvCategories_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvCategories.DataKeys[e.RowIndex].Value);
            Database.executeQuery($"DELETE FROM Categories WHERE CategoryID={id}");
            BindGrid();
        }
    }
}
