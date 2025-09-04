<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" CodeFile="registerStudent.aspx.vb" Inherits="registerStudent" title="Register Student" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
  <div id="content">
						<div id="left_column">

<h1> Register Student</h1>    
<hr />
<h2 id="result" runat="server"></h2>
<hr />
        <table cellpadding="5" cellspacing="10">
    <tr>
        <td> Name </td>
        <td> 
            <asp:TextBox ID="txtName" runat="server"></asp:TextBox> </td>
        <td> 
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtName" runat="server" ErrorMessage="Enter Value"></asp:RequiredFieldValidator> </td>
    </tr>
     <tr>
        <td> Father's Name </td>
        <td> 
            <asp:TextBox ID="txtFather" runat="server"></asp:TextBox> </td>
        <td> 
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="txtFather" runat="server" ErrorMessage="Enter Value"></asp:RequiredFieldValidator> </td>
    </tr>
    
     <tr>
        <td> Mother's Name </td>
        <td> 
            <asp:TextBox ID="txtMother" runat="server"></asp:TextBox> </td>
        <td> 
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txtMother" runat="server" ErrorMessage="Enter Value"></asp:RequiredFieldValidator> </td>
    </tr>
    
    <tr>
        <td> Address</td>
        <td> 
            <asp:TextBox ID="txtAddress" runat="server" Height="113px" TextMode="MultiLine" 
                Width="205px"></asp:TextBox> </td>
        <td> 
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" ControlToValidate="txtAddress" runat="server" ErrorMessage="Enter Value"></asp:RequiredFieldValidator> </td>
    </tr>
    
    <tr>
        <td> Contact(only 10 Digits)</td>
        <td> 
            <asp:TextBox ID="txtContact" runat="server"></asp:TextBox> </td>
        <td> 
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" ControlToValidate="txtContact" runat="server" ErrorMessage="Enter Value"></asp:RequiredFieldValidator> </td>
    </tr>
    <tr>
        <td> Date of Birth(MM/DD/YYYY)</td>
        <td> 
            <asp:TextBox ID="txtDob" runat="server"></asp:TextBox> </td>
        <td> 
            <asp:RequiredFieldValidator ID="RequiredFieldValidator6" ControlToValidate="txtDob" runat="server" ErrorMessage="Enter Value"></asp:RequiredFieldValidator> </td>
    </tr>

    <tr>
        <td> Gender</td>
        <td> 
            <asp:DropDownList ID="ddGender" runat="server">
            </asp:DropDownList>
        </td>
        <td> 
            </td>
    </tr>
    <tr>
        <td> Course</td>
        <td> 
            <asp:DropDownList ID="ddClass" runat="server">
            </asp:DropDownList>
                                    </td>
        <td> 
            &nbsp;</td>
    </tr>

    <tr>
        <td> Date of Admission(MM/DD/YYYY)</td>
        <td> 
            <asp:TextBox ID="txtAdmission" runat="server"></asp:TextBox>
                                    </td>
        <td> 
            <asp:RequiredFieldValidator ID="RequiredFieldValidator7" ControlToValidate="txtAdmission" runat="server" ErrorMessage="Enter Value"></asp:RequiredFieldValidator> </td>
    </tr>

    
    <tr>
        <td> Photo </td>
        <td> <asp:FileUpload ID="FileUpload1" runat="server" /> </td>
        <td> 
            <asp:RequiredFieldValidator ID="RequiredFieldValidator8" ControlToValidate="FileUpload1" runat="server" ErrorMessage="Select Valid Image"></asp:RequiredFieldValidator> </td>
    </tr>
    
    <tr>
        <td> </td>
        <td> <asp:Button ID="btnAdd" runat="server" Text="Submit" /> </td>
        <td></td>
    </tr>
</table>

     

</div>    
    
</asp:Content>

