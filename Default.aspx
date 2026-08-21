<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs"
Inherits="EventRegistration.Default" %>

<!DOCTYPE html>

<html>
<head runat="server">
    <title>Online Event Registration</title>
</head>
<body>
<form id="form1" runat="server">

<h2>Online Event Registration Portal</h2>

Name:
<asp:TextBox ID="txtName" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator
ID="rfvName"
runat="server"
ControlToValidate="txtName"
ErrorMessage="Name Required"
ForeColor="Red" />

<br /><br />

Email:
<asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator
ID="rfvEmail"
runat="server"
ControlToValidate="txtEmail"
ErrorMessage="Email Required"
ForeColor="Red" />

<asp:RegularExpressionValidator
ID="revEmail"
runat="server"
ControlToValidate="txtEmail"
ValidationExpression="\w+@\w+\.\w+"
ErrorMessage="Invalid Email"
ForeColor="Red" />

<br /><br />

Age:
<asp:TextBox ID="txtAge" runat="server"></asp:TextBox>

<asp:RangeValidator
ID="rvAge"
runat="server"
ControlToValidate="txtAge"
MinimumValue="18"
MaximumValue="60"
Type="Integer"
ErrorMessage="Age must be between 18 and 60"
ForeColor="Red" />

<br /><br />

Password:
<asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>

<br /><br />

Confirm Password:
<asp:TextBox ID="txtConfirm" runat="server" TextMode="Password"></asp:TextBox>

<asp:CompareValidator
ID="cvPassword"
runat="server"
ControlToCompare="txtPassword"
ControlToValidate="txtConfirm"
ErrorMessage="Passwords do not match"
ForeColor="Red" />

<br /><br />

Gender:

<asp:RadioButtonList ID="rblGender" runat="server">
    <asp:ListItem>Male</asp:ListItem>
    <asp:ListItem>Female</asp:ListItem>
</asp:RadioButtonList>

<br />

Select Event:

<asp:DropDownList ID="ddlEvent" runat="server">
    <asp:ListItem>Technical Workshop</asp:ListItem>
    <asp:ListItem>Coding Contest</asp:ListItem>
    <asp:ListItem>Seminar</asp:ListItem>
</asp:DropDownList>

<br /><br />

<asp:CheckBox
ID="chkAgree"
runat="server"
Text="I Agree to Terms & Conditions" />

<br /><br />

<asp:Button
ID="btnSubmit"
runat="server"
Text="Register"
OnClick="btnSubmit_Click" />

<br /><br />

<asp:ValidationSummary
ID="ValidationSummary1"
runat="server"
ForeColor="Red" />

<br />

<asp:Label
ID="lblMessage"
runat="server"
ForeColor="Green"
Font-Bold="True"></asp:Label>

</form>
</body>
</html>