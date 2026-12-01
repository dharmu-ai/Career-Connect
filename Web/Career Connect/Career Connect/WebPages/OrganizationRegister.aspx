<%@ Page Title="Register Organization" Language="C#" MasterPageFile="~/WebPages/Site.Master" AutoEventWireup="true" CodeBehind="OrganizationRegister.aspx.cs" Inherits="Career_Connect.WebPages.OrganizationRegister" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="glass-card" style="max-width: 600px; margin: 2rem auto;">
        <h2 style="text-align:center;">Organization Registration</h2>
        <asp:Label ID="lblMsg" runat="server" style="display:block; margin-bottom:1rem; text-align:center;"></asp:Label>

        <div style="margin-bottom: 1.25rem;">
            <label>Organization Name</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Full Company Name"></asp:TextBox>
        </div>

        <div style="margin-bottom: 1.25rem;">
            <label>Email Address</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Contact Email"></asp:TextBox>
        </div>

        <div style="margin-bottom: 1.25rem;">
            <label>Phone Number</label>
            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Primary Contact No"></asp:TextBox>
        </div>

        <div style="margin-bottom: 1.25rem;">
            <label>Office Address</label>
            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Full Office Address"></asp:TextBox>
        </div>

        <div style="margin-bottom: 1.25rem;">
            <label>Set Password</label>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Set Password"></asp:TextBox>
        </div>

        <asp:Button ID="btnRegister" runat="server" Text="Register Now" CssClass="btn-premium" Width="100%" OnClick="btnRegister_Click" />
        
        <p style="text-align:center; margin-top:1.5rem;">Already registered? <a href="Login.aspx" style="color:var(--primary-color);">Login Here</a></p>
    </div>
</asp:Content>
