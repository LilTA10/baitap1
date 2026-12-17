<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Hello.aspx.cs" Inherits="lab01.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            Nhập tên
            <asp:TextBox ID="txtHoTen" runat="server"></asp:TextBox>
            <asp:Button ID="btnGui" runat="server" OnClick="btnGui_Click" Text="Gửi" />
            <br />
            <asp:Label ID="lblLoiChao" runat="server" Text="Label"></asp:Label>
        </div>
    </form>
</body>
</html>
