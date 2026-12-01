<%@ Page Title="Upload Material" Language="C#" MasterPageFile="~/WebPages/Center/Center.Master" AutoEventWireup="true" CodeBehind="UploadStudyMaterial.aspx.cs" Inherits="Career_Connect.WebPages.Center.UploadStudyMaterial" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="glass-card" style="max-width: 600px; margin: 0 auto;">
        <h2>Upload Study Material</h2>
        <asp:Label ID="lblMsg" runat="server" ForeColor="#10b981" style="display:block; margin-bottom:1rem;"></asp:Label>
        
        <label>Title</label>
        <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="e.g. Intro to Python"></asp:TextBox>
        
        <label>Description</label>
        <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Enter brief details about the material"></asp:TextBox>
        
        <label>Select Material File</label>
        <asp:FileUpload ID="fuMaterial" runat="server" CssClass="form-control" />
        <small style="color:rgba(255,255,255,0.4); display:block; margin-top:5px; margin-bottom: 20px;">Note: File will be stored securely in the database.</small>
        
        <asp:Button ID="btnUpload" runat="server" Text="Upload Material" CssClass="btn-premium" Width="100%" OnClick="btnUpload_Click" />
    </div>
</asp:Content>
