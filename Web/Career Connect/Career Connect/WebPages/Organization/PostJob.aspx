<%@ Page Title="Post Job" Language="C#" MasterPageFile="~/WebPages/Organization/Organization.Master" AutoEventWireup="true" CodeBehind="PostJob.aspx.cs" Inherits="Career_Connect.WebPages.Organization.PostJob" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="glass-card" style="max-width: 800px; margin: 0 auto;">
        <h2>Post a New Job Opportunity</h2>
        <asp:Label ID="lblMsg" runat="server" ForeColor="#10b981" style="display:block; margin-bottom:1rem;"></asp:Label>
        
        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
            <div>
                <label>Job Title</label>
                <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="e.g. Senior Software Engineer"></asp:TextBox>
            </div>
            <div>
                <label>Category</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control"></asp:DropDownList>
            </div>
        </div>

        <label>Job Description</label>
        <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" placeholder="Detailed job description..."></asp:TextBox>
        
        <label>Requirements</label>
        <asp:TextBox ID="txtRequirements" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Skills, experience, etc."></asp:TextBox>
        
        <asp:Button ID="btnPost" runat="server" Text="Post Job" CssClass="btn-premium" Width="100%" OnClick="btnPost_Click" />
    </div>
</asp:Content>
