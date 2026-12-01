<%@ Page Title="View Study Materials" Language="C#" MasterPageFile="~/WebPages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ViewStudyMaterials.aspx.cs" Inherits="Career_Connect.WebPages.Admin.ViewStudyMaterials" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="glass-card">
        <h2>Uploaded Study Materials</h2>
        <asp:GridView ID="gvMaterials" runat="server" CssClass="grid-view" AutoGenerateColumns="False" DataKeyNames="MaterialID" OnRowDeleting="gvMaterials_RowDeleting">
            <Columns>
                <asp:BoundField DataField="MaterialID" HeaderText="ID" />
                <asp:BoundField DataField="Title" HeaderText="Title" />
                <asp:BoundField DataField="UploaderType" HeaderText="Uploader Type" />
                <asp:BoundField DataField="Description" HeaderText="Description" />
                <asp:TemplateField HeaderText="File">
                    <ItemTemplate>
                        <a href='../DownloadMaterial.aspx?id=<%# Eval("MaterialID") %>' class="action-icon" style="color:#10b981;">
                            <i class="fas fa-download"></i> Download
                        </a>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="UploadDate" HeaderText="Uploaded On" DataFormatString="{0:d}" />
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:LinkButton ID="lnkDelete" runat="server" CommandName="Delete" CssClass="action-icon icon-delete" ToolTip="Delete" OnClientClick="return confirm('Delete this material?');">
                            <i class="fas fa-trash-alt"></i>
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
