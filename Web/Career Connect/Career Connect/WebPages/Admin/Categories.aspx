<%@ Page Title="Manage Categories" Language="C#" MasterPageFile="~/WebPages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Categories.aspx.cs" Inherits="Career_Connect.WebPages.Admin.Categories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="glass-card">
        <h2>Manage Categories</h2>
        <div style="display: flex; gap: 10px; margin-bottom: 2rem; align-items: flex-end;">
            <div style="flex: 1;">
                <label>Category Name</label>
                <asp:TextBox ID="txtCategoryName" runat="server" CssClass="form-control" placeholder="e.g. Java Development"></asp:TextBox>
            </div>
            <div style="flex: 1;">
                <label>Type</label>
                <asp:DropDownList ID="ddlType" runat="server" CssClass="form-control">
                    <asp:ListItem Value="Job">Job</asp:ListItem>
                    <asp:ListItem Value="Study">Study</asp:ListItem>
                </asp:DropDownList>
            </div>
            <asp:Button ID="btnAdd" runat="server" Text="Add Category" CssClass="btn-premium" OnClick="btnAdd_Click" />
        </div>

        <asp:GridView ID="gvCategories" runat="server" CssClass="grid-view" AutoGenerateColumns="False" OnRowDeleting="gvCategories_RowDeleting" DataKeyNames="CategoryID">
            <Columns>
                <asp:BoundField DataField="CategoryID" HeaderText="ID" />
                <asp:BoundField DataField="CategoryName" HeaderText="Name" />
                <asp:BoundField DataField="Type" HeaderText="Type" />
                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:LinkButton ID="lnkDelete" runat="server" CommandName="Delete" CssClass="action-icon icon-delete" ToolTip="Delete" OnClientClick="return confirm('Delete this category?');">
                            <i class="fas fa-trash-alt"></i>
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
