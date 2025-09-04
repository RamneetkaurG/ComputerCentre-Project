<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" CodeFile="login.aspx.vb" Inherits="login" title="Untitled Page" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div id="content">
						<div id="left_column">

<h2>Login </h2>
<br />
				    <table cellspacing="10">
										        <tr>
										            <td class="ctTable"> Email</td>
										            <td class="ctTable"> 
                                                        <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox></td>
										            <td class="ctTable">
                                                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                                                            ErrorMessage="enter valid email" ControlToValidate="txtEmail" 
                                                            ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                                                        </td>
										        </tr>
										         <tr>
										            <td class="ctTable"> Password</td>
										            <td class="ctTable"> 
										            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
                                                        </td>
										            <td class="ctTable">      
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                                                            ErrorMessage="Enter Value" ControlToValidate="txtPassword"></asp:RequiredFieldValidator>                                             </td>
										        </tr>
										        <tr>
										            <td class="ctTable"> </td>
										            <td class="ctTable"> 
                                                        <asp:Button ID="Button1" runat="server" Text="Login" />
                                                        </td>
										            <td class="ctTable" id="result" runat="server">      
                                                      </td>
										        </tr>
										    </table>

</div>						
</asp:Content>

