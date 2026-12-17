<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DangKyThanhVien.aspx.cs" Inherits="lab01.DangKyThanhVien" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        * {
            box-sizing: border-box;
        }
        body {
            font-family: "Segoe UI", Arial, sans-serif;
            font-size: 14px;
            background-color: #eef2f6;
            color: #1e293b;
            margin: 0;
            padding: 24px 12px;
        }
        .wrap {
            max-width: 980px;
            margin: 0 auto;
        }
        .page-banner {
            background: linear-gradient(135deg, #0f766e, #1d4ed8);
            color: #ffffff;
            padding: 16px 22px;
            border-radius: 10px 10px 0 0;
        }
        .page-banner h1 {
            margin: 0;
            font-size: 20px;
            font-weight: 600;
        }
        .page-banner p {
            margin: 4px 0 0;
            font-size: 13px;
            opacity: 0.9;
        }
        .grid-main {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            background-color: #ffffff;
            border: 1px solid #cbd5e1;
            border-top: none;
            border-radius: 0 0 10px 10px;
            box-shadow: 0 8px 24px rgba(15, 23, 42, 0.08);
            overflow: hidden;
        }
        .panel-left {
            width: 58%;
            vertical-align: top;
            padding: 20px 22px;
            border-right: 1px solid #e2e8f0;
        }
        .panel-right {
            width: 42%;
            vertical-align: top;
            padding: 20px 22px;
            background-color: #f8fafc;
        }
        .group-heading {
            font-size: 14px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.4px;
            color: #0f766e;
            border-bottom: 2px solid #ccfbf1;
            padding-bottom: 5px;
            margin: 14px 0 10px;
        }
        .group-heading:first-child {
            margin-top: 0;
        }
        .field-table {
            width: 100%;
            border-collapse: collapse;
        }
        .field-table td {
            padding: 6px 4px;
            vertical-align: middle;
        }
        .field-label {
            width: 138px;
            font-weight: 600;
            color: #334155;
        }
        .input-ctrl {
            padding: 6px 9px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-family: inherit;
            font-size: 13px;
            color: #0f172a;
            background-color: #ffffff;
        }
        .input-ctrl:focus {
            outline: none;
            border-color: #0f766e;
            box-shadow: 0 0 0 3px rgba(15, 118, 110, 0.15);
        }
        .ddl-ctrl {
            padding: 5px 6px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            background-color: #ffffff;
            font-family: inherit;
            font-size: 13px;
        }
        .star-err {
            color: #dc2626;
            font-weight: bold;
            margin-left: 3px;
        }
        .actions {
            margin-top: 18px;
            padding-top: 14px;
            border-top: 1px solid #e2e8f0;
            display: flex;
            gap: 10px;
        }
        .btn-primary {
            background-color: #0f766e;
            color: #ffffff;
            border: none;
            padding: 8px 18px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-primary:hover {
            background-color: #115e59;
        }
        .btn-secondary {
            background-color: #e2e8f0;
            color: #334155;
            border: none;
            padding: 8px 14px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-secondary:hover {
            background-color: #cbd5e1;
        }
        .result-card {
            background-color: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            padding: 14px 16px;
            min-height: 280px;
        }
        .result-title {
            font-size: 15px;
            font-weight: 700;
            color: #1e293b;
            margin: 0 0 10px;
            padding-bottom: 8px;
            border-bottom: 1px solid #e2e8f0;
        }
        .err-box {
            color: #dc2626;
            background-color: #fef2f2;
            border: 1px solid #fecaca;
            border-radius: 6px;
            padding: 8px 12px;
            margin-bottom: 10px;
            font-size: 13px;
        }
        .err-box ul {
            margin: 4px 0 0;
            padding-left: 18px;
        }
        .result-body ul {
            margin: 6px 0 0;
            padding-left: 18px;
        }
        .result-body li {
            margin-bottom: 6px;
        }
        .auto-style1 {
            text-align: center;
            color: #FF0000;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="wrap">
            <div class="page-banner">
                <h1 class="auto-style1">Hồ sơ đăng ký</h1>
        
            </div>

            <table class="grid-main">
                <tr>
                    <td class="panel-left">
                        <div class="group-heading"> Thông tin đăng nhập</div>
                        <table class="field-table">
                            <tr>
                                <td class="field-label">Tên đăng nhập</td>
                                <td>
                                    <asp:TextBox ID="txtTenDN" runat="server" CssClass="input-ctrl" Width="210px"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvTenDN" runat="server"
                                        ControlToValidate="txtTenDN"
                                        ErrorMessage="Tên đăng nhập không được rỗng"
                                        Text="(*)" CssClass="star-err" Display="Dynamic" />
                                    <asp:RegularExpressionValidator ID="revTenDN" runat="server"
                                        ControlToValidate="txtTenDN"
                                        ValidationExpression="^[a-zA-Z0-9&_!]{8,16}$"
                                        ErrorMessage="Tên đăng nhập từ 8 đến 16 ký tự, chỉ gồm chữ cái, chữ số và &, _, !"
                                        Text="(*)" CssClass="star-err" Display="Dynamic" />
                                </td>
                            </tr>
                            <tr>
                                <td class="field-label">Mật khẩu</td>
                                <td>
                                    <asp:TextBox ID="txtMatKhau" runat="server" TextMode="Password" CssClass="input-ctrl" Width="210px"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvMatKhau" runat="server"
                                        ControlToValidate="txtMatKhau"
                                        ErrorMessage="Mật khẩu không được rỗng"
                                        Text="(*)" CssClass="star-err" Display="Dynamic" />
                                </td>
                            </tr>
                            <tr>
                                <td class="field-label">Nhập lại mật khẩu</td>
                                <td>
                                    <asp:TextBox ID="txtNhapLMK" runat="server" TextMode="Password" CssClass="input-ctrl" Width="210px"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvNhapLMK" runat="server"
                                        ControlToValidate="txtNhapLMK"
                                        ErrorMessage="Nhập lại mật khẩu không được rỗng"
                                        Text="(*)" CssClass="star-err" Display="Dynamic" />
                                    <asp:CompareValidator ID="cvMatKhau" runat="server"
                                        ControlToValidate="txtNhapLMK"
                                        ControlToCompare="txtMatKhau"
                                        Operator="Equal"
                                        ErrorMessage="Nhập lại mật khẩu phải giống Mật khẩu"
                                        Text="(*)" CssClass="star-err" Display="Dynamic" />
                                </td>
                            </tr>
                        </table>

                        <div class="group-heading">Thông tin cá nhân</div>
                        <table class="field-table">
                            <tr>
                                <td class="field-label">Họ tên khách hàng</td>
                                <td>
                                    <asp:TextBox ID="txtHoTen" runat="server" CssClass="input-ctrl" Width="210px"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvHoTen" runat="server"
                                        ControlToValidate="txtHoTen"
                                        ErrorMessage="Họ tên khách hàng không được rỗng"
                                        Text="(*)" CssClass="star-err" Display="Dynamic" />
                                </td>
                            </tr>
                            <tr>
                                <td class="field-label">Ngày sinh</td>
                                <td>
                                    <asp:DropDownList ID="ddlNgay" runat="server" CssClass="ddl-ctrl" Width="66px"></asp:DropDownList> /
                                    <asp:DropDownList ID="ddlThang" runat="server" CssClass="ddl-ctrl" Width="70px"></asp:DropDownList> /
                                    <asp:DropDownList ID="ddlNam" runat="server" CssClass="ddl-ctrl" Width="78px"></asp:DropDownList>

                                    <asp:RequiredFieldValidator ID="rfvNgay" runat="server"
                                        ControlToValidate="ddlNgay" InitialValue=""
                                        ErrorMessage="Vui lòng chọn ngày sinh"
                                        Text="(*)" CssClass="star-err" Display="Dynamic" />
                                    <asp:CompareValidator ID="cvNgayInt" runat="server"
                                        ControlToValidate="ddlNgay" Type="Integer" Operator="DataTypeCheck"
                                        ErrorMessage="Ngày sinh phải có kiểu là Integer"
                                        Text="(*)" CssClass="star-err" Display="Dynamic" />

                                    <asp:RequiredFieldValidator ID="rfvThang" runat="server"
                                        ControlToValidate="ddlThang" InitialValue=""
                                        ErrorMessage="Vui lòng chọn tháng sinh"
                                        Text="(*)" CssClass="star-err" Display="Dynamic" />
                                    <asp:CompareValidator ID="cvThangInt" runat="server"
                                        ControlToValidate="ddlThang" Type="Integer" Operator="DataTypeCheck"
                                        ErrorMessage="Tháng sinh phải có kiểu là Integer"
                                        Text="(*)" CssClass="star-err" Display="Dynamic" />

                                    <asp:RequiredFieldValidator ID="rfvNam" runat="server"
                                        ControlToValidate="ddlNam" InitialValue=""
                                        ErrorMessage="Vui lòng chọn năm sinh"
                                        Text="(*)" CssClass="star-err" Display="Dynamic" />
                                    <asp:CompareValidator ID="cvNamInt" runat="server"
                                        ControlToValidate="ddlNam" Type="Integer" Operator="DataTypeCheck"
                                        ErrorMessage="Năm sinh phải có kiểu là Integer"
                                        Text="(*)" CssClass="star-err" Display="Dynamic" />
                                </td>
                            </tr>
                            <tr>
                                <td class="field-label">Email</td>
                                <td>
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="input-ctrl" Width="210px"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                                        ControlToValidate="txtEmail"
                                        ErrorMessage="Email không được rỗng"
                                        Text="(*)" CssClass="star-err" Display="Dynamic" />
                                    <asp:RegularExpressionValidator ID="revEmail" runat="server"
                                        ControlToValidate="txtEmail"
                                        ValidationExpression="^[\w\.-]+@[\w\.-]+\.\w{2,}$"
                                        ErrorMessage="Email phải có dạng của địa chỉ e-mail"
                                        Text="(*)" CssClass="star-err" Display="Dynamic" />
                                </td>
                            </tr>
                            <tr>
                                <td class="field-label">Thu nhập</td>
                                <td>
                                    <asp:TextBox ID="txtThuNhap" runat="server" CssClass="input-ctrl" Width="170px"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvThuNhap" runat="server"
                                        ControlToValidate="txtThuNhap"
                                        ErrorMessage="Thu nhập không được rỗng"
                                        Text="(*)" CssClass="star-err" Display="Dynamic" />
                                    <asp:RangeValidator ID="rvThuNhap" runat="server"
                                        ControlToValidate="txtThuNhap"
                                        Type="Integer"
                                        MinimumValue="1000000"
                                        MaximumValue="50000000"
                                        ErrorMessage="Thu nhập phải trong khoảng [1 triệu - 50 triệu]"
                                        Text="(*)" CssClass="star-err" Display="Dynamic" />
                                </td>
                            </tr>
                            <tr>
                                <td class="field-label">Giới tính</td>
                                <td>
                                    <asp:CheckBox ID="chkNam" runat="server" Text="Nam" />
                                </td>
                            </tr>
                            <tr>
                                <td class="field-label" style="vertical-align: top;">Địa chỉ</td>
                                <td>
                                    <asp:TextBox ID="txtDiaChi" runat="server" TextMode="MultiLine" Rows="3" CssClass="input-ctrl" Width="210px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td class="field-label">Điện thoại</td>
                                <td>
                                    <asp:TextBox ID="txtDienThoai" runat="server" CssClass="input-ctrl" Width="170px"></asp:TextBox>
                                </td>
                            </tr>
                        </table>

                        <div class="actions">
                            <asp:Button ID="btnDangKy" runat="server" Text="Đăng ký" CssClass="btn-primary" OnClick="btnDangKy_Click" />
                        </div>
                    </td>

                    <td class="panel-right">
                        <div class="result-card">
                            <div class="result-title">Hồ sơ khách hàng</div>
                            <asp:ValidationSummary ID="vsLoi" runat="server"
                                HeaderText="Danh sách lỗi:"
                                CssClass="err-box" />
                            <div class="result-body">
                                <asp:Label ID="lblKetQua" runat="server" Text=""></asp:Label>
                            </div>
                        </div>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>