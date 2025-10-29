<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewRegistration.aspx.cs" Inherits="TwoTierArchitecture1.ViewRegistration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False">
                <Columns>
                    <asp:BoundField DataField="reg_id" HeaderText="ID" />
                    <asp:BoundField DataField="name" HeaderText="NAME" />
                    <asp:BoundField DataField="age" HeaderText="AGE" />
                    <asp:BoundField DataField="email" HeaderText="EMAIL" />
                    <asp:BoundField DataField="password" HeaderText="PASSWORD" />
                    <asp:TemplateField>
                        <ItemTemplate>
                      

                            <asp:LinkButton ID="LinkButton1" runat="server" CommandArgument='<%# Eval("reg_id") %>' Onclick="LinkButton1_Click"> Edit</asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField>
                        <ItemTemplate>
                            <asp:LinkButton ID="LinkButton3" runat="server" CommandArgument='<%# Eval("reg_id) %>' OnClick="LinkButton3_Click">Delete</asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
            <br />
            <br />
        </div>
        <p>
            ID&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
        </p>
        <p>
            NAME
            <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
        </p>
        <p>
            AGE
            <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
        </p>
        <p>
            EMAIL
            <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
        </p>
        <p>
            PASSWORD
            <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
        </p>
        <p>
            <asp:Button ID="Button1" runat="server" Text="Update" OnClick="Button1_Click" />
        </p>
    </form>
</body>
</html>
