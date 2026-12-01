using System;
using System.Data;
using System.Data.SqlClient;
using Career_Connect.Code;

namespace Career_Connect.WebPages
{
    public partial class DownloadMaterial : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["id"] != null)
            {
                int materialId = Convert.ToInt32(Request.QueryString["id"]);
                DownloadFile(materialId);
            }
        }

        private void DownloadFile(int id)
        {
            using (SqlConnection con = Database.getConnection())
            {
                string query = "SELECT FileName, ContentType, FileData FROM StudyMaterials WHERE MaterialID = @id";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@id", id);
                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            byte[] fileData = (byte[])dr["FileData"];
                            string fileName = dr["FileName"].ToString();
                            string contentType = dr["ContentType"].ToString();

                            Response.Clear();
                            Response.ContentType = contentType;
                            Response.AddHeader("Content-Disposition", "attachment; filename=" + fileName);
                            Response.BinaryWrite(fileData);
                            Response.End();
                        }
                    }
                }
            }
        }
    }
}
