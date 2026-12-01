<%@ Page Title="View Jobs" Language="C#" MasterPageFile="~/WebPages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ViewJobs.aspx.cs" Inherits="Career_Connect.WebPages.Admin.ViewJobs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="glass-card">
        <h2>All Job Postings</h2>
        <asp:GridView ID="gvJobs" runat="server" CssClass="grid-view" AutoGenerateColumns="False" DataKeyNames="JobID" OnRowDeleting="gvJobs_RowDeleting">
            <Columns>
                <asp:BoundField DataField="JobID" HeaderText="ID" />
                <asp:BoundField DataField="JobTitle" HeaderText="Job Title" />
                <asp:BoundField DataField="Name" HeaderText="Organization" />
                <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                <asp:BoundField DataField="PostDate" HeaderText="Posted Date" DataFormatString="{0:d}" />
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:LinkButton ID="lnkDelete" runat="server" CommandName="Delete" CssClass="action-icon icon-delete" ToolTip="Delete" OnClientClick="return confirm('Delete this job?');">
                            <i class="fas fa-trash-alt"></i>
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
