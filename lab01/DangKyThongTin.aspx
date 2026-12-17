<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DangKyThongTin.aspx.cs" Inherits="lab01.DangKyThongTin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            text-align: center;
            font-size: xx-large;
            height: 40px;
            color: #FFFFFF;
            background-color: #0066FF;
        }
        .auto-style3 {
            height: 23px;
            background-color: #FFFFFF;
        }
        .auto-style4 {
            text-align: right;
            font-size: large;
        }
        .auto-style5 {
            height: 23px;
            text-align: right;
            font-size: large;
            background-color: #FFFFFF;
        }
        .auto-style6 {
            height: 61px;
        }
        .auto-style7 {
            text-align: center;
            font-size: xx-large;
            color: #FFFFFF;
            background-color: #0066FF;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td class="auto-style2" colspan="2">ĐĂNG KÝ THÔNG TIN</td>
                </tr>
                <tr>
                    <td class="auto-style5"><strong>Họ và tên: </strong></td>
                    <td class="auto-style3">
                        <asp:TextBox ID="txtHoten" runat="server" Width="353px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4"><strong>Ngày sinh:</strong></td>
                    <td>
                        <asp:TextBox ID="txtNgaySinh" runat="server" TextMode="Date" Width="355px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4"><strong>Giới tính:</strong></td>
                    <td>
                        <asp:RadioButton ID="rdNam" runat="server" GroupName="GT" Text="Nam" />
                        <asp:RadioButton ID="rdNu" runat="server" GroupName="GT" Text="Nữ" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4"><strong>Trình độ:</strong></td>
                    <td>
                        <asp:DropDownList ID="ddlTrinhDo" runat="server" OnSelectedIndexChanged="ddlTrinhDo_SelectedIndexChanged">
                            <asp:ListItem>Trung Cấp</asp:ListItem>
                            <asp:ListItem>Cao Đẳng</asp:ListItem>
                            <asp:ListItem>Đại Học</asp:ListItem>
                            <asp:ListItem>Sau Đại Học</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4"><strong>Nghề Nghiệp:</strong></td>
                    <td>
                        <asp:ListBox ID="lstNgheNghiep" runat="server" Rows="3">
                            <asp:ListItem>Công nhân</asp:ListItem>
                            <asp:ListItem>Giám Đốc</asp:ListItem>
                            <asp:ListItem>Nhân Viên</asp:ListItem>
                            <asp:ListItem>Ăn ở không</asp:ListItem>
                            <asp:ListItem>Bác Sĩ</asp:ListItem>
                        </asp:ListBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4"><strong>Hình:</strong></td>
                    <td>
                        <asp:FileUpload ID="FHinh" runat="server" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4"><strong>Sở thích:</strong></td>
                    <td>
                        <asp:CheckBoxList ID="chkSoThich" runat="server">
                            <asp:ListItem>Xem Phim</asp:ListItem>
                            <asp:ListItem>Chơi game</asp:ListItem>
                            <asp:ListItem>Ngủ</asp:ListItem>
                            <asp:ListItem>Nghe Nhạc</asp:ListItem>
                            <asp:ListItem>Du Lịch</asp:ListItem>
                        </asp:CheckBoxList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style6"></td>
                    <td class="auto-style6">
                        <asp:Button ID="btnGui" runat="server" Height="57px" Text="Gửi" Width="82px" OnClick="btnGui_Click" />
                        <asp:Button ID="btnLamLai" runat="server" Height="57px" Text="Làm Lại" Width="82px" OnClick="btnLamLai_Click" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style7" colspan="2">KẾT QUẢ ĐĂNG KÝ</td>
                </tr>
                <tr>
                    <td colspan="2">
                        <asp:Label ID="lblThongTin" runat="server" Text="Label"></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
