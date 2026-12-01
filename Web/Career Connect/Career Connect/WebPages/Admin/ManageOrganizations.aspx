<%@ Page Title="Manage Organizations" Language="C#" MasterPageFile="~/WebPages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageOrganizations.aspx.cs" Inherits="Career_Connect.WebPages.Admin.ManageOrganizations" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="glass-card">
        <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem;">
            <h2 style="margin:0;">Manage Organizations</h2>
        </div>
        
        <asp:GridView ID="gvOrgs" runat="server" CssClass="grid-view" AutoGenerateColumns="False" 
            DataKeyNames="OrgID" OnRowCommand="gvOrgs_RowCommand" OnRowDeleting="gvOrgs_RowDeleting" OnRowDataBound="gvOrgs_RowDataBound">
            <Columns>
                <asp:BoundField DataField="OrgID" HeaderText="ID" />
                <asp:BoundField DataField="Name" HeaderText="Name" />
                <asp:BoundField DataField="Email" HeaderText="Email" />
                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <span class='status-badge status-<%# Eval("Status").ToString().ToLower() %>'><%# Eval("Status") %></span>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:LinkButton ID="lnkMoreInfo" runat="server" CommandName="MoreInfo" CommandArgument='<%# Eval("OrgID") %>' CssClass="action-icon icon-info" ToolTip="View Details">
                            <i class="fas fa-eye"></i>
                        </asp:LinkButton>
                        <asp:LinkButton ID="btnApprove" runat="server" CommandName="Approve" CommandArgument='<%# Eval("OrgID") %>' CssClass="action-icon icon-approve" ToolTip="Approve">
                            <i class="fas fa-check-circle"></i>
                        </asp:LinkButton>
                        <asp:LinkButton ID="btnReject" runat="server" CommandName="Reject" CommandArgument='<%# Eval("OrgID") %>' CssClass="action-icon icon-reject" ToolTip="Reject">
                            <i class="fas fa-times-circle"></i>
                        </asp:LinkButton>
                        <asp:LinkButton ID="lnkDelete" runat="server" CommandName="Delete" CssClass="action-icon icon-delete" ToolTip="Delete" OnClientClick="return confirm('Delete this organization?');">
                            <i class="fas fa-trash-alt"></i>
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

        <asp:Panel ID="pnlDetails" runat="server" Visible="false" CssClass="modal-overlay" style="display:flex;">
            <div class="modal-content animate-fade-in">
                <div class="modal-header">
                    <h3 style="margin:0;">Organization Details</h3>
                    <asp:LinkButton ID="btnCloseTop" runat="server" OnClick="btnCloseDetails_Click" ForeColor="White" style="text-decoration:none; font-size:1.5rem;">&times;</asp:LinkButton>
                </div>
                <asp:HiddenField ID="hfSelectedOrgID" runat="server" />
                <div style="display:grid; grid-template-columns: 1fr 1fr; gap: 20px; color:rgba(255,255,255,0.8);">
                    <div>
                        <p><strong>Org ID:</strong> <asp:Label ID="lblOrgID" runat="server"></asp:Label></p>
                        <p><strong>Name:</strong> <asp:Label ID="lblOrgName" runat="server"></asp:Label></p>
                        <p><strong>Email:</strong> <asp:Label ID="lblOrgEmail" runat="server"></asp:Label></p>
                    </div>
                    <div>
                        <p><strong>Phone:</strong> <asp:Label ID="lblOrgPhone" runat="server"></asp:Label></p>
                        <p><strong>Address:</strong> <asp:Label ID="lblOrgAddress" runat="server"></asp:Label></p>
                        <p><strong>Status:</strong> <asp:Label ID="lblOrgStatus" runat="server"></asp:Label></p>
                    </div>
                </div>
                <div style="margin-top:2.5rem; text-align:right; display:flex; justify-content:flex-end; gap:10px;">
                    <asp:LinkButton ID="btnDetailsApprove" runat="server" CssClass="btn-premium" style="background:linear-gradient(to right, #10b981, #059669); text-decoration:none;" OnClick="btnDetailsApprove_Click">Approve</asp:LinkButton>
                    <asp:LinkButton ID="btnDetailsReject" runat="server" CssClass="btn-premium" style="background:linear-gradient(to right, #f59e0b, #d97706); text-decoration:none;" OnClick="btnDetailsReject_Click">Reject</asp:LinkButton>
                    <asp:LinkButton ID="btnDetailsDelete" runat="server" CssClass="btn-premium" style="background:linear-gradient(to right, #ef4444, #dc2626); text-decoration:none;" OnClick="btnDetailsDelete_Click" OnClientClick="return confirm('Delete this organization?');">Delete</asp:LinkButton>
                    <asp:LinkButton ID="btnCloseDetails" runat="server" CssClass="btn-premium" style="background:rgba(255,255,255,0.1); text-decoration:none;" OnClick="btnCloseDetails_Click">
                        Close
                    </asp:LinkButton>
                </div>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
