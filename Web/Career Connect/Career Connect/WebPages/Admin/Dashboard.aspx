<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/WebPages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Career_Connect.WebPages.Admin.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .stat-card {
            padding: 2rem;
            text-align: center;
            flex: 1;
            min-width: 200px;
            margin: 10px;
        }
        .stat-number {
            font-size: 2.5rem;
            font-weight: 700;
            display: block;
            margin-bottom: 0.5rem;
            color: var(--primary-color);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1>Welcome, Administrator</h1>
    <div style="display: flex; flex-wrap: wrap; margin-top: 2rem;">
        <div class="glass-card stat-card">
            <span class="stat-number"><asp:Literal ID="litOrgs" runat="server">0</asp:Literal></span>
            Organizations
        </div>
        <div class="glass-card stat-card">
            <span class="stat-number"><asp:Literal ID="litStudents" runat="server">0</asp:Literal></span>
            Students
        </div>
        <div class="glass-card stat-card">
            <span class="stat-number"><asp:Literal ID="litJobs" runat="server">0</asp:Literal></span>
            Jobs Posted
        </div>
        <div class="glass-card stat-card">
            <span class="stat-number"><asp:Literal ID="litMaterials" runat="server">0</asp:Literal></span>
            Study Materials
        </div>
    </div>
</asp:Content>
