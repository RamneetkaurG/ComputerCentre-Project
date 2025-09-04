<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" CodeFile="ContactDisplay.aspx.vb" Inherits="ContactDisplay" title="Contact Display" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div id="content">
						<div id="left_column">

<h2>Contact Information</h2>
<br />
    <asp:ListView ID="ListView1" runat="server" DataKeyNames="ID" 
        DataSourceID="AccessDataSource1">
        <ItemTemplate>
            <tr style="background-color: #FFFBD6;color: #333333;">
                <td>
                    <asp:Label ID="IDLabel" runat="server" Text='<%# Eval("ID") %>' />
                </td>
                <td>
                    <asp:Label ID="SNameLabel" runat="server" Text='<%# Eval("SName") %>' />
                </td>
                <td>
                    <asp:Label ID="ContactLabel" runat="server" Text='<%# Eval("Contact") %>' />
                </td>
                <td>
                    <asp:Label ID="SubjectLabel" runat="server" Text='<%# Eval("Subject") %>' />
                </td>
                <td>
                    <asp:Label ID="MessageLabel" runat="server" Text='<%# Eval("Message") %>' />
                </td>
                <td>
                    <asp:Label ID="DatedLabel" runat="server" Text='<%# Eval("Dated") %>' />
                </td>
            </tr>
        </ItemTemplate>
        
        <EmptyDataTemplate>
            <table runat="server" 
                style="background-color: #FFFFFF;border-collapse: collapse;border-color: #999999;border-style:none;border-width:1px;">
                <tr>
                    <td>
                        No data was returned.</td>
                </tr>
            </table>
        </EmptyDataTemplate>
        
        <LayoutTemplate>
            <table runat="server" style="width:100%;">
                <tr runat="server">
                    <td runat="server">
                        <table ID="itemPlaceholderContainer" runat="server" border="1" 
                            style="background-color: #FFFFFF;width:100%;border-collapse: collapse;border-color: #999999;border-style:none;border-width:1px;font-family: Verdana, Arial, Helvetica, sans-serif;">
                            <tr runat="server" style="background-color: #FFFBD6;color: #333333;width:100%;">
                                <th runat="server">
                                    ID</th>
                                <th runat="server">
                                    SName</th>
                                <th runat="server">
                                    Contact</th>
                                <th runat="server">
                                    Subject</th>
                                <th runat="server">
                                    Message</th>
                                <th runat="server">
                                    Dated</th>
                            </tr>
                            <tr ID="itemPlaceholder" runat="server">
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr runat="server">
                    <td runat="server" 
                        style="text-align: center;background-color: #FFCC66;font-family: Verdana, Arial, Helvetica, sans-serif;color: #333333;">
                        <asp:DataPager ID="DataPager1" runat="server">
                            <Fields>
                                <asp:NextPreviousPagerField ButtonType="Button" ShowFirstPageButton="True" 
                                    ShowLastPageButton="True" />
                            </Fields>
                        </asp:DataPager>
                    </td>
                </tr>
            </table>
        </LayoutTemplate>
        
  
    </asp:ListView>
    <asp:AccessDataSource ID="AccessDataSource1" runat="server" 
        DataFile="App_Data/dbcomputer.mdb" SelectCommand="SELECT * FROM [tblContact]">
    </asp:AccessDataSource>
</div>
</asp:Content>

