<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BT01.aspx.cs" Inherits="lab01.BT01" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            height: 23px;
            text-align: center;
            font-size: xx-large;
        }
        .auto-style3 {
            color: #FF0000;
        }
        .auto-style4 {
            background-color: #FFFFFF;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td class="auto-style2" colspan="2"><strong><span class="auto-style4">Tính Toán Đơn Giản</span></strong></td>
                </tr>
                <tr>
                    <td>Nhập số 1:</td>
                    <td>
                        <asp:TextBox ID="txtNhapSo1" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Nhập số 2:</td>
                    <td>
                        <asp:TextBox ID="txtNhapSo2" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td><strong>
                        <asp:Button ID="btnCong0" runat="server" BackColor="#0099FF" BorderColor="White" BorderStyle="None" Height="47px" OnClick="btnCong_Click" Text="Cộng" Width="69px" />
                        </strong>
                        <asp:Button ID="btnTru0" runat="server" BackColor="Red" Height="47px" OnClick="btnTru_Click" Text="Trừ" Width="63px" />
                        <asp:Button ID="btnNhan0" runat="server" BackColor="#FFCC00" Height="44px" OnClick="btnNhan_Click" Text="Nhân" Width="58px" />
                        <asp:Button ID="btnChia0" runat="server" BackColor="#666666" Height="45px" OnClick="btnChia_Click" Text="Chia" Width="59px" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style3">Kết quả</td>
                    <td>
                        <asp:TextBox ID="txtKetQua" runat="server"></asp:TextBox>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
