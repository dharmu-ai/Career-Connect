<%@ Page Title="Manage Jobs" Language="C#" MasterPageFile="~/WebPages/Organization/Organization.Master" AutoEventWireup="true" CodeBehind="ManageJobs.aspx.cs" Inherits="Career_Connect.WebPages.Organization.ManageJobs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="glass-card">
        <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem;">
            <h2 style="margin:0;">My Posted Jobs</h2>
        </div>
        
        <asp:GridView ID="gvJobs" runat="server" CssClass="grid-view" AutoGenerateColumns="False" 
            DataKeyNames="JobID" OnRowCommand="gvJobs_RowCommand" OnRowDeleting="gvJobs_RowDeleting">
            <Columns>
                <asp:BoundField DataField="JobID" HeaderText="ID" />
                <asp:BoundField DataField="JobTitle" HeaderText="Title" />
                <asp:BoundField DataField="PostDate" HeaderText="Posted On" DataFormatString="{0:d}" />
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:LinkButton ID="lnkMoreInfo" runat="server" CommandName="MoreInfo" CommandArgument='<%# Eval("JobID") %>' CssClass="action-icon icon-info" ToolTip="View Details">
                            <i class="fas fa-eye"></i>
                        </asp:LinkButton>
                        <asp:LinkButton ID="lnkDelete" runat="server" CommandName="Delete" CssClass="action-icon icon-delete" ToolTip="Delete" OnClientClick="return confirm('Delete this job listing?');">
                            <i class="fas fa-trash-alt"></i>
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

        <asp:Panel ID="pnlDetails" runat="server" Visible="false" CssClass="modal-overlay" style="display:flex;">
            <div class="modal-content animate-fade-in">
                <div class="modal-header">
                    <h3 style="margin:0;">Job Details</h3>
                    <asp:LinkButton ID="btnCloseTop" runat="server" OnClick="btnCloseDetails_Click" ForeColor="White" style="text-decoration:none; font-size:1.5rem;">&times;</asp:LinkButton>
                </div>
                <asp:HiddenField ID="hfSelectedJobID" runat="server" />
                <div style="display:grid; grid-template-columns: 1fr; gap: 15px; color:rgba(255,255,255,0.8);">
                    <p><strong>Job ID:</strong> <asp:Label ID="lblJobID" runat="server"></asp:Label></p>
                    <p><strong>Title:</strong> <asp:Label ID="lblJobTitle" runat="server"></asp:Label></p>
                    <p><strong>Category:</strong> <asp:Label ID="lblCategory" runat="server"></asp:Label></p>
                    <p><strong>Description:</strong></p>
                    <div style="background:rgba(255,255,255,0.05); padding:1rem; border-radius:8px; max-height:150px; overflow-y:auto; margin-bottom:10px;">
                        <asp:Label ID="lblDescription" runat="server"></asp:Label>
                    </div>
                    <p><strong>Requirements:</strong></p>
                    <div style="background:rgba(255,255,255,0.05); padding:1rem; border-radius:8px; max-height:150px; overflow-y:auto;">
                        <asp:Label ID="lblRequirements" runat="server"></asp:Label>
                    </div>
                    <p><strong>Posted On:</strong> <asp:Label ID="lblPostDate" runat="server"></asp:Label></p>
                </div>
                <div style="margin-top:2rem; text-align:right; display:flex; justify-content:flex-end; gap:10px;">
                    <asp:LinkButton ID="btnDetailsDelete" runat="server" CssClass="btn-premium" style="background:linear-gradient(to right, #ef4444, #dc2626); text-decoration:none;" OnClick="btnDetailsDelete_Click" OnClientClick="return confirm('Delete this job?');">Delete</asp:LinkButton>
                    <asp:LinkButton ID="btnCloseDetails" runat="server" CssClass="btn-premium" style="background:rgba(255,255,255,0.1); text-decoration:none;" OnClick="btnCloseDetails_Click">Close</asp:LinkButton>
                </div>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
