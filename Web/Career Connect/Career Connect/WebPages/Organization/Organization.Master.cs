using System;

namespace Career_Connect.WebPages.Organization
{
    public partial class OrgMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["OrgID"] == null)
            {
                Response.Redirect("../Login.aspx");
            }
        }
    }
}
