<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" CodeFile="addClass.aspx.vb" Inherits="addClass" title="Class Setup" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
  
    <div id="content">
						<div id="left_column">
							<!-- Start left news box -->
	<h1> Add Course</h1>    
  
<table border="2" cellpadding="5" cellspacing="5">
    <tr>
        <td>Course Name </td>
        <td>
            <asp:TextBox ID="txtCourse" runat="server"></asp:TextBox> </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtCourse" runat="server" ErrorMessage="enter Value"></asp:RequiredFieldValidator></td>
    </tr>   
    <tr>
        <td>Course Points (Use , for every Point) </td>
        <td>
            <asp:TextBox ID="txtPoints" runat="server"></asp:TextBox> </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="txtPoints" runat="server" ErrorMessage="enter value"></asp:RequiredFieldValidator></td>
    </tr>   
     <tr>
        <td>Course Duration<br /> (Months)</td>
        <td>
            <asp:TextBox ID="txtDuration" runat="server"></asp:TextBox> </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txtDuration" runat="server" ErrorMessage="enter value"></asp:RequiredFieldValidator></td>
    </tr>   
    <tr>
        <td>Fee <br /> (Per Month)</td>
        <td>
            <asp:TextBox ID="txtFee" runat="server"></asp:TextBox> </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" ControlToValidate="txtFee" runat="server" ErrorMessage="enter value"></asp:RequiredFieldValidator></td>
    </tr>   
     <tr>
        <td>Course Picture</td>
        <td>
            <asp:FileUpload ID="flCourse" runat="server" /></td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" ControlToValidate="flCourse" runat="server" ErrorMessage="enter value"></asp:RequiredFieldValidator></td>
    </tr>   
    <tr>
        <td></td>
        <td>
            <asp:Button ID="btnAdd" runat="server" Text="Add Record" />
            </td>
        <td>
            </td>
    </tr>   
    
</table>
        <h2 id="result" runat="server"></h2>
  							<!-- End left news box -->
						</div>
						

</asp:Content>

