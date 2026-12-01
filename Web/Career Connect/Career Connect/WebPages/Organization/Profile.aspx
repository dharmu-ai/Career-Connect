<%@ Page Title="Profile" Language="C#" MasterPageFile="~/WebPages/Organization/Organization.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Career_Connect.WebPages.Organization.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="glass-card" style="max-width: 600px; margin: 0 auto;">
        <h2>Organization Profile</h2>
        <asp:Label ID="lblMsg" runat="server" ForeColor="#10b981" style="display:block; margin-bottom:1rem;"></asp:Label>
        
        <label>Organization Name</label>
        <asp:TextBox ID="txtName" runat="server" CssClass="form-control"></asp:TextBox>
        
        <label>Email (Read Only)</label>
        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Enabled="false"></asp:TextBox>
        
        <label>Phone</label>
        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control"></asp:TextBox>
        
        <label>Address</label>
        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
        
        <label>Change Password</label>
        <asp:TextBox ID="txtPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="Update Password"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtPass" ErrorMessage="Password is required" ForeColor="#ef4444" Display="Dynamic" style="font-size: 0.8rem; margin-top: 0.5rem; display: block;"></asp:RequiredFieldValidator>
        
        <asp:Button ID="btnUpdate" runat="server" Text="Update Profile" CssClass="btn-premium" Width="100%" OnClick="btnUpdate_Click" />
    </div>
</asp:Content>
