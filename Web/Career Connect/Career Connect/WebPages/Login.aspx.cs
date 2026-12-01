using System;
using System.Data;
using Career_Connect.Code;

namespace Career_Connect.WebPages
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string type = ddlUserType.SelectedValue;
            string user = txtUsername.Text;
            string pass = txtPassword.Text;

            string query = "";
            if (type == "Admin")
            {
                query = $"SELECT * FROM Admin WHERE Username='{user}' AND Password='{pass}'";
                DataTable dt = Database.executeselect(query);
                if (dt.Rows.Count > 0)
                {
                    Session["AdminID"] = dt.Rows[0]["AdminID"];
                    Response.Redirect("Admin/Dashboard.aspx");
                }
            }
            else if (type == "Organization")
            {
                query = $"SELECT * FROM Organizations WHERE Email='{user}' AND Password='{pass}'";
                DataTable dt = Database.executeselect(query);
                if (dt.Rows.Count > 0)
                {
                    if (dt.Rows[0]["Status"].ToString() == "Approved")
                    {
                        Session["OrgID"] = dt.Rows[0]["OrgID"];
                        Response.Redirect("Organization/Profile.aspx");
                    }
                    else
                    {
                        lblMsg.Text = "Account is not approved yet.";
                    }
                }
            }
            else if (type == "Center")
            {
                query = $"SELECT * FROM Centers WHERE Email='{user}' AND Password='{pass}'";
                DataTable dt = Database.executeselect(query);
                if (dt.Rows.Count > 0)
                {
                    Session["CenterID"] = dt.Rows[0]["CenterID"];
                    Response.Redirect("Center/Profile.aspx");
                }
            }

            if (lblMsg.Text == "")
                lblMsg.Text = "Invalid login credentials.";
        }
    }
}
