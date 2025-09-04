<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" CodeFile="addFee.aspx.vb" Inherits="addFee" title="Fee" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div id="content">
						<div id="left_column">
							<!-- Start left news box -->
	<h1> Add Class</h1>    
  
<table border="2" cellpadding="5" cellspacing="5">
    <tr>
        <td>Select Course Name </td>
        <td>
            <asp:DropDownList ID="ddCourse" runat="server">
            </asp:DropDownList>
        </td>
        <td>
            </td>
    </tr>   
    <tr>
        <td>Roll No.</td>
        <td>
            <asp:TextBox ID="txtRoll" runat="server"></asp:TextBox> </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="txtRoll" runat="server" ErrorMessage="enter value"></asp:RequiredFieldValidator></td>
    </tr>   
     <tr>
        <td>Fee</td>
        <td>
            <asp:TextBox ID="txtFee" runat="server"></asp:TextBox> </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txtFee" runat="server" ErrorMessage="enter value"></asp:RequiredFieldValidator></td>
    </tr>   
    <tr>
        <td>Date (MM/DD/YYYY)</td>
        <td>
            <asp:TextBox ID="txtDate" runat="server"></asp:TextBox> </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" ControlToValidate="txtDate" runat="server" ErrorMessage="enter value"></asp:RequiredFieldValidator></td>
    </tr>   
    <tr>
        <td></td>
        <td>
            <asp:Button ID="btnAdd" runat="server" Text="Submit" />
            </td>
        <td>
            </td>
    </tr>   
    
</table>
        <h2 id="result" runat="server"></h2>
  							<!-- End left news box -->
						</div>
	
</asp:Content>

