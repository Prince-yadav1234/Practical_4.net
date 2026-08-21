<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EventForm.aspx.cs" Inherits="OnlineEventRegistration.Registration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Online Event Registration</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f4f7;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 650px;
            margin: 40px auto;
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px #ccc;
        }

        h1 {
            text-align: center;
            color: #263238;
        }

        .form-row {
            margin-bottom: 18px;
        }

        .label {
            display: block;
            font-weight: bold;
            margin-bottom: 6px;
        }

        .input {
            width: 100%;
            padding: 9px;
            box-sizing: border-box;
        }

        .button {
            background-color: #1976d2;
            color: white;
            border: none;
            padding: 12px 25px;
            cursor: pointer;
            border-radius: 5px;
        }

        .button:hover {
            background-color: #125aa0;
        }

        .error {
            color: red;
            font-size: 13px;
        }

        .success {
            color: green;
            font-weight: bold;
            margin-top: 20px;
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="container">

        <h1>Online Event Registration</h1>

        <!-- Full Name -->

        <div class="form-row">

            <asp:Label
                ID="lblName"
                runat="server"
                Text="Full Name"
                CssClass="label">
            </asp:Label>

            <asp:TextBox
                ID="txtName"
                runat="server"
                CssClass="input">
            </asp:TextBox>

            <asp:RequiredFieldValidator
                ID="rfvName"
                runat="server"
                ControlToValidate="txtName"
                ErrorMessage="Name is required."
                CssClass="error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>

        </div>


        <!-- Email -->

        <div class="form-row">

            <asp:Label
                ID="lblEmail"
                runat="server"
                Text="Email Address"
                CssClass="label">
            </asp:Label>

            <asp:TextBox
                ID="txtEmail"
                runat="server"
                CssClass="input"
                TextMode="Email">
            </asp:TextBox>

            <asp:RequiredFieldValidator
                ID="rfvEmail"
                runat="server"
                ControlToValidate="txtEmail"
                ErrorMessage="Email is required."
                CssClass="error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>

            <asp:RegularExpressionValidator
                ID="revEmail"
                runat="server"
                ControlToValidate="txtEmail"
                ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                ErrorMessage="Enter a valid email address."
                CssClass="error"
                Display="Dynamic">
            </asp:RegularExpressionValidator>

        </div>


        <!-- Phone -->

        <div class="form-row">

            <asp:Label
                ID="lblPhone"
                runat="server"
                Text="Phone Number"
                CssClass="label">
            </asp:Label>

            <asp:TextBox
                ID="txtPhone"
                runat="server"
                CssClass="input">
            </asp:TextBox>

            <asp:RequiredFieldValidator
                ID="rfvPhone"
                runat="server"
                ControlToValidate="txtPhone"
                ErrorMessage="Phone number is required."
                CssClass="error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>

            <asp:RegularExpressionValidator
                ID="revPhone"
                runat="server"
                ControlToValidate="txtPhone"
                ValidationExpression="^[0-9]{10}$"
                ErrorMessage="Phone number must contain 10 digits."
                CssClass="error"
                Display="Dynamic">
            </asp:RegularExpressionValidator>

        </div>


        <!-- Event -->

        <div class="form-row">

            <asp:Label
                ID="lblEvent"
                runat="server"
                Text="Select Event"
                CssClass="label">
            </asp:Label>

            <asp:DropDownList
                ID="ddlEvent"
                runat="server"
                CssClass="input">

                <asp:ListItem Text="-- Select Event --" Value=""></asp:ListItem>
                <asp:ListItem Text="Web Development Workshop" Value="Web Development Workshop"></asp:ListItem>
                <asp:ListItem Text="AI & Machine Learning Seminar" Value="AI & Machine Learning Seminar"></asp:ListItem>
                <asp:ListItem Text="Cyber Security Conference" Value="Cyber Security Conference"></asp:ListItem>
                <asp:ListItem Text="Cloud Computing Workshop" Value="Cloud Computing Workshop"></asp:ListItem>

            </asp:DropDownList>

            <asp:RequiredFieldValidator
                ID="rfvEvent"
                runat="server"
                ControlToValidate="ddlEvent"
                InitialValue=""
                ErrorMessage="Please select an event."
                CssClass="error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>

        </div>


        <!-- Gender -->

        <div class="form-row">

            <asp:Label
                ID="lblGender"
                runat="server"
                Text="Gender"
                CssClass="label">
            </asp:Label>

            <asp:RadioButtonList
                ID="rblGender"
                runat="server">

                <asp:ListItem Text="Male" Value="Male"></asp:ListItem>
                <asp:ListItem Text="Female" Value="Female"></asp:ListItem>
                <asp:ListItem Text="Other" Value="Other"></asp:ListItem>

            </asp:RadioButtonList>

            <asp:RequiredFieldValidator
                ID="rfvGender"
                runat="server"
                ControlToValidate="rblGender"
                ErrorMessage="Please select gender."
                CssClass="error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>

        </div>


        <!-- Ticket Type -->

        <div class="form-row">

            <asp:Label
                ID="lblTicket"
                runat="server"
                Text="Ticket Type"
                CssClass="label">
            </asp:Label>

            <asp:RadioButtonList
                ID="rblTicket"
                runat="server">

                <asp:ListItem Text="Regular - ₹500" Value="Regular"></asp:ListItem>
                <asp:ListItem Text="VIP - ₹1000" Value="VIP"></asp:ListItem>
                <asp:ListItem Text="Student - ₹250" Value="Student"></asp:ListItem>

            </asp:RadioButtonList>

            <asp:RequiredFieldValidator
                ID="rfvTicket"
                runat="server"
                ControlToValidate="rblTicket"
                ErrorMessage="Please select ticket type."
                CssClass="error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>

        </div>


        <!-- Number of Tickets -->

        <div class="form-row">

            <asp:Label
                ID="lblTickets"
                runat="server"
                Text="Number of Tickets"
                CssClass="label">
            </asp:Label>

            <asp:TextBox
                ID="txtTickets"
                runat="server"
                CssClass="input">
            </asp:TextBox>

            <asp:RequiredFieldValidator
                ID="rfvTickets"
                runat="server"
                ControlToValidate="txtTickets"
                ErrorMessage="Please enter number of tickets."
                CssClass="error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>

            <asp:RangeValidator
                ID="rvTickets"
                runat="server"
                ControlToValidate="txtTickets"
                MinimumValue="1"
                MaximumValue="10"
                Type="Integer"
                ErrorMessage="Tickets must be between 1 and 10."
                CssClass="error"
                Display="Dynamic">
            </asp:RangeValidator>

        </div>


        <!-- Terms -->

        <div class="form-row">

            <asp:CheckBox
                ID="chkTerms"
                runat="server"
                Text=" I agree to the terms and conditions." />

            <br />

            <asp:CustomValidator
                ID="cvTerms"
                runat="server"
                ErrorMessage="You must accept the terms and conditions."
                CssClass="error"
                Display="Dynamic"
                OnServerValidate="cvTerms_ServerValidate">
            </asp:CustomValidator>

        </div>


        <!-- Submit -->

        <div class="form-row">

            <asp:Button
                ID="btnRegister"
                runat="server"
                Text="Register Now"
                CssClass="button"
                OnClick="btnRegister_Click" />

        </div>


        <!-- Validation Summary -->

        <asp:ValidationSummary
            ID="ValidationSummary1"
            runat="server"
            HeaderText="Please correct the following:"
            CssClass="error" />


        <!-- Result -->

        <asp:Label
            ID="lblMessage"
            runat="server"
            CssClass="success">
        </asp:Label>

    </div>

</form>

</body>
</html>
