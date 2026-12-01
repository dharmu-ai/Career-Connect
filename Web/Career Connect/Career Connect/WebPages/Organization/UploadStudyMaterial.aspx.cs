using System;
using System.Data;
using System.Data.SqlClient;
using Career_Connect.Code;

namespace Career_Connect.WebPages.Organization
{
    public partial class UploadStudyMaterial : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["OrgID"] == null) Response.Redirect("../Login.aspx");
        }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            if (fuMaterial.HasFile)
            {
                try
                {
                    string title = txtTitle.Text;
                    string description = txtDescription.Text;
                    int orgId = Convert.ToInt32(Session["OrgID"]);
                    
                    string fileName = fuMaterial.FileName;
                    string contentType = fuMaterial.PostedFile.ContentType;
                    byte[] fileData = fuMaterial.FileBytes;

                    using (var con = Database.getConnection())
                    {
                        string query = "INSERT INTO StudyMaterials (UploaderID, UploaderType, Title, Description, FileData, FileName, ContentType, UploadDate) " +
                                     "VALUES (@UploaderID, 'Organization', @Title, @Description, @FileData, @FileName, @ContentType, GETDATE())";
                        
                        using (var cmd = new System.Data.SqlClient.SqlCommand(query, con))
                        {
                            cmd.Parameters.AddWithValue("@UploaderID", orgId);
                            cmd.Parameters.AddWithValue("@Title", title);
                            cmd.Parameters.AddWithValue("@Description", description);
                            cmd.Parameters.AddWithValue("@FileData", fileData);
                            cmd.Parameters.AddWithValue("@FileName", fileName);
                            cmd.Parameters.AddWithValue("@ContentType", contentType);
                            
                            cmd.ExecuteNonQuery();
                        }
                    }

                    lblMsg.Text = "Material uploaded successfully!";
                    lblMsg.ForeColor = System.Drawing.Color.LightGreen;
                    txtTitle.Text = "";
                    txtDescription.Text = "";
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Error: " + ex.Message;
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
            else
            {
                lblMsg.Text = "Please select a file to upload.";
                lblMsg.ForeColor = System.Drawing.Color.Yellow;
            }
        }
    }
}
