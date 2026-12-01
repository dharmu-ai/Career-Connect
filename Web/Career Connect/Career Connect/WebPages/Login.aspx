<%@ Page Title="Login" Language="C#" MasterPageFile="~/WebPages/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Career_Connect.WebPages.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .login-box {
            max-width: 400px;
            margin: 4rem auto;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="login-box glass-card">
        <h2 style="text-align:center; margin-bottom:1.5rem;">Secure Login</h2>
        
        <asp:Label ID="lblMsg" runat="server" ForeColor="Red" style="display:block; margin-bottom:1rem; text-align:center;"></asp:Label>
        
        <label>User Type</label>
        <asp:DropDownList ID="ddlUserType" runat="server" CssClass="form-control">
            <asp:ListItem Value="Admin">Admin</asp:ListItem>
            <asp:ListItem Value="Organization">Organization</asp:ListItem>
            <asp:ListItem Value="Center">Center</asp:ListItem>
        </asp:DropDownList>

        <label>Email / Username</label>
        <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter your credentials"></asp:TextBox>
        
        <label>Password</label>
        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter Password"></asp:TextBox>
        
        <asp:Button ID="btnLogin" runat="server" Text="Log In" CssClass="btn-premium" Width="100%" OnClick="btnLogin_Click" />
        
        <div style="margin-top: 1.5rem; text-align: center; color: rgba(255,255,255,0.6);">
            New Organization? <a href="OrganizationRegister.aspx" style="color:var(--primary-color);">Register Here</a>
        </div>
    </div>
</asp:Content>
