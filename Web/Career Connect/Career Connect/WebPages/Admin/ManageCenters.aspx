<%@ Page Title="Manage Centers" Language="C#" MasterPageFile="~/WebPages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageCenters.aspx.cs" Inherits="Career_Connect.WebPages.Admin.ManageCenters" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="glass-card">
        <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem;">
            <h2 style="margin:0;">Manage Training Centers</h2>
        </div>
        
        <asp:GridView ID="gvCenters" runat="server" CssClass="grid-view" AutoGenerateColumns="False" 
            DataKeyNames="CenterID" OnRowCommand="gvCenters_RowCommand" OnRowDeleting="gvCenters_RowDeleting">
            <Columns>
                <asp:BoundField DataField="CenterID" HeaderText="ID" />
                <asp:BoundField DataField="Name" HeaderText="Center Name" />
                <asp:BoundField DataField="Email" HeaderText="Email" />
                <asp:BoundField DataField="Phone" HeaderText="Phone" />
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:LinkButton ID="lnkMoreInfo" runat="server" CommandName="MoreInfo" CommandArgument='<%# Eval("CenterID") %>' CssClass="action-icon icon-info" ToolTip="View Details">
                            <i class="fas fa-eye"></i>
                        </asp:LinkButton>
                        <asp:LinkButton ID="lnkDelete" runat="server" CommandName="Delete" CssClass="action-icon icon-delete" ToolTip="Delete" OnClientClick="return confirm('Delete this training center?');">
                            <i class="fas fa-trash-alt"></i>
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

        <asp:Panel ID="pnlDetails" runat="server" Visible="false" CssClass="modal-overlay" style="display:flex;">
            <div class="modal-content animate-fade-in">
                <div class="modal-header">
                    <h3 style="margin:0;">Center Details</h3>
                    <asp:LinkButton ID="btnCloseTop" runat="server" OnClick="btnCloseDetails_Click" ForeColor="White" style="text-decoration:none; font-size:1.5rem;">&times;</asp:LinkButton>
                </div>
                <asp:HiddenField ID="hfSelectedCenterID" runat="server" />
                <div style="display:grid; grid-template-columns: 1fr 1fr; gap: 20px; color:rgba(255,255,255,0.8);">
                    <div>
                        <p><strong>Center ID:</strong> <asp:Label ID="lblCenterID" runat="server"></asp:Label></p>
                        <p><strong>Name:</strong> <asp:Label ID="lblCenterName" runat="server"></asp:Label></p>
                        <p><strong>Email:</strong> <asp:Label ID="lblCenterEmail" runat="server"></asp:Label></p>
                    </div>
                    <div>
                        <p><strong>Phone:</strong> <asp:Label ID="lblCenterPhone" runat="server"></asp:Label></p>
                        <p><strong>Address:</strong> <asp:Label ID="lblCenterAddress" runat="server"></asp:Label></p>
                    </div>
                </div>
                <div style="margin-top:2.5rem; text-align:right; display:flex; justify-content:flex-end; gap:10px;">
                    <asp:LinkButton ID="btnDetailsDelete" runat="server" CssClass="btn-premium" style="background:linear-gradient(to right, #ef4444, #dc2626); text-decoration:none;" OnClick="btnDetailsDelete_Click" OnClientClick="return confirm('Delete this center?');">Delete</asp:LinkButton>
                    <asp:LinkButton ID="btnCloseDetails" runat="server" CssClass="btn-premium" style="background:rgba(255,255,255,0.1); text-decoration:none;" OnClick="btnCloseDetails_Click">
                        Close
                    </asp:LinkButton>
                </div>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
