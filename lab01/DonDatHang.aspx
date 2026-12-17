<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DonDatHang.aspx.cs" Inherits="lab01.DonDatHang" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Đơn Đặt Hàng</title>
    <style type="text/css">
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        .auto-style1 {
            width: 560px;
            border-collapse: collapse;
            border: 2px solid #66CCFF;
        }
        .auto-style1 td {
            padding: 6px 8px;
            border: 1px solid #C0D8E8;
            vertical-align: top;
        }
        .auto-style2 {
            height: 23px;
        }
        .auto-style3 {
            margin-top: 9px;
        }
        .auto-style4 {
            text-align: center;
        }
        .auto-style5 {
            text-align: left;
        }
        .hoa-don-box {
            width: 520px;
            border: 2px solid #D9534F;
            padding: 14px;
            color: #C0392B;
            margin-top: 12px;
        }
        .hoa-don-title {
            text-align: center;
            font-weight: bold;
            font-size: 16px;
            margin-bottom: 12px;
            text-transform: uppercase;
        }
        .hoa-don-info {
            font-style: italic;
            margin-bottom: 12px;
            line-height: 1.6;
        }
        .tbl-hoadon {
            width: 100%;
            border-collapse: collapse;
            font-style: italic;
        }
        .tbl-hoadon td {
            border: 1px solid #C0392B;
            padding: 5px 8px;
        }
        .col-sl {
            text-align: right;
            width: 120px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td colspan="2" style="font-weight: 700; text-align: center; color: #FFFFFF; font-size: x-large; background-color: #66CCFF">ĐƠN ĐẶT HÀNG&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2" style="width: 150px;">Khách hàng</td>
                    <td class="auto-style2">
                        <asp:TextBox ID="txtKhachHang" runat="server" Width="334px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Địa chỉ</td>
                    <td>
                        <asp:TextBox ID="txtDiaChi" runat="server" Width="363px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Mã số thuế</td>
                    <td>
                        <asp:TextBox ID="txtMaSoThue" runat="server" Width="276px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Chọn các loại bánh sau:</td>
                    <td>Danh sách bánh được đặt</td>
                </tr>
                <tr>
                    <td>
                        <asp:DropDownList ID="ddlBanh" runat="server" Height="30px" Width="210px">
                            <asp:ListItem>Hamburger</asp:ListItem>
                            <asp:ListItem>Gà rán</asp:ListItem>
                            <asp:ListItem>Spaghetti</asp:ListItem>
                            <asp:ListItem>Bò wagyu</asp:ListItem>
                        </asp:DropDownList>
                        <br />
                        <br />
                        Số lượng:&nbsp;
                        <asp:TextBox ID="txtSoLuong" runat="server" CssClass="auto-style3" Width="63px"></asp:TextBox>
                        cái<br />
                        <br />
                        <div style="text-align: center;">
                            <asp:Button ID="btnThem" runat="server" OnClick="btnThem_Click" Text="&gt;" Width="55px" />
                        </div>
                    </td>
                    <td>
                        <asp:ListBox ID="lstDanhSachDat" runat="server" SelectionMode="Multiple" Width="240px" Height="110px"></asp:ListBox>
                        <br />
                        <br />
                        <asp:Button ID="btnXoa" runat="server" OnClick="btnXoa_Click" Text="Xóa mục chọn" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4" colspan="2">
                        <asp:Button ID="btnInDon" runat="server" OnClick="btnInDon_Click" Text="In đơn đặt hàng" Width="149px" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5" colspan="2">
                        <asp:Label ID="lblHoaDon" runat="server" Text="" Visible="false"></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>