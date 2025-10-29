<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="TwoTierArchitecture1.Registration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            NAME
            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            <br />
            AGE
            <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            <br />
            EMAIL
            <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
            <br />
            PASSWORD<asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
            <br />
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="submit" />
        </div>
    </form>
</body>
</html>
