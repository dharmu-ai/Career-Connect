using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using Career_Connect.Code;

namespace Career_Connect.WebPages.Admin
{
    public partial class ManageCenters : System.Web.UI.Page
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
            gvCenters.DataSource = Database.executeselect("SELECT * FROM Centers");
            gvCenters.DataBind();
        }

        protected void gvCenters_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "MoreInfo")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                ShowDetails(id);
            }
        }

        private void ShowDetails(int id)
        {
            var dt = Database.executeselect($"SELECT * FROM Centers WHERE CenterID={id}");
            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                lblCenterID.Text = row["CenterID"].ToString();
                lblCenterName.Text = row["Name"].ToString();
                lblCenterEmail.Text = row["Email"].ToString();
                lblCenterPhone.Text = row["Phone"].ToString();
                lblCenterAddress.Text = row["Address"].ToString();
                hfSelectedCenterID.Value = id.ToString();
                
                pnlDetails.Visible = true;
            }
        }

        protected void btnDetailsDelete_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfSelectedCenterID.Value);
            Database.executeQuery($"DELETE FROM Centers WHERE CenterID={id}");
            pnlDetails.Visible = false;
            BindGrid();
        }

        protected void btnCloseDetails_Click(object sender, EventArgs e)
        {
            pnlDetails.Visible = false;
        }

        protected void gvCenters_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvCenters.DataKeys[e.RowIndex].Value);
            Database.executeQuery($"DELETE FROM Centers WHERE CenterID={id}");
            if (pnlDetails.Visible && hfSelectedCenterID.Value == id.ToString()) pnlDetails.Visible = false;
            BindGrid();
        }
    }
}
