<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" CodeFile="delFee.aspx.vb" Inherits="delFee" title="Remove Fee Entry" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div id="content">
						<div id="left_column">
						<h2>Student Fee Records</h2>
						<br />
                            <asp:ListView ID="ListView1" runat="server" DataKeyNames="ID" 
                                DataSourceID="AccessDataSource1">
                                <ItemTemplate>
                                    <tr style="background-color: #FFFBD6;color: #333333;">
                                        <td>
                                            <a href="delFee.aspx?feeID=<%# Eval("ID") %>">Delete</a>   <asp:Label ID="IDLabel" runat="server" Text='' />
                                        </td>
                                        <td>
                                            <asp:Label ID="RollNoLabel" runat="server" Text='<%# Eval("RollNo") %>' />
                                        </td>
                                        <td>
                                            <asp:Label ID="CourseLabel" runat="server" Text='<%# Eval("Course") %>' />
                                        </td>
                                        <td>
                                            <asp:Label ID="FeeLabel" runat="server" Text='<%# Eval("Fee") %>' />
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
                                    <table runat="server" width="600px">
                                        <tr runat="server">
                                            <td runat="server">
                                                <table ID="itemPlaceholderContainer" runat="server" border="1" width="100%;" 
                                                    style="background-color: #FFFFFF;border-collapse: collapse;border-color: #999999;border-style:none;border-width:1px;font-family: Verdana, Arial, Helvetica, sans-serif;">
                                                    <tr runat="server" style="background-color: #FFFBD6;color: #333333;">
                                                        <th runat="server">
                                                            Select</th>
                                                        <th runat="server">
                                                            RollNo</th>
                                                        <th runat="server">
                                                            Course</th>
                                                        <th runat="server">
                                                            Fee</th>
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
                                                            ShowNextPageButton="False" ShowPreviousPageButton="False" />
                                                        <asp:NumericPagerField />
                                                        <asp:NextPreviousPagerField ButtonType="Button" ShowLastPageButton="True" 
                                                            ShowNextPageButton="False" ShowPreviousPageButton="False" />
                                                    </Fields>
                                                </asp:DataPager>
                                            </td>
                                        </tr>
                                    </table>
                                </LayoutTemplate>
                              
                              
                            </asp:ListView>
                            <asp:AccessDataSource ID="AccessDataSource1" runat="server" 
                                DataFile="App_Data/dbcomputer.mdb" SelectCommand="SELECT * FROM [tblFee]">
                            </asp:AccessDataSource>

    </div>
</asp:Content>

