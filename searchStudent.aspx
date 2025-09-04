<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" CodeFile="searchStudent.aspx.vb" Inherits="searchStudent" title="Search Student" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <div id="content">
						<div id="left_column">
<h1>Student Search</h1>    
    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>

<table border="2" width="500px">
    <tr>
        <td>Select Class </td>
        <td>
            <asp:DropDownList ID="ddClass" runat="server" > </asp:DropDownList>
        </td>
        <td>
            <asp:Button ID="btnClass" runat="server" Text="Search Student" /></td>
    </tr>   
    
       
       
</table>
        <h2 id="result" runat="server"></h2>
        <hr />
        <div id="contentToShow" runat="server"></div>
        </ContentTemplate>
    </asp:UpdatePanel>
</div>    
    
</asp:Content>

