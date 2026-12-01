using System;
using System.Data;
using Career_Connect.Code;

namespace Career_Connect.WebPages.Center
{
    public partial class Profile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            int id = Convert.ToInt32(Session["CenterID"]);
            DataTable dt = Database.executeselect($"SELECT * FROM Centers WHERE CenterID={id}");
            if (dt.Rows.Count > 0)
            {
                txtName.Text = dt.Rows[0]["Name"].ToString();
                txtEmail.Text = dt.Rows[0]["Email"].ToString();
                txtPhone.Text = dt.Rows[0]["Phone"].ToString();
                txtAddress.Text = dt.Rows[0]["Address"].ToString();
                // We don't load the password value to keep it secure and show only placeholder
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(Session["CenterID"]);
            string name = txtName.Text;
            string phone = txtPhone.Text;
            string addr = txtAddress.Text;
            string pass = txtPass.Text;
            
            if (string.IsNullOrWhiteSpace(pass))
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = "Password cannot be empty!";
                return;
            }

            string query = $"UPDATE Centers SET Name='{name}', Phone='{phone}', Address='{addr}', Password='{pass}' WHERE CenterID={id}";
            Database.executeQuery(query);
            lblMsg.ForeColor = System.Drawing.Color.LightGreen;
            lblMsg.Text = "Profile updated successfully!";
        }
    }
}
