<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="login_demo.WebForm2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        
        .auto-style2 {
            text-align: center;
            font-size: 30px;
        }
        .auto-style3 {
            width: 735px;
        }

        table {
            margin:auto;
            width:300px;
            border:5px black ridge;
        }
        .auto-style4 {
            width: 302px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <table cellpadding="4">
            <tr>
                <td class="auto-style2" colspan="2">Login</td>
            </tr>
            <tr>
                <td class="auto-style4">UserName</td>
                <td class="auto-style3">
                    <asp:TextBox ID="UserTextBox" runat="server" Width="306px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="UserTextBox" Display="Dynamic" ErrorMessage="Please Enter Username" ForeColor="Red" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">Password</td>
                <td class="auto-style3">
                    <asp:TextBox ID="PassTextBox" runat="server" Width="306px" TextMode="Password"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="PassTextBox" Display="Dynamic" ErrorMessage="Please Enter Password" ForeColor="Red" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">
                    <asp:Button ID="LoginButton" runat="server" Height="36px" Text="Login" Width="103px" OnClick="LoginButton_Click" />
                </td>
            </tr>
            <tr>
                <td class="auto-style4">
                    &nbsp;</td>
                <td>
                    <a href="Signup.aspx">Not Registered yet ? Click Here </a>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
