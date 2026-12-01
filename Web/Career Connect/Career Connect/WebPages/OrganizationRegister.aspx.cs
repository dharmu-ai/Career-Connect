using System;
using Career_Connect.Code;

namespace Career_Connect.WebPages
{
    public partial class OrganizationRegister : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                string nm = txtName.Text;
                string em = txtEmail.Text;
                string ph = txtPhone.Text;
                string addr = txtAddress.Text;
                string pass = txtPassword.Text;

                string query = $"INSERT INTO Organizations (Name, Email, Phone, Address, Password, Status) VALUES ('{nm}', '{em}', '{ph}', '{addr}', '{pass}', 'Pending')";
                Database.executeQuery(query);
                
                lblMsg.ForeColor = System.Drawing.Color.LightGreen;
                lblMsg.Text = "Registration successful! Please wait for Admin approval.";
                
                // Clear fields
                txtName.Text = txtEmail.Text = txtPhone.Text = txtAddress.Text = txtPassword.Text = "";
            }
            catch (Exception ex)
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = "Error: " + ex.Message;
            }
        }
    }
}
