using System;

namespace Career_Connect.WebPages.Center
{
    public partial class CenterMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["CenterID"] == null)
            {
                Response.Redirect("../Login.aspx");
            }
        }
    }
}
