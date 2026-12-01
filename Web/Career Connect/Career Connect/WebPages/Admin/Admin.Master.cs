using System;

namespace Career_Connect.WebPages.Admin
{
    public partial class AdminMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminID"] == null)
            {
                Response.Redirect("../Login.aspx");
            }
        }
    }
}
