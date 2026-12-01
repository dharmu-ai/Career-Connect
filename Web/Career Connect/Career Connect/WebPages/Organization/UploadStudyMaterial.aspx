<%@ Page Title="Upload Material" Language="C#" MasterPageFile="~/WebPages/Organization/Organization.Master" AutoEventWireup="true" CodeBehind="UploadStudyMaterial.aspx.cs" Inherits="Career_Connect.WebPages.Organization.UploadStudyMaterial" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="glass-card" style="max-width: 600px; margin: 0 auto; padding: 2.5rem;">
        <h2 style="text-align:center; margin-bottom:2rem;">Upload Study Material</h2>
        <asp:Label ID="lblMsg" runat="server" style="display:block; margin-bottom:1.5rem; text-align:center; padding:10px; border-radius:8px;"></asp:Label>
        
        <div style="margin-bottom: 1.5rem;">
            <label style="display:block; margin-bottom:0.5rem; color:rgba(255,255,255,0.7);">Material Title</label>
            <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="e.g. Technical Interview Preparation Guide"></asp:TextBox>
        </div>
        
        <div style="margin-bottom: 1.5rem;">
            <label style="display:block; margin-bottom:0.5rem; color:rgba(255,255,255,0.7);">Description</label>
            <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Enter brief details about the material"></asp:TextBox>
        </div>
        
        <div style="margin-bottom: 2rem;">
            <label style="display:block; margin-bottom:0.5rem; color:rgba(255,255,255,0.7);">Select Material File</label>
            <asp:FileUpload ID="fuMaterial" runat="server" CssClass="form-control" />
            <small style="color:rgba(255,255,255,0.4); display:block; margin-top:5px;">Note: File will be stored securely in the database.</small>
        </div>
        
        <asp:Button ID="btnUpload" runat="server" Text="Publish Material" CssClass="btn-premium" Width="100%" OnClick="btnUpload_Click" />
    </div>
</asp:Content>
