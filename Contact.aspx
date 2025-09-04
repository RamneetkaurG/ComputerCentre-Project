<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" CodeFile="Contact.aspx.vb" Inherits="Contact" title="Contact Page" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div id="content">
						<div id="left_column">
							<!-- Start left news box -->

<h2>Contact Us</h2> <br />
	    <table cellspacing="10">
										        <tr>
										            <td class="ctTable"> Name</td>
										            <td class="style2"> 
                                                        <asp:TextBox ID="txtEName" runat="server" Width="250px"></asp:TextBox></td>
										            <td class="style1">
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                                                            ErrorMessage="Enter Value" ControlToValidate="txtEName"></asp:RequiredFieldValidator> </td>
										        </tr>
										        <tr>
										            <td class="ctTable"> Contact</td>
										            <td class="style2"> 
										            <asp:TextBox ID="txtContact" runat="server" Width="245px"></asp:TextBox>
                                                        </td>
										            <td class="style1">      
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                                                            ErrorMessage="Enter Value" ControlToValidate="txtContact"></asp:RequiredFieldValidator>                                             </td>
										        </tr>
										         <tr>
										            <td class="ctTable"> Subject</td>
										            <td class="style2"> 
										            <asp:TextBox ID="txtSubject" runat="server" Width="243px"></asp:TextBox>
                                                        </td>
										            <td class="style1">      
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                                                            ErrorMessage="Enter Value" ControlToValidate="txtSubject"></asp:RequiredFieldValidator>                                             </td>
										        </tr>
										        <tr>
										            <td class="ctTable"> Message</td>
										            <td class="style2"> 
										            <asp:TextBox ID="txtMessage" runat="server" Height="118px" Width="243px"></asp:TextBox>
                                                        </td>
										            <td class="style1">      
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                                                            ErrorMessage="Enter Value" ControlToValidate="txtMessage"></asp:RequiredFieldValidator>                                             </td>
										        </tr>
										        <tr>
										            <td class="ctTable"> </td>
										            <td class="style2"> 
                                                        <asp:Button ID="Button1" runat="server" Text="Send" Height="50px" 
                                                            Width="109px" />
                                                        </td>
										            <td class="style1" id="result" runat="server">      
                                                      </td>
										        </tr>
										    </table>
</div>										
									
</asp:Content>

